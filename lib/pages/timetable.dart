import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import 'package:website_2026/styles.dart';

class SessionSpeaker {
  final String name;

  SessionSpeaker({required this.name});

  factory SessionSpeaker.fromJson(Map<String, dynamic> json) {
    return SessionSpeaker(
      name: (json['name'] as String?) ?? '',
    );
  }
}

class Session {
  final String title;
  final String description;
  final String type;
  final List<SessionSpeaker> speakers;
  final String scheduledAt;
  final int durationMinutes;
  final String roomName;

  Session({
    required this.title,
    required this.description,
    required this.type,
    required this.speakers,
    required this.scheduledAt,
    required this.durationMinutes,
    required this.roomName,
  });

  factory Session.fromJson(Map<String, dynamic> json) {
    return Session(
      title: (json['title'] as String?) ?? '',
      description: (json['description'] as String?) ?? '',
      type: (json['type'] as String?) ?? '',
      speakers: ((json['speakers'] as List<dynamic>?) ?? [])
          .map((s) => SessionSpeaker.fromJson(s as Map<String, dynamic>))
          .toList(),
      scheduledAt: (json['scheduledAt'] as String?) ?? '',
      durationMinutes: (json['durationMinutes'] as int?) ?? 0,
      roomName: (json['roomName'] as String?) ?? '',
    );
  }

  String get dateKey {
    try {
      final parsed = DateTime.parse(scheduledAt).toLocal();
      return '${parsed.year}-${parsed.month.toString().padLeft(2, '0')}-${parsed.day.toString().padLeft(2, '0')}';
    } catch (_) {
      return '';
    }
  }

  String get formattedTime {
    try {
      final parsed = DateTime.parse(scheduledAt).toLocal();
      final hour = parsed.hour.toString().padLeft(2, '0');
      final minute = parsed.minute.toString().padLeft(2, '0');
      return '$hour:$minute';
    } catch (_) {
      return '';
    }
  }
}

@client
class Timetable extends StatefulComponent {
  const Timetable({super.key});

  @override
  State<Timetable> createState() => _TimetableState();

  @css
  static List<StyleRule> get styles => [
    css('#timetable').styles(
      padding: Padding.symmetric(vertical: 60.px),
      backgroundColor: Color('#F3F4F6'),
    ),
    css('.day-tabs').styles(
      display: Display.flex,
      margin: Margin.only(top: 24.px, bottom: 32.px),
      justifyContent: JustifyContent.center,
      gap: Gap.all(16.px),
    ),
    css('.day-tab').styles(
      padding: Padding.symmetric(horizontal: 24.px, vertical: 12.px),
      radius: BorderRadius.circular(30.px),
      fontSize: 1.1.rem,
      fontWeight: FontWeight.bold,
      raw: {
        'cursor': 'pointer',
        'border': '2px solid transparent',
        'transition': 'all 0.2s ease',
      },
    ),
    css('.day-tab.active').styles(
      color: Colors.white,
      backgroundColor: DesignTokens.primary,
    ),
    css('.day-tab:not(.active)').styles(
      color: DesignTokens.text,
      backgroundColor: Colors.white,
      raw: {'border': '1px solid #E5E7EB'},
    ),
    css('.timetable-list').styles(
      display: Display.flex,
      flexDirection: FlexDirection.column,
      gap: Gap.all(32.px),
    ),
    css('.timetable-slot').styles(
      display: Display.flex,
      flexDirection: FlexDirection.column,
      gap: Gap.all(12.px),
    ),
    css('.timetable-slot-header').styles(
      display: Display.flex,
      alignItems: AlignItems.center,
      gap: Gap.all(12.px),
    ),
    css('.timetable-time').styles(
      color: DesignTokens.primary,
      fontSize: 1.5.rem,
      fontWeight: FontWeight.bold,
    ),
    css('.timetable-grid').styles(
      display: Display.grid,
      raw: {
        'grid-template-columns': 'repeat(auto-fill, minmax(280px, 1fr))',
        'gap': '16px',
      },
    ),
    css('.timetable-card').styles(
      display: Display.flex,
      padding: Padding.all(20.px),
      radius: BorderRadius.circular(16.px),
      shadow: BoxShadow(
        blur: 15.px,
        color: Color('rgba(0, 0, 0, 0.05)'),
        offsetX: 0.px,
        offsetY: 4.px,
      ),
      flexDirection: FlexDirection.column,
      justifyContent: JustifyContent.spaceBetween,
      backgroundColor: Colors.white,
      raw: {'border': '1px solid #E5E7EB'},
    ),
    css('.timetable-title').styles(
      margin: Margin.only(top: 8.px, bottom: 8.px),
      color: DesignTokens.text,
      fontSize: 1.1.rem,
      fontWeight: FontWeight.bold,
      lineHeight: 1.4.em,
    ),
    css('.timetable-meta').styles(
      display: Display.flex,
      gap: Gap.all(8.px),
      color: DesignTokens.muted,
      fontSize: 0.8.rem,
      raw: {'flex-wrap': 'wrap'},
    ),
    css('.timetable-tag').styles(
      padding: Padding.symmetric(horizontal: 10.px, vertical: 4.px),
      radius: BorderRadius.circular(20.px),
      fontWeight: FontWeight.w600,
      backgroundColor: Color('#EEF2F6'),
    ),
    css('.room-tag').styles(
      color: Color('#0369A1'),
      backgroundColor: Color('#E0F2FE'),
    ),
    css('.timetable-speakers').styles(
      margin: Margin.only(top: 12.px),
      color: DesignTokens.text,
      fontSize: 0.9.rem,
      fontWeight: FontWeight.w500,
    ),
    css('.timetable-desc').styles(
      margin: Margin.only(top: 12.px),
      color: DesignTokens.muted,
      fontSize: 0.85.rem,
      lineHeight: 1.5.em,
      raw: {
        'display': '-webkit-box',
        '-webkit-line-clamp': '3',
        '-webkit-box-orient': 'vertical',
        'overflow': 'hidden',
      },
    ),
    css('.timetable-loading, .timetable-error').styles(
      padding: Padding.all(40.px),
      color: DesignTokens.text,
      textAlign: TextAlign.center,
    ),
  ];
}

