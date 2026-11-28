import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import '../data/local_portal_store.dart';
import '../data/site_content.dart';
import '../data/site_urls.dart';
import '../router.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';
import '../widgets/nav_bar.dart';

/// Exact clone of candidate-dashboard.html + js/candidate-dashboard.js.
class CandidateDashboardScreen extends StatefulWidget {
  const CandidateDashboardScreen({super.key});

  @override
  State<CandidateDashboardScreen> createState() =>
      _CandidateDashboardScreenState();
}

class _CandidateDashboardScreenState extends State<CandidateDashboardScreen> {
  StudentProfile? _student;
  bool _checkingAuth = true;

  @override
  void initState() {
    super.initState();
    _loadStudent();
  }

  Future<void> _loadStudent() async {
    final s = await LocalPortalStore.getCurrentStudent();
    if (!mounted) return;
    if (s == null) {
      setState(() => _checkingAuth = false);
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          content: Text(
            SiteContent.dashboardAuthRequiredMsg,
            style: AppTextStyles.base(fontSize: 14),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      if (mounted) context.go(AppRouter.login);
      return;
    }
    setState(() {
      _student = s;
      _checkingAuth = false;
    });
  }

  Future<void> _logout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        content: Text(
          SiteContent.dashboardLogoutConfirmMsg,
          style: AppTextStyles.base(fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('OK'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await LocalPortalStore.logout();
      if (mounted) context.go(AppRouter.login);
    }
  }

  Future<void> _showIdCardDialog(StudentProfile s) async {
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          'Digital ID Summary',
          style: AppTextStyles.base(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        content: Text(
          'Name: ${s.name}\nCourse: ${s.course}\nReg ID: ${s.regNo}\nAdm No: ${s.admNo}\nCampus: Nediyiruppu',
          style: AppTextStyles.base(fontSize: 14, height: 1.6),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Uint8List? _decodeAvatar(String raw) {
    if (!raw.startsWith('data:image')) return null;
    final idx = raw.indexOf(',');
    if (idx == -1) return null;
    try {
      return base64Decode(raw.substring(idx + 1));
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final hPad = AppSpacing.containerHorizontalPadding(context);
    final isNarrowMeta = AppSpacing.isTabletOrBelow768(context);
    final isWideLayout = !AppSpacing.isBelow992(context);
    final s = _student;

    return Scaffold(
      backgroundColor: AppColors.bgDashboard,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            CompactPortalTopBar(
              rightAction: GestureDetector(
                onTap: _logout,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.logoutRed,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const FaIcon(
                        FontAwesomeIcons.rightFromBracket,
                        size: 12,
                        color: AppColors.white,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Logout',
                        style: AppTextStyles.base(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Dashboard Header
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 15),
              decoration: const BoxDecoration(
                color: AppColors.white,
                border: Border(
                  bottom: BorderSide(color: AppColors.slate200),
                ),
                boxShadow: AppSpacing.shadowSm,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => context.go(AppRouter.home),
                    child: Image.asset(
                      SiteUrls.logoGreenCalligraphy,
                      height: 40,
                      fit: BoxFit.contain,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.badgeSuccess,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      'Active Student',
                      style: AppTextStyles.base(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: _checkingAuth || s == null
                  ? const Center(child: CircularProgressIndicator())
                  : SingleChildScrollView(
                      padding: EdgeInsets.symmetric(
                        horizontal: hPad,
                        vertical: 24,
                      ),
                      child: isWideLayout
                          ? Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 5,
                                  child: _profileCard(s, isNarrowMeta),
                                ),
                                const SizedBox(width: 25),
                                Expanded(
                                  flex: 7,
                                  child: _rightColumn(s),
                                ),
                              ],
                            )
                          : Column(
                              children: [
                                _profileCard(s, isNarrowMeta),
                                const SizedBox(height: 25),
                                _rightColumn(s),
                              ],
                            ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _profileCard(StudentProfile s, bool isNarrowMeta) {
    final avatarBytes = _decodeAvatar(s.photoBase64);
    final metaEntries = [
      ("Father's Name", s.fatherName, AppColors.textDark),
      ("Mother's Name", s.motherName, AppColors.textDark),
      ('Qualification', s.qualification, AppColors.textDark),
      ('WhatsApp', s.whatsapp.isEmpty ? '-' : s.whatsapp, AppColors.textDark),
      ('Campus', 'Nediyiruppu', AppColors.textDark),
      ('Fee Status', 'Verified', AppColors.badgeSuccess),
    ];

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard16),
        border: Border.all(color: AppColors.slate200),
        boxShadow: AppSpacing.dashboardCardShadow,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppSpacing.radiusCard16),
        child: Column(
          children: [
            // Top Gradient Avatar Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.profileGradStart,
                    AppColors.profileGradEnd,
                  ],
                ),
              ),
              child: Column(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.white, width: 4),
                      boxShadow: AppSpacing.dashboardAvatarShadow,
                    ),
                    child: ClipOval(
                      child: avatarBytes != null
                          ? Image.memory(avatarBytes, fit: BoxFit.cover)
                          : Image.asset(SiteUrls.logoEmblem, fit: BoxFit.cover),
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    s.name.toUpperCase(),
                    textAlign: TextAlign.center,
                    style: AppTextStyles.base(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const FaIcon(
                        FontAwesomeIcons.envelope,
                        size: 12,
                        color: AppColors.primaryGreen,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          s.email,
                          style: AppTextStyles.base(
                            fontSize: 13,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const FaIcon(
                        FontAwesomeIcons.phone,
                        size: 12,
                        color: AppColors.primaryGreen,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        s.phone,
                        style: AppTextStyles.base(
                          fontSize: 13,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Welcome Banner Blue-Green
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.bannerGradStart,
                    AppColors.bannerGradEnd,
                  ],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s.course,
                    style: AppTextStyles.base(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Academic Session 2026-27',
                    style: AppTextStyles.base(
                      fontSize: 12,
                      color: AppColors.white.withOpacity(0.9),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.black20,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusBtn),
                    ),
                    child: Text(
                      'Reg ID: ${s.regNo}  |  Adm No: ${s.admNo}',
                      style: AppTextStyles.base(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Meta Info Grid
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: AppColors.white,
                border: Border(
                  top: BorderSide(color: AppColors.slate100),
                ),
              ),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: metaEntries.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isNarrowMeta ? 1 : 2,
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 15,
                  mainAxisExtent: 44,
                ),
                itemBuilder: (context, index) {
                  final entry = metaEntries[index];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        entry.$1,
                        style: AppTextStyles.base(
                          fontSize: 12.5,
                          color: AppColors.textMuted,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        entry.$2,
                        style: AppTextStyles.base(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: entry.$3,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _rightColumn(StudentProfile s) {
    return Column(
      children: [
        // Announcement Box
        Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 25),
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            color: AppColors.announcementBg,
            borderRadius: BorderRadius.circular(AppSpacing.radiusCard16),
            border: Border.all(color: AppColors.announcementBorder),
            boxShadow: AppSpacing.dashboardSectionShadow,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const FaIcon(
                    FontAwesomeIcons.bullhorn,
                    size: 14,
                    color: AppColors.bootstrapPrimary,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Important Announcement',
                    style: AppTextStyles.base(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.bootstrapPrimary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                SiteContent.dashboardAnnouncement,
                style: AppTextStyles.base(fontSize: 13),
              ),
              const SizedBox(height: 12),
              GestureDetector(
                onTap: () => _showIdCardDialog(s),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.bootstrapPrimary,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const FaIcon(
                        FontAwesomeIcons.download,
                        size: 12,
                        color: AppColors.white,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Print / Save ID Details',
                        style: AppTextStyles.base(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        // 2x2 Services Grid
        GridView(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
            mainAxisExtent: 100,
          ),
          children: [
            _ServiceActionTile(
              icon: FontAwesomeIcons.bookOpen,
              label: 'Syllabus',
              onTap: () => context.go(AppRouter.projects),
            ),
            _ServiceActionTile(
              icon: FontAwesomeIcons.award,
              label: 'Fest Results',
              onTap: () => context.go('${AppRouter.fest}?section=results'),
            ),
            _ServiceActionTile(
              icon: FontAwesomeIcons.headset,
              label: 'Help / Support',
              onTap: () => context.go(AppRouter.contact),
            ),
            _ServiceActionTile(
              icon: FontAwesomeIcons.fileSignature,
              label: 'Assignments',
              onTap: () {
                showDialog<void>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    content: Text(
                      SiteContent.dashboardAssignmentsMsg,
                      style: AppTextStyles.base(fontSize: 14),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        child: const Text('OK'),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ],
    );
  }
}

class _ServiceActionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ServiceActionTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: Border.all(color: AppColors.slate200),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FaIcon(icon, size: 24, color: AppColors.primaryGreen),
            const SizedBox(height: 10),
            Text(
              label,
              style: AppTextStyles.base(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
