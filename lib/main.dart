import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Fonts are bundled in assets/google_fonts/. Never fetch from Google's CDN.
  GoogleFonts.config.allowRuntimeFetching = false;

  await _preloadFonts();
  runApp(const PortfolioApp());
}

/// Loads every font weight the site uses before the first frame, so text
/// doesn't appear in a fallback font and then jump when the real one loads.
/// Keep this list in sync with the fonts in assets/google_fonts/.
Future<void> _preloadFonts() async {
  try {
    // Creating the styles starts loading the fonts; pendingFonts waits.
    await GoogleFonts.pendingFonts([
      GoogleFonts.inter(),
      GoogleFonts.inter(fontWeight: FontWeight.w500),
      GoogleFonts.inter(fontWeight: FontWeight.w600),
      GoogleFonts.inter(fontWeight: FontWeight.w700),
    ]).timeout(const Duration(seconds: 4));
  } catch (e) {
    // Start the app anyway; affected text uses a fallback font.
    debugPrint('Font preload incomplete: $e');
  }
}