class _TimetableState extends State<Timetable> {
  static const List<String> _roomOrder = [
    'Ninjas',
    'JTCC',
    'UPSIDER',
    '大ホール',
  ];

  List<Session> _sessions = [];
  bool _isLoading = true;
  String? _error;
  String? _selectedDate;

  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      Future.delayed(Duration.zero, () {
        if (mounted) {
          _fetchSessions();
        }
      });
    }
  }

  Future<void> _fetchSessions() async {
    if (!mounted) return;

    try {
      final response = await http.get(
        Uri.parse('https://flutterkaigi-2026-proxy.jiyuujinunite.workers.dev/sessions'),
      );

      if (!mounted) return;

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = json.decode(response.body) as Map<String, dynamic>;
        final List<dynamic> data = (jsonResponse['data'] as List<dynamic>?) ?? [];

        final sessions = data.map((json) => Session.fromJson(json as Map<String, dynamic>)).toList();
        sessions.sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));

        final dates = sessions.map((s) => s.dateKey).where((d) => d.isNotEmpty).toSet().toList()..sort();

        setState(() {
          _sessions = sessions;
          _selectedDate = dates.isNotEmpty ? dates.first : null;
          _isLoading = false;
        });
      } else {
        setState(() {
          _error = 'Failed to load timetable (Status: ${response.statusCode})';
          _isLoading = false;
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Error: $e';
        _isLoading = false;
      });
    }
  }

  int _getRoomIndex(String roomName) {
    final index = _roomOrder.indexWhere((r) => roomName.contains(r));
    return index != -1 ? index : 999;
  }

  List<String> get _availableDates {
    return _sessions.map((s) => s.dateKey).where((d) => d.isNotEmpty).toSet().toList()..sort();
  }

  Map<String, List<Session>> get _groupedSessionsForSelectedDate {
    if (_selectedDate == null) return {};

    final filtered = _sessions.where((s) => s.dateKey == _selectedDate).toList();
    final map = <String, List<Session>>{};

    for (var session in filtered) {
      map.putIfAbsent(session.formattedTime, () => []).add(session);
    }

    // Ninjasホール -> JTCCホール -> UPSIDERホール -> 大ホールA の順に整列
    for (var list in map.values) {
      list.sort((a, b) => _getRoomIndex(a.roomName).compareTo(_getRoomIndex(b.roomName)));
    }

    return map;
  }

  @override
  Component build(BuildContext context) {
    final dates = _availableDates;

    return section(id: 'timetable', [
      div(classes: 'container', [
        h2([Component.text('Timetable')]),

        if (_isLoading)
          div(classes: 'timetable-loading', [Component.text('Loading timetable...')])
        else if (_error != null)
          div(classes: 'timetable-error', [Component.text(_error!)])
        else ...[
          if (dates.length > 1)
            div(classes: 'day-tabs', [
              for (var i = 0; i < dates.length; i++)
                button(
                  classes: 'day-tab ${_selectedDate == dates[i] ? 'active' : ''}',
                  onClick: () {
                    setState(() {
                      _selectedDate = dates[i];
                    });
                  },
                  [Component.text('Day ${i + 1} (${dates[i]})')],
                ),
            ]),

          div(classes: 'timetable-list', [
            for (var entry in _groupedSessionsForSelectedDate.entries)
              div(classes: 'timetable-slot', [
                div(classes: 'timetable-slot-header', [
                  span(classes: 'timetable-time', [Component.text(entry.key)]),
                ]),
                div(classes: 'timetable-grid', [
                  for (var session in entry.value)
                    div(classes: 'timetable-card', [
                      div([
                        div(classes: 'timetable-meta', [
                          if (session.roomName.isNotEmpty)
                            span(classes: 'timetable-tag room-tag', [Component.text(session.roomName)]),
                          if (session.type.isNotEmpty)
                            span(classes: 'timetable-tag', [Component.text(session.type.toUpperCase())]),
                          span(classes: 'timetable-duration', [Component.text('${session.durationMinutes} min')]),
                        ]),
                        h3(classes: 'timetable-title', [Component.text(session.title)]),
                        if (session.speakers.isNotEmpty)
                          div(classes: 'timetable-speakers', [
                            Component.text('by ${session.speakers.map((s) => s.name).join(', ')}')
                          ]),
                        if (session.description.isNotEmpty)
                          p(classes: 'timetable-desc', [Component.text(session.description)]),
                      ]),
                    ]),
                ]),
              ]),
          ]),
        ],
      ]),
    ]);
  }
}
