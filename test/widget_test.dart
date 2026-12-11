import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nandu_portfolio/app.dart';
import 'package:nandu_portfolio/data/portfolio_data.dart';

void main() {
  setUp(() => GoogleFonts.config.allowRuntimeFetching = false);

  Future<void> pumpApp(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    // Load the bundled Inter files for real, so layout is measured with the
    // site's font rather than the wide fallback test font.
    await tester.runAsync(() async {
      for (final w in [400, 500, 600, 700]) {
        GoogleFonts.inter(fontWeight: FontWeight.values[w ~/ 100 - 1]);
      }
      await GoogleFonts.pendingFonts();
    });
    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(seconds: 1));
  }

  testWidgets('renders the hero and every section on desktop', (tester) async {
    await pumpApp(tester, const Size(1440, 900));

    expect(find.text(PortfolioData.heroHeadline), findsOneWidget);
    for (final title in [
      PortfolioData.aboutTitle,
      PortfolioData.experienceTitle,
      PortfolioData.projectsTitle,
      PortfolioData.skillsTitle,
      PortfolioData.contactTitle,
    ]) {
      expect(find.text(title), findsOneWidget, reason: title);
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('theme toggle switches between light and dark', (tester) async {
    await pumpApp(tester, const Size(1440, 900));
    Brightness brightness() => Theme.of(
      tester.element(find.text(PortfolioData.heroHeadline)),
    ).brightness;

    final before = brightness();
    await tester.tap(
      find.byTooltip(
        before == Brightness.dark
            ? 'Switch to light theme'
            : 'Switch to dark theme',
      ),
    );
    // The theme change animates; wait for it to finish.
    await tester.pumpAndSettle();
    expect(brightness(), isNot(before));
  });

  for (final size in const [Size(320, 640), Size(390, 844), Size(820, 1180)]) {
    testWidgets('lays out at ${size.width.toInt()}px without overflow', (
      tester,
    ) async {
      await pumpApp(tester, size);
      expect(find.byTooltip('Menu'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
