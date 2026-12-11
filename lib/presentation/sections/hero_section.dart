import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../core/utils/url_helper.dart';
import '../../data/portfolio_data.dart';
import '../widgets/animated_entrance.dart';
import '../widgets/section_wrapper.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback onViewProjects;

  const HeroSection({super.key, required this.onViewProjects});

  @override
  Widget build(BuildContext context) {
    final mobile = Breakpoints.isMobile(context);
    final desktop = Breakpoints.isDesktop(context);

    return Padding(
      padding: EdgeInsets.only(
        top: mobile ? 48 : 104,
        bottom: mobile ? 72 : 120,
      ),
      child: ContentContainer(
        child: desktop
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(child: _HeroText(onViewProjects: onViewProjects)),
                  const SizedBox(width: 72),
                  const AnimatedEntrance(
                    delay: Duration(milliseconds: 200),
                    child: _Portrait(size: 320),
                  ),
                ],
              )
            : _HeroText(onViewProjects: onViewProjects, showAvatar: true),
      ),
    );
  }
}

class _HeroText extends StatelessWidget {
  final VoidCallback onViewProjects;
  final bool showAvatar;

  const _HeroText({required this.onViewProjects, this.showAvatar = false});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final mobile = Breakpoints.isMobile(context);

    final byline = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(PortfolioData.name, style: theme.textTheme.titleLarge),
        const SizedBox(height: 2),
        Text(
          '${PortfolioData.role} · ${PortfolioData.location}',
          style: theme.textTheme.bodySmall?.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedEntrance(
          child: showAvatar
              ? Row(
                  children: [
                    const _Portrait(size: 64),
                    const SizedBox(width: 16),
                    Expanded(child: byline),
                  ],
                )
              : byline,
        ),
        SizedBox(height: mobile ? 28 : 36),
        AnimatedEntrance(
          delay: const Duration(milliseconds: 80),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Semantics(
              header: true,
              child: Text(
                PortfolioData.heroHeadline,
                style: mobile
                    ? theme.textTheme.displaySmall
                    : theme.textTheme.displayMedium,
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        AnimatedEntrance(
          delay: const Duration(milliseconds: 160),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Text(
              PortfolioData.heroSummary,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ),
        ),
        const SizedBox(height: 40),
        AnimatedEntrance(
          delay: const Duration(milliseconds: 240),
          child: Flex(
            // Side by side on wider screens; full-width and stacked on phones.
            direction: mobile ? Axis.vertical : Axis.horizontal,
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: mobile
                ? CrossAxisAlignment.stretch
                : CrossAxisAlignment.center,
            spacing: 12,
            children: [
              FilledButton(
                onPressed: onViewProjects,
                child: const Text('View my work'),
              ),
              OutlinedButton.icon(
                onPressed: openResume,
                icon: const Icon(Icons.description_outlined, size: 18),
                label: const Text('View resume'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        AnimatedEntrance(
          delay: const Duration(milliseconds: 320),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final link in PortfolioData.contactLinks.take(3))
                IconButton(
                  tooltip: link.label,
                  onPressed: () => launchExternalUrl(link.url),
                  color: colors.onSurfaceVariant,
                  icon: FaIcon(link.icon, size: 18),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Circular profile photo with a hairline ring. The source image is a
/// circle on a black square, so a circular crop avoids black corners.
class _Portrait extends StatelessWidget {
  final double size;

  const _Portrait({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(1),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: ClipOval(
        child: Image.asset(
          'assets/images/profile.jpeg',
          fit: BoxFit.cover,
          semanticLabel: 'Photo of ${PortfolioData.name}',
        ),
      ),
    );
  }
}
