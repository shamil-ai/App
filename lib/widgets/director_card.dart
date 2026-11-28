import 'package:flutter/material.dart';
import '../data/site_content.dart';
import '../data/site_urls.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';
import 'scroll_effects.dart';

/// Home Director section (.director-section) matching CSS grid & scroll animations.
class DirectorCard extends StatelessWidget {
  final ScrollController scrollController;

  const DirectorCard({super.key, required this.scrollController});

  @override
  Widget build(BuildContext context) {
    final hPad = AppSpacing.containerHorizontalPadding(context);
    final isSingleCol = AppSpacing.isBelow992(context);

    final imageWidget = ScrollReveal(
      scrollController: scrollController,
      type: ScrollAnimateType.slideLeft,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          boxShadow: AppSpacing.shadowMd,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          child: Image.asset(
            SiteUrls.directorImage,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );

    final textWidget = ScrollReveal(
      scrollController: scrollController,
      type: ScrollAnimateType.slideRight,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            SiteContent.directorSubTitle,
            style: AppTextStyles.subTitleEyebrow(),
          ),
          const SizedBox(height: 5),
          Text(
            SiteContent.directorName,
            style: AppTextStyles.sectionHeading(fontSize: 28),
          ),
          const SizedBox(height: 20),
          SlideScrollText(
            text: SiteContent.directorBio,
            scrollController: scrollController,
            textAlign: TextAlign.justify,
            style: AppTextStyles.body(context, color: AppColors.textDark),
          ),
        ],
      ),
    );

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: hPad,
        vertical: AppSpacing.sectionVertical,
      ),
      child: isSingleCol
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                imageWidget,
                const SizedBox(height: 30),
                textWidget,
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(flex: 10, child: imageWidget),
                const SizedBox(width: 50),
                Expanded(flex: 15, child: textWidget),
              ],
            ),
    );
  }
}
