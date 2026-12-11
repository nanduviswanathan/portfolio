import 'package:url_launcher/url_launcher.dart';

import '../../data/portfolio_data.dart';

/// Utility to launch external URLs safely.
Future<void> launchExternalUrl(String url) async {
  final uri = Uri.parse(url);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.platformDefault);
  }
}

/// Opens the resume PDF (web/resume/) in a new browser tab, where visitors
/// can read, print or save it. Resolved against the page URL, so it works
/// under any base href (e.g. /portfolio/ on GitHub Pages).
Future<void> openResume() =>
    launchExternalUrl(Uri.base.resolve(PortfolioData.resumePath).toString());
