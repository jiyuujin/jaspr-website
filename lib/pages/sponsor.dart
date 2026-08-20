import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

// import 'package:website_2026/generated/l10n.dart';
import 'package:website_2026/styles.dart';

class JobboardInfo {
  final String url;
  final String? imageUrl;
  final String? alt;

  JobboardInfo({required this.url, this.imageUrl, this.alt});

  factory JobboardInfo.fromJson(Map<String, dynamic> json) {
    return JobboardInfo(
      url: (json['url'] as String?) ?? '',
      imageUrl: json['imageUrl'] as String?,
      alt: json['alt'] as String?,
    );
  }
}

class SponsorCompany {
  final String id;
  final String name;
  final String slug;
  final String logoUrl;
  final String websiteUrl;
  final JobboardInfo? jobboard;

  SponsorCompany({
    required this.id,
    required this.name,
    required this.slug,
    required this.logoUrl,
    required this.websiteUrl,
    this.jobboard,
  });

  factory SponsorCompany.fromJson(Map<String, dynamic> json) {
    return SponsorCompany(
      id: (json['id'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
      slug: (json['slug'] as String?) ?? '',
      logoUrl: (json['logoUrl'] ?? json['logo_url'] as String?) ?? '',
      websiteUrl: (json['websiteUrl'] ?? json['website_url'] as String?) ?? '',
      jobboard: json['jobboard'] != null
          ? JobboardInfo.fromJson(json['jobboard'] as Map<String, dynamic>)
          : null,
    );
  }
}

class Sponsorship {
  final SponsorCompany company;
  final String tier;

  Sponsorship({required this.company, required this.tier});

  factory Sponsorship.fromJson(Map<String, dynamic> json) {
    return Sponsorship(
      company: SponsorCompany.fromJson((json['company'] ?? {}) as Map<String, dynamic>),
      tier: (json['tier'] as String?) ?? 'bronze',
    );
  }
}

@client
class Sponsor extends StatefulComponent {
  const Sponsor({super.key});

  @override
  State<Sponsor> createState() => _SponsorState();

  @css
  static List<StyleRule> get styles => [
    css('#sponsor').styles(
      backgroundColor: Colors.white,
    ),

    css('.tier-title').styles(
      position: Position.relative(),
      margin: Margin.only(top: 60.px, bottom: 30.px),
      color: DesignTokens.text,
      textAlign: TextAlign.center,
      fontSize: 1.5.rem,
      fontWeight: FontWeight.bold,
    ),

    css('.tier-title.platinum').styles(
      color: Color('#0F172A'),
      raw: {'letter-spacing': '0.1em', 'text-transform': 'uppercase'},
    ),
    
    css('.tier-title.gold').styles(color: Color('#B45309')),
    css('.tier-title.silver').styles(color: Color('#475569')),

    css('.sponsor-flex').styles(
      display: Display.flex,
      justifyContent: JustifyContent.center,
      alignItems: AlignItems.center,
      gap: Gap.all(40.px),
      raw: {'flex-wrap': 'wrap'},
    ),

    css('.sponsor-link').styles(
      textDecoration: TextDecoration.none,
    ),

    css('.sponsor-card', [
      css('&').styles(
        display: Display.flex,
        padding: Padding.all(24.px),
        radius: BorderRadius.circular(16.px),
        transition: Transition('all', duration: Duration(milliseconds: 250)),
        justifyContent: JustifyContent.center,
        alignItems: AlignItems.center,
        backgroundColor: Color('#F9FAFF'),
        raw: {'border': '1px solid ${DesignTokens.primary.value}14'},
      ),
      css('&:hover').styles(
        shadow: BoxShadow(
          blur: 25.px, 
          color: Color('rgba(98, 0, 234, 0.1)'), 
          offsetX: 0.px, 
          offsetY: 10.px
        ),
        transform: Transform.scale(1.03),
        backgroundColor: Colors.white,
        raw: {'border-color': '${DesignTokens.primary.value}33'},
      ),
      css('&.large').styles(
        width: 300.px, 
        height: 150.px,
        padding: Padding.all(16.px),
      ),
      css('&.medium').styles(
        width: 220.px, 
        height: 110.px,
        padding: Padding.all(12.px),
      ),
      css('img').styles(
        width: 100.percent,
        height: 100.percent,
        transition: Transition('all', duration: Duration(milliseconds: 250)),
        raw: {'object-fit': 'contain', 'filter': 'grayscale(100%) opacity(0.6)'},
      ),
      css('&:hover img').styles(
        raw: {'filter': 'grayscale(0%) opacity(1)'},
      ),
    ]),

    css('.loading, .error').styles(
      padding: Padding.all(40.px),
      color: DesignTokens.text,
      textAlign: TextAlign.center,
    ),

    css('.sponsor-cta').styles(
      padding: Padding.all(48.px),
      margin: Margin.only(top: 80.px),
      radius: BorderRadius.circular(24.px),
      textAlign: TextAlign.center,
      backgroundColor: DesignTokens.background,
      raw: {
        'border': '1px solid ${DesignTokens.primary.value}0D',
      },
    ),

    css('.sponsor-cta p').styles(
      margin: Margin.only(bottom: 24.px),
      color: DesignTokens.text,
      fontSize: 1.1.rem,
      fontWeight: FontWeight.w500,
    ),

    css('.btn-link').styles(
      display: Display.inlineBlock,
      padding: Padding.symmetric(horizontal: 32.px, vertical: 16.px),
      radius: BorderRadius.circular(12.px),
      shadow: BoxShadow(
        blur: 20.px,
        color: Color('rgba(98, 0, 234, 0.15)'),
        offsetX: 0.px,
        offsetY: 8.px,
      ),
      transition: Transition('all', duration: Duration(milliseconds: 200)),
      color: Colors.white,
      fontWeight: FontWeight.bold,
      textDecoration: TextDecoration.none,
      backgroundColor: DesignTokens.primary,
    ),
    
    css('.btn-link:hover').styles(
      transform: Transform.translate(y: (-2).px),
      raw: {'filter': 'brightness(1.1)'},
    ),

    css('.btn-link.disabled').styles(
      raw: {
        'pointer-events': 'none',
        'opacity': '0.5',
        'cursor': 'not-allowed',
        'box-shadow': 'none',
        'transform': 'none',
      },
    ),
  ];
}

class _SponsorState extends State<Sponsor> {
  List<Sponsorship> _sponsorships = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    
    if (kIsWeb) {
      Future.delayed(Duration.zero, () {
        if (mounted) {
          _fetchSponsors();
        }
      });
    }
  }

  Future<void> _fetchSponsors() async {
    if (!mounted) return;

    try {
      final response = await http.get(
        Uri.parse('https://flutterkaigi-2026-proxy.jiyuujinunite.workers.dev/sponsorships'),
      );

      if (!mounted) {
        return;
      }

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponseBody = json.decode(response.body) as Map<String, dynamic>;
        final List<dynamic> data = jsonResponseBody['data'] as List<dynamic>;

        setState(() {
          _sponsorships = data.map((json) => Sponsorship.fromJson(json as Map<String, dynamic>)).toList();
          _isLoading = false;
        });
      } else {
        setState(() {
          _error = 'Failed to load sponsors (Status: ${response.statusCode})';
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

  @override
  Component build(BuildContext context) {
    final platinumSponsors = _sponsorships.where((s) => s.tier == 'platinum').toList();
    final goldSponsors = _sponsorships.where((s) => s.tier == 'gold').toList();
    final silverSponsors = _sponsorships.where((s) => s.tier == 'silver').toList();
    final bronzeSponsors = _sponsorships.where((s) => s.tier == 'bronze').toList();
    final jobboardSponsors = _sponsorships.where((s) => s.company.jobboard != null).toList();

    return section(id: 'sponsor', [
      div(classes: 'container', [
        h2([Component.text('Sponsors')]),

        if (_isLoading)
          div(classes: 'loading', [Component.text('Loading sponsors...')])
        else if (_error != null)
          div(classes: 'error', [Component.text(_error!)])
        else ...[
          if (platinumSponsors.isNotEmpty) ...[
            h3(classes: 'tier-title platinum', [Component.text('PLATINUM SPONSORS')]),
            div(classes: 'sponsor-flex platinum-tier', [
              for (var s in platinumSponsors) _sponsorLogo(s.company.name, s.company.logoUrl, s.company.websiteUrl, true),
            ]),
          ],

          if (goldSponsors.isNotEmpty) ...[
            h3(classes: 'tier-title gold', [Component.text('GOLD SPONSORS')]),
            div(classes: 'sponsor-flex gold-tier', [
              for (var s in goldSponsors) _sponsorLogo(s.company.name, s.company.logoUrl, s.company.websiteUrl, false),
            ]),
          ],

          if (silverSponsors.isNotEmpty) ...[
            h3(classes: 'tier-title silver', [Component.text('SILVER SPONSORS')]),
            div(classes: 'sponsor-flex silver-tier', [
              for (var s in silverSponsors) _sponsorLogo(s.company.name, s.company.logoUrl, s.company.websiteUrl, false),
            ]),
          ],

          if (bronzeSponsors.isNotEmpty) ...[
            h3(classes: 'tier-title silver', [Component.text('BRONZE SPONSORS')]),
            div(classes: 'sponsor-flex silver-tier', [
              for (var s in bronzeSponsors) _sponsorLogo(s.company.name, s.company.logoUrl, s.company.websiteUrl, false),
            ]),
          ],
        ],
        
        div(classes: 'sponsor-cta', [
          p([Component.text('Sponsor recruitment! Would your company like to support FlutterKaigi 2026?')]),
          a(
            // href: 'https://flutterkaigi-2026-sponsorship.pages.dev/',
            href: 'javascript:void(0)',
            classes: 'btn-link disabled', 
            attributes: {'aria-disabled': 'true', 'tabindex': '-1'}, 
            [Component.text('Request sponsorship materials →')]
          ),
        ]),

        if (jobboardSponsors.isNotEmpty) ...[
          h2([Component.text('JOB BOARD')]),
          div(classes: 'sponsor-flex job-board-tier', [
            for (var s in jobboardSponsors)
              _sponsorLogo(s.company.name, s.company.logoUrl, s.company.jobboard!.url, false),
          ]),
        ], 
      ]),
    ]);
  }

  Component _sponsorLogo(String name, String imgUrl, String websiteUrl, bool isLarge) {
    return a(href: websiteUrl, target: Target.blank, classes: 'sponsor-link', [
      div(classes: 'sponsor-card ${isLarge ? 'large' : 'medium'}', [
        img(src: imgUrl, alt: name),
      ]),
    ]);
  }
}
