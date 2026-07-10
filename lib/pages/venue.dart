import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import 'package:website_2026/generated/l10n.dart';
import 'package:website_2026/styles.dart';

class Venue extends StatelessComponent {
  const Venue({super.key});

  @override
  Component build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return section(id: 'venue', [
      div(classes: 'container', [
        h2([Component.text(l10n.venue)]),
        
        div(classes: 'venue-grid', [
          div(classes: 'venue-map', [
            RawText('''
              <iframe 
                src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3241.838689334204!2d139.7530694757867!3d35.65634577259518!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x60188b30efb679bd%3A0xecfd0339e177450c!2z5rWc5p2-55S644Kz44Oz44OZ44Oz44K344On44Oz44Ob44O844Or!5e0!3m2!1sja!2sjp!4v1775286449655!5m2!1sja!2sjp"
                width="100%" height="100%" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade">
              </iframe>
            '''),
          ]),

          div(classes: 'venue-info', [
            h3([Component.text(l10n.venueName)]),
            p(classes: 'address', [Component.text(l10n.venueAddress)]),
            
            div(classes: 'access-methods', [
              div(classes: 'access-item', [
                span(classes: 'icon', [Component.text('🚆')]),
                p([Component.text(l10n.accessByTrain)]),
              ]),
              div(classes: 'access-item', [
                span(classes: 'icon', [Component.text('🚇')]),
                p([Component.text(l10n.accessBySubway)]),
              ]),
            ]),
            
            a(
              href: 'https://maps.app.goo.gl/xxxx', 
              target: Target.blank, 
              classes: 'map-link', 
              [Component.text(l10n.openInGoogleMaps)]
            ),
          ]),
        ]),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('#venue').styles(
      backgroundColor: Color('#FFFFFF'),
    ),

    css('.venue-grid', [
      css('&').styles(
        display: Display.flex,
        // gridTemplate: GridTemplate(
        //   columns: GridTracks([
        //     GridTrack.repeat(
        //       Repeat.autoFill(), // AutoFill() -> Repeat.autoFill()
        //       [GridTrack.minmax(min: 350.px, max: 1.fr)] // minmax -> GridTrack.minmax
        //     )
        //   ]),
        // ),
        margin: Margin.only(top: 40.px),
        radius: BorderRadius.circular(24.px),
        overflow: Overflow.hidden, 
        shadow: BoxShadow(
          blur: 30.px,
          color: Color('rgba(0,0,0,0.06)'),
          offsetX: 0.px,
          offsetY: 10.px,
        ),
        flexDirection: FlexDirection.row,
        backgroundColor: Color('#FDFDFF'),
        raw: {
          'display': 'grid',
          'grid-template-columns': 'repeat(auto-fill, minmax(400px, 1fr))',
        },
      ),
    ]),

    css('.venue-map').styles(
      minHeight: 450.px,
      backgroundColor: Color('#EEF2F6'),
      raw: {'filter': 'grayscale(10%) contrast(90%)'},
    ),

    css('.venue-info').styles(
      display: Display.flex,
      padding: Padding.all(48.px),
      flexDirection: FlexDirection.column,
      justifyContent: JustifyContent.center,
    ),
    
    css('.venue-info h3').styles(
      margin: Margin.only(bottom: 12.px),
      color: DesignTokens.text,
      fontSize: 2.rem,
      fontWeight: FontWeight.w800,
    ),

    css('.address').styles(
      margin: Margin.only(bottom: 32.px),
      color: DesignTokens.muted,
      fontSize: 1.1.rem,
    ),

    css('.access-item', [
      css('&').styles(
        display: Display.flex,
        margin: Margin.only(bottom: 20.px),
        alignItems: AlignItems.center,
        gap: Gap.all(16.px),
      ),
      css('.icon').styles(
        display: Display.flex,
        width: 40.px,
        height: 40.px,
        radius: BorderRadius.circular(10.px),
        justifyContent: JustifyContent.center,
        alignItems: AlignItems.center,
        fontSize: 1.2.rem,
        backgroundColor: Color('${DesignTokens.primary.value}0D'),
      ),
      css('p').styles(
        margin: Margin.zero, 
        color: DesignTokens.text,
        lineHeight: 1.6.em,
      ),
    ]),

    css('.map-link').styles(
      display: Display.inlineBlock,
      margin: Margin.only(top: 24.px),
      color: DesignTokens.primary,
      fontWeight: FontWeight.bold,
      textDecoration: TextDecoration.none,
      raw: {
        'border-bottom': '2px solid ${DesignTokens.primary.value}33',
        'width': 'fit-content',
        'transition': 'all 0.2s ease',
      },
    ),
    
    css('.map-link:hover').styles(
      raw: {'border-bottom-color': DesignTokens.primary.value},
    ),

    css.media(MediaQuery.screen(maxWidth: 900.px), [
      css('.venue-grid').styles(
        raw: {'grid-template-columns': '1fr'},
      ),
      css('.venue-info').styles(
        padding: Padding.all(32.px),
      ),
      css('.venue-map').styles(
        minHeight: 300.px,
      ),
    ]),
  ];
}
