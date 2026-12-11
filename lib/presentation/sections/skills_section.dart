import 'package:flutter/material.dart';

import '../../data/portfolio_data.dart';
import '../widgets/animated_entrance.dart';
import '../widgets/section_wrapper.dart';
import '../widgets/tag_chip.dart';

/// Skills grouped by area: group name on the left (desktop) or on top
/// (mobile), skills as chips.
class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mobile = Breakpoints.isMobile(context);
    final groups = PortfolioData.skillGroups;

    return SectionWrapper(
      eyebrow: 'Skills',
      title: PortfolioData.skillsTitle,
      tinted: true,
      child: Column(
        children: [
          for (final (i, group) in groups.indexed) ...[
            if (i > 0)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 28),
                child: Divider(),
              ),
            AnimatedEntrance(
              child: _SkillGroup(
                title: group.title,
                skills: group.skills,
                stacked: mobile,
                titleStyle: theme.textTheme.titleMedium,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _SkillGroup extends StatelessWidget {
  final String title;
  final List<String> skills;
  final bool stacked;
  final TextStyle? titleStyle;

  const _SkillGroup({
    required this.title,
    required this.skills,
    required this.stacked,
    required this.titleStyle,
  });

  @override
  Widget build(BuildContext context) {
    final chips = Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [for (final skill in skills) TagChip(label: skill)],
    );

    if (stacked) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: titleStyle),
          const SizedBox(height: 16),
          chips,
        ],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 252,
          child: Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Text(title, style: titleStyle),
          ),
        ),
        const SizedBox(width: 32),
        Expanded(child: chips),
      ],
    );
  }
}
