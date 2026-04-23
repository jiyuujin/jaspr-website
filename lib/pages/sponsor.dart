import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import 'package:website_2026/generated/l10n.dart';
import 'package:website_2026/styles.dart';

class Sponsor extends StatelessComponent {
  const Sponsor({super.key});

  @override
  Component build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return section(id: 'sponsor', [
      div(classes: 'container', [
        h2([Component.text(l10n.sponsor)]),
        // p(classes: 'section-subtitle', [Component.text(l10n.sponsorSubtitle)]]),

        // h3(classes: 'tier-title platinum', [Component.text(l10n.platinumSponsors)]),
        // div(classes: 'sponsor-flex platinum-tier', [
        //   _sponsorLogo('Google Cloud', 'https://upload.wikimedia.org/wikipedia/commons/5/51/Google_Cloud_logo.svg', true),
        //   _sponsorLogo('GitHub', 'https://upload.wikimedia.org/wikipedia/commons/9/91/Octicons-mark-github.svg', true),
        // ]),

        // h3(classes: 'tier-title gold', [Component.text(l10n.goldSponsors)]),
        // div(classes: 'sponsor-flex gold-tier', [
        //   _sponsorLogo('Flutter', 'https://storage.googleapis.com/cms-storage-bucket/0dbfcc7459443574c3d2.png', false),
        //   _sponsorLogo('Firebase', 'https://firebase.google.com/downloads/brand-guidelines/SVG/logo-standard.svg', false),
        //   _sponsorLogo('Dart', 'https://upload.wikimedia.org/wikipedia/commons/7/7e/Dart-logo.png', false),
        // ]),
        
        div(classes: 'sponsor-cta', [
          p([Component.text(l10n.sponsorRecruitment)]),
          a(href: 'https://flutterkaigi-2026-sponsorship.pages.dev/', classes: 'btn-link', [Component.text(l10n.requestSponsorshipMaterials)]),
        ]),
      ]),
    ]);
  }

  Component _sponsorLogo(String name, String imgUrl, bool isLarge) {
    return div(classes: 'sponsor-card ${isLarge ? 'large' : 'medium'}', [
      img(src: imgUrl, alt: name),
    ]);
  }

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

    css('.sponsor-flex').styles(
      display: Display.flex,
      justifyContent: JustifyContent.center,
      alignItems: AlignItems.center,
      gap: Gap.all(40.px),
      raw: {'flex-wrap': 'wrap'},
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
      css('&.large').styles(width: 300.px, height: 150.px),
      css('&.medium').styles(width: 220.px, height: 110.px),
      css('img').styles(
        maxWidth: 85.percent,
        maxHeight: 65.percent,
        transition: Transition('all', duration: Duration(milliseconds: 250)),
        raw: {'object-fit': 'contain', 'filter': 'grayscale(100%) opacity(0.6)'},
      ),
      css('&:hover img').styles(
        raw: {'filter': 'grayscale(0%) opacity(1)'},
      ),
    ]),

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
  ];
}
