import 'package:flutter/material.dart';
import '../data/site_content.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';
import '../widgets/footer.dart';
import '../widgets/nav_bar.dart';
import '../widgets/nav_drawer.dart';

/// Exact clone of manhaj-projects.html.
class ProjectsScreen extends StatefulWidget {
  const ProjectsScreen({super.key});

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = AppSpacing.isTabletOrBelow768(context);
    final hPad = AppSpacing.containerHorizontalPadding(context);

    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const SiteNavHeader(activePage: NavPageType.projects),
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  children: [
                    // Page Banner
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 40),
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: isMobile ? 60 : 80,
                      ),
                      decoration: BoxDecoration(
                        gradient: AppColors.greenGradient,
                        borderRadius: BorderRadius.vertical(
                          bottom: Radius.circular(
                            isMobile ? AppSpacing.radiusMd : AppSpacing.radiusLg,
                          ),
                        ),
                        boxShadow: AppSpacing.shadowMd,
                      ),
                      child: Column(
                        children: [
                          Text(
                            SiteContent.projectsBannerTitle,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.projectsBannerTitle(context),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            SiteContent.projectsBannerSubtitle.toUpperCase(),
                            textAlign: TextAlign.center,
                            style: AppTextStyles.base(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: AppColors.paleGreen,
                              letterSpacing: 1.0,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Projects Grid
                    Padding(
                      padding: EdgeInsets.fromLTRB(
                        isMobile ? 15 : hPad,
                        20,
                        isMobile ? 15 : hPad,
                        isMobile ? 40 : 60,
                      ),
                      child: isMobile
                          ? Column(
                              children: [
                                for (var i = 0;
                                    i < SiteContent.projects.length;
                                    i++) ...[
                                  _ProjectCard(item: SiteContent.projects[i]),
                                  if (i < SiteContent.projects.length - 1)
                                    const SizedBox(height: 25),
                                ],
                              ],
                            )
                          : Wrap(
                              spacing: 30,
                              runSpacing: 30,
                              children: SiteContent.projects
                                  .map(
                                    (p) => SizedBox(
                                      width: 340,
                                      child: _ProjectCard(item: p),
                                    ),
                                  )
                                  .toList(),
                            ),
                    ),

                    SiteFooter(
                      variant: FooterVariant.projects,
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
}

class _ProjectCard extends StatelessWidget {
  final ProjectItem item;

  const _ProjectCard({required this.item});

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
              height: 220,
              color: AppColors.paleGreen,
              child: Image.asset(
                item.imageAsset,
                width: double.infinity,
                height: 220,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: AppTextStyles.base(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textDark,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: 40,
                    height: 3,
                    decoration: BoxDecoration(
                      color: AppColors.lightGreen,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    item.description,
                    style: AppTextStyles.base(
                      fontSize: 15.2,
                      color: AppColors.textMuted,
                      height: 1.6,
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
