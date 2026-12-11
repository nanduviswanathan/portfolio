# nandu_portfolio

A new Flutter project.

## Updating content

- All text on the site lives in `lib/data/portfolio_data.dart`.
- The resunme buttons open `web/resume/Nandu-Viswanathan-Resume.pdf` in a new
  tab. To publish a new resume, replace that file (keep the name) and rebuild.
  Update `portfolio_data.dart` too so the site matches it.

## Build for GitHub Pages

```sh
flutter build web --wasm --release --base-href /portfolio/
```

- `--wasm` builds the WebAssembly (skwasm) renderer, which draws noticeably
  smoother than the default CanvasKit renderer. The output also contains the
  JavaScript build, which browsers without WebAssembly GC support load instead.
- GitHub Pages can't send the COOP/COEP headers that multi-threaded skwasm
  needs, so it runs single-threaded and logs a console warning about it.
  That's expected.
- `--base-href /portfolio/` matches the site's URL path.
- Fonts are bundled in `assets/google_fonts/`. If you use a new font or
  weight, add its `.ttf` there (named like `Inter-SemiBold.ttf`) and to
  `_preloadFonts` in `lib/main.dart`, or it will fall back to a default font.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
