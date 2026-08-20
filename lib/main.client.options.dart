// dart format off
// ignore_for_file: type=lint

// GENERATED FILE, DO NOT MODIFY
// Generated with jaspr_builder

import 'package:jaspr/client.dart';

import 'package:website_2026/components/header.dart' deferred as _header;
import 'package:website_2026/pages/sponsor.dart' deferred as _sponsor;
import 'package:website_2026/pages/timetable.dart' deferred as _timetable;

/// Default [ClientOptions] for use with your Jaspr project.
///
/// Use this to initialize Jaspr **before** calling [runApp].
///
/// Example:
/// ```dart
/// import 'main.client.options.dart';
///
/// void main() {
///   Jaspr.initializeApp(
///     options: defaultClientOptions,
///   );
///
///   runApp(...);
/// }
/// ```
ClientOptions get defaultClientOptions => ClientOptions(
  clients: {
    'header': ClientLoader(
      (p) => _header.Header(),
      loader: _header.loadLibrary,
    ),
    'sponsor': ClientLoader(
      (p) => _sponsor.Sponsor(),
      loader: _sponsor.loadLibrary,
    ),
    'timetable': ClientLoader(
      (p) => _timetable.Timetable(),
      loader: _timetable.loadLibrary,
    ),
  },
);
