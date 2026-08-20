import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import 'package:website_2026/generated/l10n.dart';
import 'package:website_2026/styles.dart';

class Home extends StatelessComponent {
  const Home({super.key});

  @override
  Component build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return section(id: 'home', [
      div(classes: 'light-blur', []),

      div(classes: 'assemble-visual', [
        div(classes: 'visual-circle circle-1', []),
        div(classes: 'visual-circle circle-2', []),
        // img(src: 'images/flutterkaigi_dash.png', classes: 'char-dash'),
        // img(src: 'images/flutterninjas_ninja.png', classes: 'char-ninja'),
      ]),

      div(classes: 'hero-container', [
        div(classes: 'hero-content', [
          span(classes: 'concept-badge', [Component.text('Assemble • ${l10n.date}')]),

          h1(classes: 'hero-main-copy', [
            Component.text(l10n.tagline1),
            br(),
            span(classes: 'text-gradient', [Component.text(l10n.tagline2)]),
          ]),

          p(classes: 'hero-description', [
            Component.text(l10n.message1),
            br(),
            Component.text(l10n.message2),
          ]),

          div(classes: 'hero-actions', [
            a(href: 'https://luma.com/flutterkaigi2026', classes: 'btn-ignite', [
              Component.text(l10n.joinTheExcitement),
              span(classes: 'btn-sub', [Component.text(l10n.salesStartInJuly)])
            ]),
            a(href: '/about', classes: 'btn-secondary', [Component.text(l10n.readThePolicy)]),
          ]),
        ]),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('#home').styles(
      display: Display.flex,
      position: Position.relative(),
      minHeight: 100.vh,
      overflow: Overflow.hidden,
      justifyContent: JustifyContent.center,
      alignItems: AlignItems.center,
      backgroundColor: DesignTokens.background, 
    ),

    // css('.char-dash, .char-ninja').styles(
    //   position: Position.absolute(),
    //   zIndex: ZIndex(1),
    //   raw: {
    //     'filter': 'grayscale(100%) brightness(1.2)',
    //     'opacity': '0.15',
    //     'pointer-events': 'none',
    //   },
    // ),

    // css('.char-dash').styles(
    //   raw: {
    //     'top': '15%',
    //     'right': '5%',
    //     'width': '15vw',
    //     'transform': 'rotate(-10deg)',
    //   },
    // ),

    // css('.char-ninja').styles(
    //   raw: {
    //     'bottom': '10%',
    //     'right': '10%',
    //     'width': '18vw',
    //     'transform': 'rotate(15deg)',
    //   },
    // ),

    css('.hero-main-copy').styles(
      color: DesignTokens.text,
      fontSize: 5.rem,
      fontWeight: FontWeight.w900,
      lineHeight: 1.1.em,
    ),

    css('.text-gradient').styles(
      raw: {
        'background': 'linear-gradient(135deg, ${DesignTokens.primary.value} 0%, #7C4DFF 100%)',
        '-webkit-background-clip': 'text',
        '-webkit-text-fill-color': 'transparent',
      },
    ),

    css('.btn-ignite').styles(
      display: Display.inlineFlex,
      padding: Padding.symmetric(horizontal: 48.px, vertical: 20.px),
      radius: BorderRadius.circular(12.px),
      shadow: BoxShadow(
        blur: 20.px,
        color: Color('rgba(98, 0, 234, 0.25)'), 
        offsetX: 0.px,
        offsetY: 8.px,
      ),
      flexDirection: FlexDirection.column,
      alignItems: AlignItems.center,
      color: Colors.white,
      fontWeight: FontWeight.bold,
      textDecoration: TextDecoration.none,
      backgroundColor: DesignTokens.primary,
    ),

    css('.btn-sub').styles(
      display: Display.block,
      margin: Margin.only(top: 6.px),
      opacity: 0.8,
      fontSize: 0.75.rem,
      fontWeight: FontWeight.normal,
    ),

    css('.btn-secondary').styles(
      color: DesignTokens.primary,
      fontWeight: FontWeight.w600,
      textDecoration: TextDecoration.none,
      raw: {'border-bottom': '2px solid rgba(98, 0, 234, 0.2)'},
    ),

    css('.hero-description').styles(
      color: DesignTokens.muted,
    ),

    css('.hero-container').styles(
      position: Position.relative(),
      zIndex: ZIndex(1),
      width: 100.percent,
      maxWidth: DesignTokens.containerWidth.px, 
      padding: Padding.symmetric(horizontal: 40.px),
    ),
  ];
}
