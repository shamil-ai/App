import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/site_content.dart';
import '../data/site_urls.dart';
import '../router.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';
import 'nav_drawer.dart';

/// Top green bar (.top-navbar-green) + sticky white navbar (.main-navbar).
class SiteNavHeader extends StatefulWidget {
  final NavPageType activePage;
  final void Function(String route, {String? section})? onNavigate;

  const SiteNavHeader({
    super.key,
    required this.activePage,
    this.onNavigate,
  });

  @override
  State<SiteNavHeader> createState() => _SiteNavHeaderState();
}

class _SiteNavHeaderState extends State<SiteNavHeader> {
  bool _menuOpen = false;
  OverlayEntry? _loginOverlay;
  final LayerLink _loginLink = LayerLink();

  void _navigate(String route, {String? section}) {
    _removeLoginOverlay();
    if (widget.onNavigate != null) {
      widget.onNavigate!(route, section: section);
      return;
    }
    if (section != null) {
      context.go('$route?section=$section');
    } else {
      context.go(route);
    }
  }

  Future<void> _openExternal(String url) async {
    final uri = Uri.parse(url);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  void _toggleLoginDropdown() {
    if (_loginOverlay != null) {
      _removeLoginOverlay();
      return;
    }
    _loginOverlay = OverlayEntry(
      builder: (context) => GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: _removeLoginOverlay,
        child: Stack(
          children: [
            Positioned(
              width: 210,
              child: CompositedTransformFollower(
                link: _loginLink,
                targetAnchor: Alignment.bottomRight,
                followerAnchor: Alignment.topRight,
                offset: const Offset(0, 8),
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
                      boxShadow: AppSpacing.shadowLg,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          SiteContent.candidateRole,
                          style: AppTextStyles.base(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryGreen,
                          ),
                        ),
                        const SizedBox(height: 6),
                        SizedBox(
                          width: double.infinity,
                          child: GestureDetector(
                            onTap: () => _navigate(AppRouter.login),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primaryGreen,
                                borderRadius:
                                    BorderRadius.circular(AppSpacing.radiusSm),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                SiteContent.loginLabel,
                                style: AppTextStyles.base(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        SizedBox(
                          width: double.infinity,
                          child: GestureDetector(
                            onTap: () => _navigate(AppRouter.admission),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.darkSlate,
                                borderRadius:
                                    BorderRadius.circular(AppSpacing.radiusSm),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                SiteContent.registrationLabel,
                                style: AppTextStyles.base(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 8),
                          child: Divider(
                            height: 1,
                            color: AppColors.slate200,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
    Overlay.of(context).insert(_loginOverlay!);
  }

  void _removeLoginOverlay() {
    _loginOverlay?.remove();
    _loginOverlay = null;
  }

  @override
  void dispose() {
    _removeLoginOverlay();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hPad = AppSpacing.containerHorizontalPadding(context);
    final small480 = AppSpacing.isSmallPhone480(context);
    final isHome = widget.activePage == NavPageType.home;
    final isProjects = widget.activePage == NavPageType.projects;
    final socialGap = small480 ? 12.0 : 16.0;
    final socialSize = small480 ? 14.0 : 16.0;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Top Green Bar
        Container(
          width: double.infinity,
          color: AppColors.primaryGreen,
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: hPad),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  isHome
                      ? SiteContent.brandTitleUpper
                      : SiteContent.brandTitle.toUpperCase(),
                  style: AppTextStyles.topBarBrand(context),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    GestureDetector(
                      onTap: () => _openExternal(
                        isProjects
                            ? SiteUrls.youtubeProjects
                            : SiteUrls.youtubeHome,
                      ),
                      child: FaIcon(
                        FontAwesomeIcons.youtube,
                        color: AppColors.white.withOpacity(0.95),
                        size: socialSize,
                      ),
                    ),
                    SizedBox(width: socialGap),
                    GestureDetector(
                      onTap: () => _openExternal(
                        isProjects
                            ? SiteUrls.instagramProjects
                            : SiteUrls.instagramHome,
                      ),
                      child: FaIcon(
                        FontAwesomeIcons.instagram,
                        color: AppColors.white.withOpacity(0.95),
                        size: socialSize,
                      ),
                    ),
                    if (isHome) ...[
                      SizedBox(width: socialGap),
                      GestureDetector(
                        onTap: () => _openExternal(SiteUrls.facebookHome),
                        child: FaIcon(
                          FontAwesomeIcons.facebookF,
                          color: AppColors.white.withOpacity(0.95),
                          size: socialSize,
                        ),
                      ),
                    ],
                  ],
                ),
                if (isHome)
                  CompositedTransformTarget(
                    link: _loginLink,
                    child: GestureDetector(
                      onTap: _toggleLoginDropdown,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: small480 ? 8 : 12,
                          vertical: small480 ? 4 : 5,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusSm),
                          border: Border.all(color: AppColors.white),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x1A000000),
                              blurRadius: 5,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            FaIcon(
                              FontAwesomeIcons.lock,
                              size: small480 ? 10 : 11,
                              color: AppColors.primaryGreen,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              SiteContent.loginRegisterLabel,
                              style: AppTextStyles.topBarLoginBtn(context),
                            ),
                            const SizedBox(width: 4),
                            FaIcon(
                              FontAwesomeIcons.caretDown,
                              size: 10,
                              color: AppColors.primaryGreen,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),

        // Main Sticky White Navbar
        Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            color: AppColors.white,
            border: Border(
              bottom: BorderSide(color: AppColors.borderSubtle, width: 1),
            ),
            boxShadow: AppSpacing.shadowSm,
          ),
          padding: EdgeInsets.symmetric(
            horizontal: hPad,
            vertical: widget.activePage == NavPageType.contact ? 15 : 12,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () => _navigate(AppRouter.home),
                child: Image.asset(
                  SiteUrls.logoGreenCalligraphy,
                  height: isProjects ? 45 : 40,
                  fit: BoxFit.contain,
                ),
              ),
              GestureDetector(
                onTap: () => setState(() => _menuOpen = !_menuOpen),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(
                      color: isProjects || widget.activePage == NavPageType.fest
                          ? Colors.transparent
                          : const Color(0x1A000000),
                    ),
                  ),
                  child: Icon(
                    Icons.menu,
                    size: 26,
                    color: isProjects || widget.activePage == NavPageType.fest
                        ? AppColors.primaryGreen
                        : AppColors.textMuted,
                  ),
                ),
              ),
            ],
          ),
        ),

        // Collapsible Menu
        NavDrawer(
          activePage: widget.activePage,
          isOpen: _menuOpen,
          onClose: () => setState(() => _menuOpen = false),
          onNavigate: _navigate,
        ),
      ],
    );
  }
}

/// Top green bar + header specifically used on Login & Dashboard pages.
class CompactPortalTopBar extends StatelessWidget {
  final Widget rightAction;

  const CompactPortalTopBar({super.key, required this.rightAction});

  @override
  Widget build(BuildContext context) {
    final hPad = AppSpacing.containerHorizontalPadding(context);
    return Container(
      width: double.infinity,
      color: AppColors.primaryGreen,
      padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            SiteContent.brandTitleUpper,
            style: AppTextStyles.base(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.white,
            ),
          ),
          rightAction,
        ],
      ),
    );
  }
}
