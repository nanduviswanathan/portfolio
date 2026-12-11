import 'package:flutter/material.dart';

import '../../data/portfolio_data.dart';
import '../widgets/animated_entrance.dart';
import '../widgets/section_wrapper.dart';

/// Work history and education.
class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final jobs = PortfolioData.experience;

    return SectionWrapper(
      eyebrow: 'Experience',
      title: PortfolioData.experienceTitle,
      tinted: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (i, job) in jobs.indexed) ...[
            if (i > 0) const _EntryDivider(),
            AnimatedEntrance(
              child: _Entry(
                period: job.period,
                title: job.role,
                subtitle: '${job.company} · ${job.location}',
                bullets: job.bullets,
              ),
            ),
          ],
          const SizedBox(height: 64),
          Text(
            'EDUCATION',
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24),
          const AnimatedEntrance(
            child: _Entry(
              period: PortfolioData.educationPeriod,
              title: PortfolioData.educationDegree,
              subtitle: PortfolioData.educationInstitution,
            ),
          ),
        ],
      ),
    );
  }
}

class _EntryDivider extends StatelessWidget {
  const _EntryDivider();

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.symmetric(vertical: 40),
    child: Divider(),
  );
}

/// One row: dates on the left (desktop) or on top (mobile), then title,
/// subtitle and optional bullet points.
class _Entry extends StatelessWidget {
  final String period;
  final String title;
  final String subtitle;
  final List<String> bullets;

  const _Entry({
    required this.period,
    required this.title,
    required this.subtitle,
    this.bullets = const [],
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final mobile = Breakpoints.isMobile(context);
    final muted = colors.onSurfaceVariant;

    final dates = Text(
      period,
      style: theme.textTheme.bodySmall?.copyWith(color: muted),
    );

    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: theme.textTheme.titleLarge),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: theme.textTheme.bodyMedium?.copyWith(color: muted),
        ),
        if (bullets.isNotEmpty) ...[
          const SizedBox(height: 20),
          for (final (i, bullet) in bullets.indexed) ...[
            if (i > 0) const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  // Centres the dot on the first line of text.
                  padding: const EdgeInsets.only(top: 11),
                  child: Container(
                    width: 5,
                    height: 5,
                    decoration: BoxDecoration(
                      color: colors.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    bullet,
                    style: theme.textTheme.bodyMedium?.copyWith(color: muted),
                  ),
                ),
              ],
            ),
          ],
        ],
      ],
    );

    if (mobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [dates, const SizedBox(height: 8), details],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 240,
          child: Padding(padding: const EdgeInsets.only(top: 4), child: dates),
        ),
        const SizedBox(width: 32),
        Expanded(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: details,
          ),
        ),
      ],
    );
  }
}
