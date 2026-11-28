import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../router.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';

enum NavPageType { home, projects, fest, admission, contact }

/// Collapsible mobile navigation panel matching Bootstrap .navbar-collapse.
class NavDrawer extends StatefulWidget {
  final NavPageType activePage;
  final bool isOpen;
  final VoidCallback onClose;
  final void Function(String route, {String? section}) onNavigate;

  const NavDrawer({
    super.key,
    required this.activePage,
    required this.isOpen,
    required this.onClose,
    required this.onNavigate,
  });

  @override
  State<NavDrawer> createState() => _NavDrawerState();
}

class _NavDrawerState extends State<NavDrawer> {
  bool _festExpanded = false;

  @override
  Widget build(BuildContext context) {
    final showFestDropdown = widget.activePage == NavPageType.home ||
        widget.activePage == NavPageType.projects ||
        widget.activePage == NavPageType.fest;

    return AnimatedCrossFade(
      duration: AppSpacing.overlayFadeDuration,
      crossFadeState:
          widget.isOpen ? CrossFadeState.showSecond : CrossFadeState.showFirst,
      firstChild: const SizedBox(width: double.infinity, height: 0),
      secondChild: Container(
        width: double.infinity,
        color: AppColors.white,
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.containerHorizontalPadding(context),
          vertical: AppSpacing.sm,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _NavMenuTile(
              label: 'Home',
              active: widget.activePage == NavPageType.home,
              onTap: () {
                widget.onClose();
                widget.onNavigate(AppRouter.home);
              },
            ),
            _NavMenuTile(
              label: widget.activePage == NavPageType.admission
                  ? 'Projects'
                  : 'Manhaj Projects',
              active: widget.activePage == NavPageType.projects,
              onTap: () {
                widget.onClose();
                widget.onNavigate(AppRouter.projects);
              },
            ),
            if (showFestDropdown) ...[
              InkWell(
                onTap: () => setState(() => _festExpanded = !_festExpanded),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Manhaj Festival',
                        style: AppTextStyles.navLink(
                          active: widget.activePage == NavPageType.fest,
                          fontSize: widget.activePage == NavPageType.home
                              ? 15
                              : 14,
                        ),
                      ),
                      FaIcon(
                        _festExpanded
                            ? FontAwesomeIcons.caretUp
                            : FontAwesomeIcons.caretDown,
                        size: 12,
                        color: AppColors.textDark,
                      ),
                    ],
                  ),
                ),
              ),
              if (_festExpanded)
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    boxShadow: AppSpacing.shadowSm,
                    border: Border.all(color: AppColors.slate100),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _DropdownItemTile(
                        label: 'Alif 2k26 (Home)',
                        onTap: () {
                          widget.onClose();
                          widget.onNavigate(AppRouter.fest);
                        },
                      ),
                      _DropdownItemTile(
                        label: 'ABOUT Fest',
                        onTap: () {
                          widget.onClose();
                          widget.onNavigate(AppRouter.fest, section: 'about');
                        },
                      ),
                      _DropdownItemTile(
                        label: 'WHAT IS WAITING FOR YOU?',
                        onTap: () {
                          widget.onClose();
                          widget.onNavigate(
                            AppRouter.fest,
                            section: 'entertainment',
                          );
                        },
                      ),
                      _DropdownItemTile(
                        label: 'Check Results',
                        onTap: () {
                          widget.onClose();
                          widget.onNavigate(AppRouter.fest, section: 'results');
                        },
                      ),
                      if (widget.activePage == NavPageType.fest)
                        _DropdownItemTile(
                          label: 'Alif Gallery',
                          onTap: () {
                            widget.onClose();
                            widget.onNavigate(AppRouter.gallery);
                          },
                        ),
                    ],
                  ),
                ),
            ] else if (widget.activePage == NavPageType.admission)
              _NavMenuTile(
                label: 'Manhaj Festival',
                active: false,
                onTap: () {
                  widget.onClose();
                  widget.onNavigate(AppRouter.fest);
                },
              ),
            _NavMenuTile(
              label: 'Admission Form',
              active: widget.activePage == NavPageType.admission,
              onTap: () {
                widget.onClose();
                widget.onNavigate(AppRouter.admission);
              },
            ),
            _NavMenuTile(
              label: 'Contact Us',
              active: widget.activePage == NavPageType.contact,
              onTap: () {
                widget.onClose();
                widget.onNavigate(AppRouter.contact);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _NavMenuTile extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _NavMenuTile({
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Text(
          label,
          style: AppTextStyles.navLink(active: active),
        ),
      ),
    );
  }
}

class _DropdownItemTile extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _DropdownItemTile({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        child: Text(
          label,
          style: AppTextStyles.base(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.textDark,
          ),
        ),
      ),
    );
  }
}
