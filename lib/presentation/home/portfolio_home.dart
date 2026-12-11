import 'package:flutter/material.dart';

import '../../core/utils/url_helper.dart';
import '../../data/portfolio_data.dart';
import '../sections/about_section.dart';
import '../sections/contact_section.dart';
import '../sections/experience_section.dart';
import '../sections/hero_section.dart';
import '../sections/projects_section.dart';
import '../sections/skills_section.dart';
import '../widgets/section_wrapper.dart';

/// The single-page portfolio scaffold.
/// Owns the scroll controller, navigation keys, header and footer.
class PortfolioHome extends StatefulWidget {
  /// Switches between light and dark; receives the current brightness.
  final ValueChanged<Brightness> onToggleTheme;

  const PortfolioHome({super.key, required this.onToggleTheme});

  @override
  State<PortfolioHome> createState() => _PortfolioHomeState();
}

class _PortfolioHomeState extends State<PortfolioHome> {
  final ScrollController _scrollController = ScrollController();

  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _experienceKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  late final List<({String label, GlobalKey key})> _navItems = [
    (label: 'About', key: _aboutKey),
    (label: 'Experience', key: _experienceKey),
    (label: 'Projects', key: _projectsKey),
    (label: 'Skills', key: _skillsKey),
    (label: 'Contact', key: _contactKey),
  ];

  void _scrollTo(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 600),
      curve: Curves.easeInOutCubic,
    );
  }

  void _scrollToTop() => _scrollController.animateTo(
    0,
    duration: const Duration(milliseconds: 600),
    curve: Curves.easeInOutCubic,
  );

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _Header(
        navItems: _navItems,
        onNavigate: _scrollTo,
        onHome: _scrollToTop,
        onToggleTheme: () => widget.onToggleTheme(Theme.of(context).brightness),
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            // Each section paints into its own layer, so an animation in
            // one section doesn't repaint the rest of the page.
            RepaintBoundary(
              child: HeroSection(onViewProjects: () => _scrollTo(_projectsKey)),
            ),
            RepaintBoundary(child: AboutSection(key: _aboutKey)),
            RepaintBoundary(child: ExperienceSection(key: _experienceKey)),
            RepaintBoundary(child: ProjectsSection(key: _projectsKey)),
            RepaintBoundary(child: SkillsSection(key: _skillsKey)),
            RepaintBoundary(child: ContactSection(key: _contactKey)),
            const _Footer(),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────
// HEADER
// ─────────────────────────────────────────────────────────
class _Header extends StatelessWidget implements PreferredSizeWidget {
  final List<({String label, GlobalKey key})> navItems;
  final ValueChanged<GlobalKey> onNavigate;
  final VoidCallback onHome;
  final VoidCallback onToggleTheme;

  const _Header({
    required this.navItems,
    required this.onNavigate,
    required this.onHome,
    required this.onToggleTheme,
  });

  /// Below this width the nav links don't fit, so they move into a menu.
  static const double _fullNavMinWidth = 960;

  @override
  Size get preferredSize => const Size.fromHeight(68);

  @override
  Widget build(BuildContext context) {
    final useMenu = MediaQuery.sizeOf(context).width < _fullNavMinWidth;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final themeToggle = IconButton(
      tooltip: isDark ? 'Switch to light theme' : 'Switch to dark theme',
      onPressed: onToggleTheme,
      icon: Icon(
        isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
        size: 20,
      ),
    );

    return AppBar(
      toolbarHeight: 68,
      automaticallyImplyLeading: false,
      titleSpacing: 0,
      title: ContentContainer(
        child: Row(
          children: [
            _Wordmark(
              onTap: onHome,
              compact: MediaQuery.sizeOf(context).width < 360,
            ),
            const Spacer(),
            if (useMenu) ...[
              themeToggle,
              _MobileMenu(navItems: navItems, onNavigate: onNavigate),
            ] else ...[
              for (final item in navItems)
                TextButton(
                  onPressed: () => onNavigate(item.key),
                  child: Text(item.label),
                ),
              const SizedBox(width: 8),
              themeToggle,
              const SizedBox(width: 8),
              OutlinedButton.icon(
                onPressed: openResume,
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  minimumSize: const Size(0, 40),
                ),
                icon: const Icon(Icons.description_outlined, size: 18),
                label: const Text('Resume'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// "NV" monogram plus name (monogram only when [compact]); scrolls back to
/// the top.
class _Wordmark extends StatelessWidget {
  final VoidCallback onTap;
  final bool compact;

  const _Wordmark({required this.onTap, required this.compact});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Semantics(
      button: true,
      label: '${PortfolioData.name}, back to top',
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: colors.primary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  PortfolioData.initials,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: colors.onPrimary,
                    fontSize: 13,
                  ),
                ),
              ),
              if (!compact) ...[
                const SizedBox(width: 12),
                Text(PortfolioData.name, style: theme.textTheme.titleSmall),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _MobileMenu extends StatelessWidget {
  final List<({String label, GlobalKey key})> navItems;
  final ValueChanged<GlobalKey> onNavigate;

  const _MobileMenu({required this.navItems, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<int>(
      tooltip: 'Menu',
      icon: const Icon(Icons.menu_rounded),
      position: PopupMenuPosition.under,
      onSelected: (index) {
        if (index == navItems.length) {
          openResume();
        } else {
          onNavigate(navItems[index].key);
        }
      },
      itemBuilder: (_) => [
        for (final (i, item) in navItems.indexed)
          PopupMenuItem(value: i, child: Text(item.label)),
        const PopupMenuDivider(),
        PopupMenuItem(
          value: navItems.length,
          child: const Row(
            children: [
              Icon(Icons.description_outlined, size: 18),
              SizedBox(width: 10),
              Text('View resume'),
            ],
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────
// FOOTER
// ─────────────────────────────────────────────────────────
class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: ContentContainer(
        child: SizedBox(
          width: double.infinity,
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            runSpacing: 8,
            spacing: 24,
            children: [
              Text(PortfolioData.footerText, style: style),
              Text('Built with Flutter', style: style),
            ],
          ),
        ),
      ),
    );
  }
}
