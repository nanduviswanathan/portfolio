import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../core/utils/url_helper.dart';
import '../../data/portfolio_data.dart';
import '../widgets/animated_entrance.dart';
import '../widgets/section_wrapper.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final links = PortfolioData.contactLinks;

    return SectionWrapper(
      eyebrow: 'Contact',
      title: PortfolioData.contactTitle,
      intro: PortfolioData.contactIntro,
      child: AnimatedEntrance(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                FilledButton.icon(
                  onPressed: () => launchExternalUrl(links.first.url),
                  icon: const Icon(Icons.mail_outline_rounded, size: 18),
                  label: const Text('Email me'),
                ),
                OutlinedButton.icon(
                  onPressed: openResume,
                  icon: const Icon(Icons.description_outlined, size: 18),
                  label: const Text('View resume'),
                ),
              ],
            ),
            const SizedBox(height: 48),
            LayoutBuilder(
              builder: (context, constraints) {
                // Two columns of contact methods when there's room.
                final twoColumns = constraints.maxWidth >= 640;
                final tileWidth = twoColumns
                    ? (constraints.maxWidth - 16) / 2
                    : constraints.maxWidth;
                return Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    for (final link in links)
                      SizedBox(
                        width: tileWidth,
                        child: _ContactTile(
                          icon: link.icon,
                          label: link.label,
                          value: link.value,
                          url: link.url,
                        ),
                      ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// Bordered row showing a contact method and its value; opens the link.
class _ContactTile extends StatefulWidget {
  final FaIconData icon;
  final String label;
  final String value;
  final String url;

  const _ContactTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.url,
  });

  @override
  State<_ContactTile> createState() => _ContactTileState();
}

class _ContactTileState extends State<_ContactTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Semantics(
      link: true,
      label: '${widget.label}: ${widget.value}',
      excludeSemantics: true,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => launchExternalUrl(widget.url),
          onHover: (h) => setState(() => _hovered = h),
          borderRadius: BorderRadius.circular(12),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            decoration: BoxDecoration(
              color: colors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _hovered ? colors.primary : colors.outlineVariant,
              ),
            ),
            child: Row(
              children: [
                FaIcon(widget.icon, size: 18, color: colors.onSurfaceVariant),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.label,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        widget.value,
                        style: theme.textTheme.titleSmall,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_outward_rounded,
                  size: 18,
                  color: _hovered ? colors.primary : colors.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
