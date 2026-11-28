import 'dart:async';
import 'package:flutter/material.dart';
import '../data/site_content.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';
import 'scroll_effects.dart';

/// Auto-advancing 5s testimonial slider matching .testimonial-section CSS.
class TestimonialSlider extends StatefulWidget {
  final ScrollController scrollController;

  const TestimonialSlider({super.key, required this.scrollController});

  @override
  State<TestimonialSlider> createState() => _TestimonialSliderState();
}

class _TestimonialSliderState extends State<TestimonialSlider> {
  int _current = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(AppSpacing.testimonialInterval, (_) {
      if (!mounted) return;
      setState(() {
        _current = (_current + 1) % SiteContent.testimonials.length;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hPad = AppSpacing.containerHorizontalPadding(context);

    return ScrollReveal(
      scrollController: widget.scrollController,
      type: ScrollAnimateType.fadeIn,
      child: Container(
        width: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.greenGradient),
        padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 80),
        child: Column(
          children: [
            Text(
              SiteContent.testimonialsSubTitle,
              style: AppTextStyles.subTitleEyebrow(color: AppColors.yellowGold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 5),
            Text(
              SiteContent.testimonialsHeading,
              style: AppTextStyles.sectionHeading(
                color: AppColors.white,
                fontSize: 28,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 800),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: AnimatedSwitcher(
                  duration: AppSpacing.testimonialFadeDuration,
                  transitionBuilder: (child, anim) {
                    return FadeTransition(
                      opacity: anim,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0, 0.08),
                          end: Offset.zero,
                        ).animate(anim),
                        child: child,
                      ),
                    );
                  },
                  child: Text(
                    SiteContent.testimonials[_current],
                    key: ValueKey<int>(_current),
                    textAlign: TextAlign.center,
                    style: AppTextStyles.base(
                      fontSize: AppSpacing.clampVw(
                        context,
                        minPx: 16,
                        vwPercent: 3,
                        maxPx: 18.4,
                      ),
                      fontStyle: FontStyle.italic,
                      height: 1.7,
                      color: AppColors.paleGreen,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(SiteContent.testimonials.length, (i) {
                final active = i == _current;
                return GestureDetector(
                  onTap: () => setState(() => _current = i),
                  child: AnimatedContainer(
                    duration: AppSpacing.overlayFadeDuration,
                    margin: const EdgeInsets.symmetric(horizontal: 6),
                    height: 10,
                    width: active ? 20 : 10,
                    decoration: BoxDecoration(
                      color: active ? AppColors.yellowGold : AppColors.white40,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
