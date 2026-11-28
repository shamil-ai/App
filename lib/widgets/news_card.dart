import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../data/site_content.dart';
import '../router.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';
import 'cta_banner.dart';
import 'scroll_effects.dart';

/// Home News section (.news-section) with 04 May card & Admission Details button.
class NewsCard extends StatelessWidget {
  final ScrollController scrollController;

  const NewsCard({super.key, required this.scrollController});

  @override
  Widget build(BuildContext context) {
    final hPad = AppSpacing.containerHorizontalPadding(context);

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: hPad,
        vertical: AppSpacing.sectionVertical,
      ),
      child: Column(
        children: [
          ScrollReveal(
            scrollController: scrollController,
            type: ScrollAnimateType.fadeIn,
            child: Text(
              SiteContent.newsHeading,
              style: AppTextStyles.sectionHeading(fontSize: 28),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 40),
          ScrollReveal(
            scrollController: scrollController,
            type: ScrollAnimateType.slideUp,
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 40),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                boxShadow: AppSpacing.shadowSm,
                border: const Border(
                  left: BorderSide(color: AppColors.lightGreen, width: 5),
                ),
              ),
              child: Wrap(
                spacing: 15,
                runSpacing: 15,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Container(
                    constraints: const BoxConstraints(minWidth: 80),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.paleGreen,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusBtn),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          SiteContent.newsDay,
                          style: AppTextStyles.base(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryGreen,
                            height: 1.2,
                          ),
                        ),
                        Text(
                          SiteContent.newsMonth.toUpperCase(),
                          style: AppTextStyles.base(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textMuted,
                            height: 1.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ConstrainedBox(
                    constraints: const BoxConstraints(minWidth: 200),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          SiteContent.newsTitle,
                          style: AppTextStyles.base(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textDark,
                            height: 1.3,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          SiteContent.newsDesc,
                          style: AppTextStyles.body(context),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          ScrollReveal(
            scrollController: scrollController,
            type: ScrollAnimateType.slideUp,
            child: YellowActionButton(
              label: SiteContent.admissionDetails,
              onPressed: () => context.go(AppRouter.admission),
            ),
          ),
        ],
      ),
    );
  }
}
