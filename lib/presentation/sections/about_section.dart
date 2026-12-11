import 'package:flutter/material.dart';

import '../../data/portfolio_data.dart';
import '../widgets/animated_entrance.dart';
import '../widgets/icon_badge.dart';
import '../widgets/section_wrapper.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final desktop = Breakpoints.isDesktop(context);

    const bio = AnimatedEntrance(child: _Bio());
    const focus = AnimatedEntrance(
      delay: Duration(milliseconds: 120),
      child: _FocusAreas(),
    );

    return SectionWrapper(
      eyebrow: 'About',
      title: PortfolioData.aboutTitle,
      child: desktop
          ? const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 6, child: bio),
                SizedBox(width: 64),
                Expanded(flex: 5, child: focus),
              ],
            )
          : const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [bio, SizedBox(height: 40), focus],
            ),
    );
  }
}

class _Bio extends StatelessWidget {
  const _Bio();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.bodyLarge?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (i, paragraph) in PortfolioData.aboutParagraphs.indexed) ...[
          if (i > 0) const SizedBox(height: 20),
          Text(paragraph, style: style),
        ],
      ],
    );
  }
}

class _FocusAreas extends StatelessWidget {
  const _FocusAreas();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      children: [
        for (final (i, area) in PortfolioData.focusAreas.indexed) ...[
          if (i > 0) const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: colors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: colors.outlineVariant),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconBadge(icon: area.icon),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(area.title, style: theme.textTheme.titleMedium),
                      const SizedBox(height: 6),
                      Text(
                        area.description,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
