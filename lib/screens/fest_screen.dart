import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import '../data/site_content.dart';
import '../data/site_urls.dart';
import '../router.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';
import '../widgets/footer.dart';
import '../widgets/nav_bar.dart';
import '../widgets/nav_drawer.dart';
import '../widgets/result_checker.dart';
import '../widgets/scroll_effects.dart';
import '../widgets/stats_row.dart';

/// Exact clone of Manhajul-fest.html (Alif 2k26).
class FestScreen extends StatefulWidget {
  final String? initialSection;

  const FestScreen({super.key, this.initialSection});

  @override
  State<FestScreen> createState() => _FestScreenState();
}

class _FestScreenState extends State<FestScreen> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _entertainmentKey = GlobalKey();
  final GlobalKey _resultsKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    if (widget.initialSection != null) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => _scrollToSection(widget.initialSection!),
      );
    }
  }

  void _scrollToSection(String section) {
    GlobalKey? key;
    if (section == 'about') {
      key = _aboutKey;
    } else if (section == 'entertainment' || section == 'programs') {
      key = _entertainmentKey;
    } else if (section == 'results') {
      key = _resultsKey;
    }
    final ctx = key?.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 550),
        curve: Curves.easeInOut,
      );
    }
  }

  void _handleNav(String route, {String? section}) {
    if (route == AppRouter.fest && section != null) {
      _scrollToSection(section);
      return;
    }
    if (section != null) {
      context.go('$route?section=$section');
    } else {
      context.go(route);
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = AppSpacing.isTabletOrBelow768(context);
    final hPad = AppSpacing.containerHorizontalPadding(context);
    final screenH = AppSpacing.screenHeight(context);

    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            SiteNavHeader(
              activePage: NavPageType.fest,
              onNavigate: _handleNav,
            ),
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  children: [
                    // Hero Section
                    Container(
                      width: double.infinity,
                      constraints: BoxConstraints(minHeight: screenH * 0.60),
                      margin: const EdgeInsets.only(bottom: 40),
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: isMobile ? 40 : 60,
                      ),
                      decoration: BoxDecoration(
                        gradient: AppColors.greenGradient,
                        borderRadius: BorderRadius.vertical(
                          bottom: Radius.circular(
                            isMobile
                                ? AppSpacing.radiusLg
                                : AppSpacing.radiusFestHero,
                          ),
                        ),
                        boxShadow: AppSpacing.shadowMd,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            SiteContent.festHeroTitle,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.festHeroTitle(context),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            SiteContent.festHeroSubtitle.toUpperCase(),
                            textAlign: TextAlign.center,
                            style: AppTextStyles.festHeroSubtitle(context),
                          ),
                          const SizedBox(height: 30),
                          GestureDetector(
                            onTap: () => _scrollToSection('results'),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 35,
                                vertical: 14,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.cardBg,
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusPill,
                                ),
                                boxShadow: AppSpacing.shadowMd,
                              ),
                              child: Text(
                                SiteContent.festCheckResults,
                                style: AppTextStyles.base(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primaryGreen,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // ABOUT Fest (#about)
                    Container(
                      key: _aboutKey,
                      padding: EdgeInsets.symmetric(
                        horizontal: hPad,
                        vertical: 60,
                      ),
                      child: isMobile
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _aboutText(),
                                const SizedBox(height: 35),
                                _festPhotoGrid(),
                              ],
                            )
                          : Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(child: _aboutText()),
                                const SizedBox(width: 50),
                                Expanded(child: _festPhotoGrid()),
                              ],
                            ),
                    ),

                    // Counters Card
                    StatsRow(
                      items: SiteContent.festCounters,
                      scrollController: _scrollController,
                      isFestCard: true,
                    ),

                    // Entertainment Section (#entertainment)
                    Container(
                      key: _entertainmentKey,
                      padding: EdgeInsets.symmetric(
                        horizontal: hPad,
                        vertical: 60,
                      ),
                      child: Column(
                        children: [
                          Text(
                            SiteContent.festWaitingTitle,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.sectionHeading(fontSize: 32),
                          ),
                          const SizedBox(height: 15),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 600),
                            child: Text(
                              SiteContent.festWaitingDesc,
                              textAlign: TextAlign.center,
                              style: AppTextStyles.body(context),
                            ),
                          ),
                          const SizedBox(height: 40),
                          if (isMobile)
                            const Column(
                              children: [
                                _EntCard(
                                  icon: FontAwesomeIcons.palette,
                                  bannerLabel: SiteContent.artFightBanner,
                                  title: SiteContent.creativeArtsTitle,
                                  items: SiteContent.creativeArtsItems,
                                ),
                                SizedBox(height: 35),
                                _EntCard(
                                  icon: FontAwesomeIcons.microphoneLines,
                                  bannerLabel: SiteContent.stageEventsBanner,
                                  title: SiteContent.stagePerformancesTitle,
                                  items: SiteContent.stagePerformancesItems,
                                ),
                              ],
                            )
                          else
                            const Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: _EntCard(
                                    icon: FontAwesomeIcons.palette,
                                    bannerLabel: SiteContent.artFightBanner,
                                    title: SiteContent.creativeArtsTitle,
                                    items: SiteContent.creativeArtsItems,
                                  ),
                                ),
                                SizedBox(width: 35),
                                Expanded(
                                  child: _EntCard(
                                    icon: FontAwesomeIcons.microphoneLines,
                                    bannerLabel: SiteContent.stageEventsBanner,
                                    title: SiteContent.stagePerformancesTitle,
                                    items: SiteContent.stagePerformancesItems,
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ),

                    // Results Section (#results)
                    Container(
                      key: _resultsKey,
                      child: const ResultChecker(),
                    ),

                    SiteFooter(
                      variant: FooterVariant.fest,
                      scrollController: _scrollController,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _aboutText() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          SiteContent.festAboutTitle,
          style: AppTextStyles.sectionHeading(fontSize: 32),
        ),
        const SizedBox(height: 15),
        SlideScrollText(
          text: SiteContent.festAboutDesc,
          scrollController: _scrollController,
          style: AppTextStyles.base(
            fontSize: 16.8,
            color: AppColors.textMuted,
            height: 1.6,
          ),
        ),
      ],
    );
  }

  Widget _festPhotoGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: SiteUrls.festHomeImages.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 20,
        crossAxisSpacing: 20,
        mainAxisExtent: 150,
      ),
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            boxShadow: AppSpacing.shadowSm,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            child: Image.asset(
              SiteUrls.festHomeImages[index],
              fit: BoxFit.cover,
            ),
          ),
        );
      },
    );
  }
}

class _EntCard extends StatelessWidget {
  final IconData icon;
  final String bannerLabel;
  final String title;
  final List<String> items;

  const _EntCard({
    required this.icon,
    required this.bannerLabel,
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        boxShadow: AppSpacing.shadowMd,
        border: Border.all(color: AppColors.slate100),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 180,
              decoration: const BoxDecoration(
                gradient: AppColors.festCardBannerGradient,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FaIcon(icon, size: 30, color: AppColors.primaryGreen),
                  const SizedBox(height: 10),
                  Text(
                    bannerLabel,
                    style: AppTextStyles.base(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryGreen,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.base(
                      fontSize: 20.8,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 15),
                  for (var i = 0; i < items.length; i++)
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        border: i == items.length - 1
                            ? null
                            : const Border(
                                bottom: BorderSide(color: AppColors.slate100),
                              ),
                      ),
                      child: Row(
                        children: [
                          const FaIcon(
                            FontAwesomeIcons.solidCircleCheck,
                            size: 14,
                            color: AppColors.lightGreen,
                          ),
                          const SizedBox(width: 11),
                          Expanded(
                            child: Text(
                              items[i],
                              style: AppTextStyles.body(context),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
