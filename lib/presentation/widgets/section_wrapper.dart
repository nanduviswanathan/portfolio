import 'package:flutter/material.dart';

import 'animated_entrance.dart';

/// Layout breakpoints, by viewport width.
abstract final class Breakpoints {
  /// Below this: phone layout (single column, menu instead of nav links).
  static const double mobile = 720;

  /// At or above this: multi-column desktop layouts.
  static const double desktop = 1024;

  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < mobile;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= desktop;
}

/// Centres its child in a column of at most [maxWidth], with responsive
/// side padding. Every section and the header use it, so edges line up.
class ContentContainer extends StatelessWidget {
  static const double maxWidth = 1120;

  final Widget child;

  const ContentContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final side = Breakpoints.isMobile(context) ? 24.0 : 40.0;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: maxWidth + 80),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: side),
          child: child,
        ),
      ),
    );
  }
}

/// A page section: header (eyebrow + title + optional intro) and content,
/// with consistent vertical rhythm. [tinted] sections use the surface colour
/// to separate them from their neighbours.
class SectionWrapper extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String? intro;
  final Widget child;
  final bool tinted;

  const SectionWrapper({
    super.key,
    required this.eyebrow,
    required this.title,
    this.intro,
    required this.child,
    this.tinted = false,
  });

  @override
  Widget build(BuildContext context) {
    final mobile = Breakpoints.isMobile(context);
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: tinted ? colors.surfaceContainerLow : colors.surface,
        border: Border(top: BorderSide(color: colors.outlineVariant)),
      ),
      padding: EdgeInsets.symmetric(vertical: mobile ? 72 : 112),
      child: ContentContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedEntrance(
              child: SectionHeader(
                eyebrow: eyebrow,
                title: title,
                intro: intro,
              ),
            ),
            SizedBox(height: mobile ? 40 : 56),
            child,
          ],
        ),
      ),
    );
  }
}

/// Small accent eyebrow, section title and optional intro paragraph.
class SectionHeader extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String? intro;

  const SectionHeader({
    super.key,
    required this.eyebrow,
    required this.title,
    this.intro,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mobile = Breakpoints.isMobile(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          eyebrow.toUpperCase(),
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.primary,
          ),
        ),
        const SizedBox(height: 12),
        Semantics(
          header: true,
          child: Text(
            title,
            style: mobile
                ? theme.textTheme.headlineSmall
                : theme.textTheme.headlineMedium,
          ),
        ),
        if (intro != null) ...[
          const SizedBox(height: 16),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Text(
              intro!,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
