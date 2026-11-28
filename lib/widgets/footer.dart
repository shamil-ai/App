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

enum FooterVariant { home, projects, fest, gallery, contact, admission, login }

/// Dark #0f172a footer matching every page variant in docs/design_spec.md.
class SiteFooter extends StatelessWidget {
  final FooterVariant variant;
  final ScrollController? scrollController;

  const SiteFooter({
    super.key,
    required this.variant,
    this.scrollController,
  });

  Future<void> _launch(String url) async {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  void _scrollToTop() {
    scrollController?.animateTo(
      0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (variant == FooterVariant.admission || variant == FooterVariant.login) {
      return Container(
        width: double.infinity,
        color: AppColors.textDark,
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.containerHorizontalPadding(context),
          vertical: variant == FooterVariant.admission ? 40 : 20,
        ),
        alignment: Alignment.center,
        child: Text(
          variant == FooterVariant.admission
              ? SiteContent.copyrightFullAdmission
              : SiteContent.copyrightFullLogin,
          textAlign: TextAlign.center,
          style: AppTextStyles.base(
            fontSize: 13,
            color: AppColors.footerText,
          ),
        ),
      );
    }

    final hPad = AppSpacing.containerHorizontalPadding(context);
    final isMobile = AppSpacing.isTabletOrBelow768(context);
    final isHome = variant == FooterVariant.home;
    final isProjects = variant == FooterVariant.projects;
    final isContact = variant == FooterVariant.contact;

    final links = _linksForVariant(context);

    return Container(
      width: double.infinity,
      color: AppColors.textDark,
      padding: EdgeInsets.fromLTRB(
        hPad,
        isHome ? 50 : 40,
        hPad,
        20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isMobile)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _leftColumn(isHome: isHome, isContact: isContact),
                const SizedBox(height: 30),
                _centerColumn(links),
                const SizedBox(height: 30),
                _rightColumn(isHome: isHome, isContact: isContact),
              ],
            )
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 15,
                  child: _leftColumn(isHome: isHome, isContact: isContact),
                ),
                const SizedBox(width: 40),
                Expanded(flex: 10, child: _centerColumn(links)),
                const SizedBox(width: 40),
                Expanded(
                  flex: 15,
                  child: _rightColumn(isHome: isHome, isContact: isContact),
                ),
              ],
            ),
          SizedBox(height: isHome ? 40 : 30),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 20),
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: AppColors.footerBorder, width: 1),
              ),
            ),
            child: isContact
                ? Center(
                    child: Text(
                      SiteContent.copyrightFullContact,
                      style: AppTextStyles.base(
                        fontSize: 13,
                        color: AppColors.footerText,
                      ),
                    ),
                  )
                : isMobile
                    ? Column(
                        children: [
                          Text(
                            SiteContent.copyrightBrand,
                            style: AppTextStyles.base(
                              fontSize: 13,
                              color: isHome
                                  ? AppColors.footerDesc
                                  : AppColors.footerLink,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            SiteContent.allRightsReserved,
                            style: AppTextStyles.base(
                              fontSize: 13,
                              color: isHome
                                  ? AppColors.footerDesc
                                  : AppColors.footerLink,
                            ),
                          ),
                          const SizedBox(height: 15),
                          _socialRow(isHome: isHome, isProjects: isProjects),
                        ],
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Text(
                                SiteContent.copyrightBrand,
                                style: AppTextStyles.base(
                                  fontSize: 13,
                                  color: AppColors.footerDesc,
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8),
                                child: Text(
                                  '|',
                                  style: AppTextStyles.base(
                                    fontSize: 13,
                                    color: AppColors.textMuted,
                                  ),
                                ),
                              ),
                              Text(
                                SiteContent.allRightsReserved,
                                style: AppTextStyles.base(
                                  fontSize: 13,
                                  color: AppColors.footerDesc,
                                ),
                              ),
                            ],
                          ),
                          _socialRow(isHome: isHome, isProjects: isProjects),
                        ],
                      ),
          ),
        ],
      ),
    );
  }

  Widget _leftColumn({required bool isHome, required bool isContact}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!isContact) ...[
          Image.asset(
            SiteUrls.logoEmblem,
            width: isHome ? 80 : 90,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 15),
        ],
        Image.asset(
          SiteUrls.logoWhiteCalligraphy,
          width: isContact ? 150 : 180,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 15),
        Text(
          SiteContent.footerDesc,
          style: AppTextStyles.base(
            fontSize: 14,
            height: isHome ? 1.7 : 1.6,
            color: AppColors.footerDesc,
          ),
        ),
      ],
    );
  }

  Widget _centerColumn(List<_FooterLinkItem> links) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: links
          .map(
            (link) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: GestureDetector(
                onTap: link.onTap,
                child: Text(
                  link.label,
                  style: AppTextStyles.base(
                    fontSize: 14,
                    color: AppColors.footerLink,
                  ),
                ),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _rightColumn({required bool isHome, required bool isContact}) {
    final textColor = isHome ? AppColors.footerDesc : AppColors.footerLink;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          isContact
              ? 'Al Manhajul Hidaya,\nNediyiruppu, Malappuram,\nKerala, India – 673638'
              : SiteContent.footerAddress,
          style: AppTextStyles.base(
            fontSize: 14,
            height: 1.8,
            color: textColor,
          ),
        ),
        const SizedBox(height: 20),
        GestureDetector(
          onTap: () => _launch(SiteUrls.phoneTel),
          child: Text(
            SiteContent.footerPhoneDisplay,
            style: AppTextStyles.base(fontSize: 14, color: textColor),
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () => _launch(SiteUrls.emailMailto),
          child: Text(
            SiteContent.footerEmail,
            style: AppTextStyles.base(fontSize: 14, color: textColor),
          ),
        ),
      ],
    );
  }

  Widget _socialRow({required bool isHome, required bool isProjects}) {
    final iconColor = isHome ? AppColors.footerDesc : AppColors.footerLink;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: () {
            if (isHome) _launch(SiteUrls.facebookHome);
          },
          child: FaIcon(FontAwesomeIcons.facebookF, size: 16, color: iconColor),
        ),
        const SizedBox(width: 20),
        GestureDetector(
          onTap: () {
            if (isHome) {
              _launch(SiteUrls.instagramHome);
            } else if (isProjects) {
              _launch(SiteUrls.instagramProjects);
            }
          },
          child: FaIcon(FontAwesomeIcons.instagram, size: 16, color: iconColor),
        ),
        const SizedBox(width: 20),
        GestureDetector(
          onTap: () {
            if (isHome) {
              _launch(SiteUrls.youtubeHome);
            } else if (isProjects) {
              _launch(SiteUrls.youtubeProjects);
            }
          },
          child: FaIcon(FontAwesomeIcons.youtube, size: 16, color: iconColor),
        ),
        const SizedBox(width: 30),
        GestureDetector(
          onTap: _scrollToTop,
          child: FaIcon(FontAwesomeIcons.chevronUp, size: 20, color: iconColor),
        ),
      ],
    );
  }

  List<_FooterLinkItem> _linksForVariant(BuildContext context) {
    switch (variant) {
      case FooterVariant.home:
      case FooterVariant.projects:
        return [
          _FooterLinkItem('Home', () => context.go(AppRouter.home)),
          _FooterLinkItem(
            'About',
            () => context.go('${AppRouter.home}?section=about'),
          ),
          _FooterLinkItem('Projects', () => context.go(AppRouter.projects)),
          _FooterLinkItem('Events', () => context.go(AppRouter.fest)),
          // Colleges link is '#' on live site
          _FooterLinkItem('Colleges', _scrollToTop),
          _FooterLinkItem('Contact Us', () => context.go(AppRouter.contact)),
        ];
      case FooterVariant.fest:
        return [
          _FooterLinkItem('Home', () => context.go(AppRouter.home)),
          _FooterLinkItem(
            'About',
            () => context.go('${AppRouter.fest}?section=about'),
          ),
          _FooterLinkItem('Projects', () => context.go(AppRouter.projects)),
          _FooterLinkItem('Gallery', () => context.go(AppRouter.gallery)),
          _FooterLinkItem('Contact Us', () => context.go(AppRouter.contact)),
        ];
      case FooterVariant.gallery:
        return [
          _FooterLinkItem('Home', () => context.go(AppRouter.home)),
          _FooterLinkItem(
            'About',
            () => context.go('${AppRouter.home}?section=about'),
          ),
          _FooterLinkItem('Projects', () => context.go(AppRouter.projects)),
          _FooterLinkItem('Gallery', () => context.go(AppRouter.gallery)),
          _FooterLinkItem('Contact Us', () => context.go(AppRouter.contact)),
        ];
      case FooterVariant.contact:
        return [
          _FooterLinkItem('Home', () => context.go(AppRouter.home)),
          _FooterLinkItem('Projects', () => context.go(AppRouter.projects)),
          _FooterLinkItem('Admissions', () => context.go(AppRouter.admission)),
          _FooterLinkItem('Contact Us', () => context.go(AppRouter.contact)),
        ];
      case FooterVariant.admission:
      case FooterVariant.login:
        return const [];
    }
  }
}

class _FooterLinkItem {
  final String label;
  final VoidCallback onTap;

  const _FooterLinkItem(this.label, this.onTap);
}
