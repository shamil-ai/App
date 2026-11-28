import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import '../data/site_content.dart';
import '../data/site_urls.dart';
import '../router.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';
import '../widgets/chat_assistant.dart';
import '../widgets/cta_banner.dart';
import '../widgets/director_card.dart';
import '../widgets/footer.dart';
import '../widgets/hero_video.dart';
import '../widgets/nav_bar.dart';
import '../widgets/nav_drawer.dart';
import '../widgets/news_card.dart';
import '../widgets/scroll_effects.dart';
import '../widgets/stats_row.dart';
import '../widgets/testimonial_slider.dart';
import '../widgets/whatsapp_fab.dart';

/// Exact clone of index.html (Home page).
class HomeScreen extends StatefulWidget {
  final String? initialSection;

  const HomeScreen({super.key, this.initialSection});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _aboutKey = GlobalKey();
  late final AnimationController _heroAnim;

  @override
  void initState() {
    super.initState();
    _heroAnim = AnimationController(
      vsync: this,
      duration: AppSpacing.fadeLoadDuration,
    )..forward();

    if (widget.initialSection == 'about') {
      WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToAbout());
    }
  }

  void _scrollToAbout() {
    final ctx = _aboutKey.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 550),
        curve: Curves.easeInOut,
      );
    }
  }

  void _handleNav(String route, {String? section}) {
    if (route == AppRouter.home && section == 'about') {
      _scrollToAbout();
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
    _heroAnim.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hPad = AppSpacing.containerHorizontalPadding(context);
    final screenH = AppSpacing.screenHeight(context);
    final isBelow992 = AppSpacing.isBelow992(context);
    final isBelow768 = AppSpacing.isTabletOrBelow768(context);
    final heroMinH = isBelow992 ? screenH * 0.55 : screenH * 0.70;

    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Column(
              children: [
                SiteNavHeader(
                  activePage: NavPageType.home,
                  onNavigate: _handleNav,
                ),
                Expanded(
                  child: SingleChildScrollView(
                    controller: _scrollController,
                    child: Column(
                      children: [
                        // Hero Video Section
                        HeroVideo(
                          minHeight: heroMinH,
                          bottomRadius: AppSpacing.radiusLg,
                          overlayColor: AppColors.heroOverlay,
                          child: AnimatedBuilder(
                            animation: _heroAnim,
                            builder: (context, child) {
                              final curve = CurvedAnimation(
                                parent: _heroAnim,
                                curve: Curves.easeOut,
                              );
                              return Opacity(
                                opacity: curve.value,
                                child: Transform.translate(
                                  offset: Offset(0, 20 * (1 - curve.value)),
                                  child: child,
                                ),
                              );
                            },
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  SiteContent.heroTitle,
                                  textAlign: TextAlign.center,
                                  style: AppTextStyles.heroTitle(context),
                                ),
                                const SizedBox(height: 25),
                                YellowActionButton(
                                  label: SiteContent.readMore,
                                  onPressed: _scrollToAbout,
                                ),
                              ],
                            ),
                          ),
                        ),

                        // Overlapping Info Cards Section
                        Transform.translate(
                          offset: Offset(0, isBelow768 ? -30 : -50),
                          child: Padding(
                            padding: EdgeInsets.fromLTRB(hPad, 0, hPad, 10),
                            child: isBelow768
                                ? Column(
                                    children: [
                                      _HomeInfoCard(
                                        isGreen: true,
                                        title: SiteContent.manhajProjectsTitle,
                                        body: SiteContent.manhajProjectsDesc,
                                        scrollController: _scrollController,
                                        onTap: () =>
                                            context.go(AppRouter.projects),
                                      ),
                                      const SizedBox(height: 30),
                                      _HomeInfoCard(
                                        isGreen: false,
                                        title: SiteContent.manhajFestivalTitle,
                                        body: SiteContent.manhajFestivalDesc,
                                        scrollController: _scrollController,
                                        onTap: () => context.go(AppRouter.fest),
                                      ),
                                    ],
                                  )
                                : Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: _HomeInfoCard(
                                          isGreen: true,
                                          title:
                                              SiteContent.manhajProjectsTitle,
                                          body: SiteContent.manhajProjectsDesc,
                                          scrollController: _scrollController,
                                          onTap: () =>
                                              context.go(AppRouter.projects),
                                        ),
                                      ),
                                      const SizedBox(width: 30),
                                      Expanded(
                                        child: _HomeInfoCard(
                                          isGreen: false,
                                          title:
                                              SiteContent.manhajFestivalTitle,
                                          body: SiteContent.manhajFestivalDesc,
                                          scrollController: _scrollController,
                                          onTap: () =>
                                              context.go(AppRouter.fest),
                                        ),
                                      ),
                                    ],
                                  ),
                          ),
                        ),

                        // Director Section
                        DirectorCard(scrollController: _scrollController),

                        // Admission Join Banner
                        CtaBanner(
                          scrollController: _scrollController,
                          isJoinBanner: true,
                        ),

                        // About Us Section (#about)
                        Container(
                          key: _aboutKey,
                          width: double.infinity,
                          color: AppColors.white,
                          padding: EdgeInsets.symmetric(
                            horizontal: hPad,
                            vertical: AppSpacing.sectionVertical,
                          ),
                          child: isBelow992
                              ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _aboutTextColumn(),
                                    const SizedBox(height: 30),
                                    _aboutImageColumn(),
                                  ],
                                )
                              : Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      flex: 10,
                                      child: _aboutTextColumn(),
                                    ),
                                    const SizedBox(width: 50),
                                    Expanded(
                                      flex: 15,
                                      child: _aboutImageColumn(),
                                    ),
                                  ],
                                ),
                        ),

                        // Stats Counters
                        StatsRow(
                          items: SiteContent.homeCounters,
                          scrollController: _scrollController,
                          isFestCard: false,
                        ),

                        // Testimonials
                        TestimonialSlider(scrollController: _scrollController),

                        // News
                        NewsCard(scrollController: _scrollController),

                        // Dark CTA Banner
                        CtaBanner(
                          scrollController: _scrollController,
                          isJoinBanner: false,
                        ),

                        // Footer
                        SiteFooter(
                          variant: FooterVariant.home,
                          scrollController: _scrollController,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // Floating WhatsApp Button
            const Positioned(
              bottom: 25,
              right: 25,
              child: WhatsappFab(),
            ),

            // Floating AI Chatbot Bubble & Window
            const Positioned.fill(
              child: ChatAssistantOverlay(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _aboutTextColumn() {
    return ScrollReveal(
      scrollController: _scrollController,
      type: ScrollAnimateType.slideLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            SiteContent.aboutUsSubTitle,
            style: AppTextStyles.subTitleEyebrow(),
          ),
          const SizedBox(height: 10),
          SlideScrollText(
            text: SiteContent.aboutUsBody,
            scrollController: _scrollController,
            textAlign: TextAlign.justify,
            style: AppTextStyles.body(context, color: AppColors.textDark),
          ),
        ],
      ),
    );
  }

  Widget _aboutImageColumn() {
    return ScrollReveal(
      scrollController: _scrollController,
      type: ScrollAnimateType.slideRight,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          boxShadow: AppSpacing.shadowMd,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          child: Image.asset(
            SiteUrls.aboutImage,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}

class _HomeInfoCard extends StatelessWidget {
  final bool isGreen;
  final String title;
  final String body;
  final ScrollController scrollController;
  final VoidCallback onTap;

  const _HomeInfoCard({
    required this.isGreen,
    required this.title,
    required this.body,
    required this.scrollController,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ScrollReveal(
      scrollController: scrollController,
      type: isGreen
          ? ScrollAnimateType.slideLeft
          : ScrollAnimateType.slideRight,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(40, 40, 40, 75),
        decoration: BoxDecoration(
          gradient: isGreen ? AppColors.greenGradient : null,
          color: isGreen ? null : AppColors.white,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          boxShadow: AppSpacing.shadowMd,
          border: isGreen ? null : Border.all(color: AppColors.slate100),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.cardTitle(
                    color: isGreen ? AppColors.white : AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 15),
                SlideScrollText(
                  text: body,
                  scrollController: scrollController,
                  style: AppTextStyles.body(
                    context,
                    color: isGreen ? AppColors.white : AppColors.textDark,
                  ),
                ),
              ],
            ),
            Positioned(
              bottom: -50,
              right: -15,
              child: GestureDetector(
                onTap: onTap,
                child: Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: isGreen ? AppColors.white25 : AppColors.paleGreen,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: const FaIcon(
                    FontAwesomeIcons.arrowRight,
                    size: 16,
                    color: AppColors.primaryGreen,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
