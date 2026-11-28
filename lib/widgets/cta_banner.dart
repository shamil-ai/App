import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import '../data/site_content.dart';
import '../router.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';
import 'scroll_effects.dart';

/// Yellow CTA button matching .btn-yellow CSS exactly.
class YellowActionButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const YellowActionButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.yellowGold,
          borderRadius: BorderRadius.circular(AppSpacing.radiusBtn),
          boxShadow: AppSpacing.yellowButtonShadow,
        ),
        child: Text(
          label.toUpperCase(),
          style: AppTextStyles.yellowButton(),
        ),
      ),
    );
  }
}

/// Home green "Admission Form / Join Now" banner & dark "Expert Team / Contact Us" banner.
class CtaBanner extends StatelessWidget {
  final ScrollController scrollController;
  final bool isJoinBanner;

  const CtaBanner({
    super.key,
    required this.scrollController,
    required this.isJoinBanner,
  });

  @override
  Widget build(BuildContext context) {
    final hPad = AppSpacing.containerHorizontalPadding(context);
    final isMobile = AppSpacing.isTabletOrBelow768(context);

    if (isJoinBanner) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: hPad),
        child: ScrollReveal(
          scrollController: scrollController,
          type: ScrollAnimateType.fadeIn,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 35),
            decoration: BoxDecoration(
              gradient: AppColors.greenGradient,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              boxShadow: AppSpacing.shadowMd,
            ),
            child: _BannerContent(
              isMobile: isMobile,
              leftChild: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const FaIcon(
                    FontAwesomeIcons.handshake,
                    size: 28,
                    color: AppColors.yellowGold,
                  ),
                  const SizedBox(width: 15),
                  Text(
                    SiteContent.admissionFormLabel,
                    style: AppTextStyles.base(
                      fontSize: AppSpacing.clampVw(
                        context,
                        minPx: 19.2,
                        vwPercent: 3,
                        maxPx: 24,
                      ),
                      fontWeight: FontWeight.w600,
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
              buttonLabel: SiteContent.joinNow,
              onPressed: () => context.go(AppRouter.admission),
            ),
          ),
        ),
      );
    }

    return ScrollReveal(
      scrollController: scrollController,
      type: ScrollAnimateType.fadeIn,
      child: Container(
        width: double.infinity,
        color: AppColors.textDark,
        padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 40),
        child: _BannerContent(
          isMobile: isMobile,
          leftChild: Text(
            SiteContent.ctaHeading,
            textAlign: isMobile ? TextAlign.center : TextAlign.left,
            style: AppTextStyles.base(
              fontSize: AppSpacing.clampVw(
                context,
                minPx: 19.2,
                vwPercent: 3,
                maxPx: 28.8,
              ),
              fontWeight: FontWeight.w600,
              color: AppColors.white,
            ),
          ),
          buttonLabel: SiteContent.contactUsLabel,
          onPressed: () => context.go(AppRouter.contact),
        ),
      ),
    );
  }
}

class _BannerContent extends StatelessWidget {
  final bool isMobile;
  final Widget leftChild;
  final String buttonLabel;
  final VoidCallback onPressed;

  const _BannerContent({
    required this.isMobile,
    required this.leftChild,
    required this.buttonLabel,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    if (isMobile) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          leftChild,
          const SizedBox(height: 20),
          YellowActionButton(label: buttonLabel, onPressed: onPressed),
        ],
      );
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(child: leftChild),
        const SizedBox(width: 20),
        YellowActionButton(label: buttonLabel, onPressed: onPressed),
      ],
    );
  }
}
