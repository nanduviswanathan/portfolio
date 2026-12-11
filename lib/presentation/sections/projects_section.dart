import 'package:flutter/material.dart';

import '../../data/models/project_model.dart';
import '../../data/portfolio_data.dart';
import '../widgets/animated_entrance.dart';
import '../widgets/icon_badge.dart';
import '../widgets/section_wrapper.dart';
import '../widgets/tag_chip.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  static const double _gap = 24;

  @override
  Widget build(BuildContext context) {
    final cards = <Widget>[
      for (final project in PortfolioData.projects)
        _ProjectCard(project: project),
      if (PortfolioData.otherProjects.isNotEmpty) const _OtherProjectsCard(),
    ];

    return SectionWrapper(
      eyebrow: 'Selected work',
      title: PortfolioData.projectsTitle,
      intro: PortfolioData.projectsIntro,
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Two columns when there's room, otherwise one.
          final columns = constraints.maxWidth >= 760 ? 2 : 1;
          final rows = <List<Widget>>[
            for (var i = 0; i < cards.length; i += columns)
              cards.sublist(i, (i + columns).clamp(0, cards.length)),
          ];

          return Column(
            children: [
              for (final (r, row) in rows.indexed) ...[
                if (r > 0) const SizedBox(height: _gap),
                // Cards in a row share the height of the tallest one.
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final (c, card) in row.indexed) ...[
                        if (c > 0) const SizedBox(width: _gap),
                        Expanded(
                          child: AnimatedEntrance(
                            delay: Duration(milliseconds: 100 * c),
                            child: card,
                          ),
                        ),
                      ],
                      // Keep a lone last card at half width.
                      if (row.length < columns) ...[
                        const SizedBox(width: _gap),
                        const Expanded(child: SizedBox()),
                      ],
                    ],
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

/// Shared card frame.
class _Card extends StatelessWidget {
  final Widget child;

  const _Card({required this.child});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: child,
    );
  }
}

class _ProjectCard extends StatelessWidget {
  final ProjectModel project;

  const _ProjectCard({required this.project});

  /// Technology chips shown before collapsing the rest into "+N".
  static const int _maxChips = 6;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final tech = project.technologies;
    final shown = tech.take(_maxChips).toList();
    final hidden = tech.skip(_maxChips).toList();

    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconBadge(icon: project.icon, size: 44),
          const SizedBox(height: 20),
          Text(project.title, style: theme.textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(
            project.role,
            style: theme.textTheme.labelMedium?.copyWith(color: colors.primary),
          ),
          const SizedBox(height: 12),
          Text(
            project.highlights.join(' '),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const Spacer(),
          const SizedBox(height: 24),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final t in shown) TagChip(label: t),
              if (hidden.isNotEmpty)
                Tooltip(
                  message: hidden.join(', '),
                  child: Semantics(
                    label: 'and ${hidden.length} more: ${hidden.join(', ')}',
                    excludeSemantics: true,
                    child: TagChip(label: '+${hidden.length}'),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Smaller projects, listed by name.
class _OtherProjectsCard extends StatelessWidget {
  const _OtherProjectsCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const IconBadge(icon: Icons.apps_rounded, size: 44),
          const SizedBox(height: 20),
          Text('Other projects', style: theme.textTheme.titleLarge),
          const SizedBox(height: 16),
          for (final (i, p) in PortfolioData.otherProjects.indexed) ...[
            if (i > 0) const SizedBox(height: 14),
            Text(p.name, style: theme.textTheme.titleSmall),
            const SizedBox(height: 2),
            Text(
              p.details,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
