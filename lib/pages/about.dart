import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import 'package:website_2026/generated/l10n.dart';
import 'package:website_2026/styles.dart';

class About extends StatelessComponent {
  const About({super.key});

  @override
  Component build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return section(id: 'about', [
      div(classes: 'container', [
        h2([Component.text(l10n.aboutAndCommunity)]),
        p(classes: 'section-subtitle', [Component.text(l10n.conferenceDescription)]),

        div(classes: 'about-grid', [
          div(classes: 'about-card highlight', [
            h3([Component.text(l10n.organizer)]),
            p([Component.text(l10n.conference)]),
            p(classes: 'description', [
              Component.text(l10n.organizerDescription),
            ]),
          ]),

          _aboutItem(
            context,
            l10n.communityTitle, 
            l10n.communityDescription,
            'https://docs.google.com/forms/d/e/1FAIpQLSe6AhOMKNBHBOWtoT60f1MNNC2sk1RJ3K7sU_NsIJ1dVT2Q7A/viewform?usp=dialog'
          ),
        ]),

        div(classes: 'support-banner', [
          p([Component.text(l10n.supportBannerText)]),
          a(href: 'https://github.com/FlutterKaigi', target: Target.blank, classes: 'btn-outline', [
            Component.text(l10n.viewGitHubRepo),
          ]),
        ]),
      ]),
    ]);
  }

  Component _aboutItem(BuildContext context, String title, String desc, String url) {
    final l10n = AppLocalizations.of(context)!;

    return div(classes: 'about-card', [
      h3([Component.text(title)]),
      p(classes: 'description', [Component.text(desc)]),
      a(href: url, target: Target.blank, classes: 'text-link', [Component.text(l10n.learnMore)]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('#about').styles(
      backgroundColor: DesignTokens.background,
    ),

    css('.about-grid').styles(
      display: Display.grid,
      margin: Margin.only(top: 40.px),
      raw: {
        'grid-template-columns': 'repeat(auto-fit, minmax(300px, 1fr))',
        'gap': '32px',
      },
    ),

    css('.about-card', [
      css('&').styles(
        display: Display.flex,
        padding: Padding.all(40.px),
        radius: BorderRadius.circular(24.px),
        shadow: BoxShadow(
          blur: 25.px,
          color: Color('rgba(0, 0, 0, 0.04)'),
          offsetX: 0.px,
          offsetY: 8.px,
        ),
        flexDirection: FlexDirection.column,
        backgroundColor: Colors.white,
      ),
      css('&.highlight').styles(
        raw: {'border-top': '5px solid ${DesignTokens.primary.value}'}, // Deep Purple
      ),
      css('h3').styles(
        margin: Margin.zero,
        color: DesignTokens.text,
        fontSize: 1.4.rem,
        fontWeight: FontWeight.w700,
      ),
      css('.description').styles(
        margin: Margin.symmetric(vertical: 20.px),
        color: DesignTokens.muted,
        fontSize: 1.05.rem,
        lineHeight: 1.7.em,
      ),
    ]),

    css('.text-link').styles(
      margin: Margin.only(top: Unit.auto),
      color: DesignTokens.primary,
      fontWeight: FontWeight.bold,
      textDecoration: TextDecoration.none,
      raw: {
        'border-bottom': '1px solid ${DesignTokens.primary.value}33',
        'width': 'fit-content',
      },
    ),

    css('.support-banner', [
      css('&').styles(
        padding: Padding.all(48.px),
        margin: Margin.only(top: 80.px),
        radius: BorderRadius.circular(24.px),
        color: Colors.white,
        textAlign: TextAlign.center,
        raw: {
          'background': 'linear-gradient(135deg, ${DesignTokens.text.value} 0%, ${DesignTokens.primary.value} 100%)',
        },
      ),
      css('p').styles(
        margin: Margin.zero,
        fontSize: 1.2.rem,
        fontWeight: FontWeight.w500,
        raw: {'letter-spacing': '0.02em'},
      ),
      css('.btn-outline').styles(
        display: Display.inlineBlock,
        padding: Padding.symmetric(horizontal: 32.px, vertical: 14.px),
        margin: Margin.only(top: 24.px),
        radius: BorderRadius.circular(12.px),
        transition: Transition('all', duration: Duration(milliseconds: 200)),
        color: Colors.white,
        fontWeight: FontWeight.bold,
        textDecoration: TextDecoration.none,
        raw: {'border': '1px solid rgba(255,255,255,0.4)'},
      ),
      css('.btn-outline:hover').styles(
        transform: Transform.translate(y: (-2).px),
        backgroundColor: Color('rgba(255,255,255,0.1)'),
      ),
    ]),

    css.media(MediaQuery.screen(maxWidth: 600.px), [
      css('.support-banner').styles(
        padding: Padding.symmetric(horizontal: 24.px, vertical: 40.px),
      ),
    ]),
  ];
}
