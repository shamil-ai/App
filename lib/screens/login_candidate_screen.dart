import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import '../data/local_portal_store.dart';
import '../data/site_content.dart';
import '../router.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';
import '../widgets/footer.dart';
import '../widgets/forms.dart';
import '../widgets/hero_video.dart';
import '../widgets/nav_bar.dart';

/// Exact clone of login-candidate.html + js/login-candidate.js.
class LoginCandidateScreen extends StatefulWidget {
  const LoginCandidateScreen({super.key});

  @override
  State<LoginCandidateScreen> createState() => _LoginCandidateScreenState();
}

class _LoginCandidateScreenState extends State<LoginCandidateScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final ok = await LocalPortalStore.loginCandidate(
      email: _emailCtrl.text,
      password: _passCtrl.text,
    );
    if (!mounted) return;
    if (ok) {
      context.go(AppRouter.dashboard);
    } else {
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          content: Text(
            SiteContent.loginInvalidMsg,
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
    }
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = AppSpacing.screenWidth(context) <= 767;
    final hPad = AppSpacing.containerHorizontalPadding(context);

    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            CompactPortalTopBar(
              rightAction: GestureDetector(
                onTap: () => context.go(AppRouter.home),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const FaIcon(
                      FontAwesomeIcons.house,
                      size: 13,
                      color: AppColors.white,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      'Home',
                      style: AppTextStyles.base(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 40),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 855),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusLg),
                          border: Border.all(color: AppColors.slate200),
                          boxShadow: AppSpacing.loginCardShadow,
                        ),
                        child: ClipRRect(
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusLg),
                          child: isMobile
                              ? _formArea(isMobile: true)
                              : IntrinsicHeight(
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      Expanded(
                                        child: HeroVideo(
                                          minHeight: 400,
                                          bottomRadius: 0,
                                          showMuteButton: false,
                                          overlayColor: Colors.transparent,
                                          child: Container(
                                            decoration: const BoxDecoration(
                                              gradient: AppColors
                                                  .loginVideoOverlayGradient,
                                            ),
                                            padding: const EdgeInsets.all(30),
                                            alignment: Alignment.bottomLeft,
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'STUDENT PORTAL',
                                                  style: AppTextStyles.base(
                                                    fontSize: 22,
                                                    fontWeight: FontWeight.w700,
                                                    color: AppColors.white,
                                                  ),
                                                ),
                                                const SizedBox(height: 6),
                                                Text(
                                                  "Manhajul Hidaya Da'wa Campus Admission & Learning Portal",
                                                  style: AppTextStyles.base(
                                                    fontSize: 14,
                                                    color: AppColors.white,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: _formArea(isMobile: false),
                                      ),
                                    ],
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SiteFooter(variant: FooterVariant.login),
          ],
        ),
      ),
    );
  }

  Widget _formArea({required bool isMobile}) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 35,
        vertical: isMobile ? 30 : 40,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.paleGreen,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const FaIcon(
                    FontAwesomeIcons.userGraduate,
                    size: 11,
                    color: AppColors.primaryGreen,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    'Applicant',
                    style: AppTextStyles.base(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryGreen,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Candidate Login',
              style: AppTextStyles.base(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryGreen,
              ),
            ),
            const SizedBox(height: 25),
            LoginIconField(
              label: 'Email Address *',
              hint: 'Enter registered email',
              icon: FontAwesomeIcons.envelope,
              controller: _emailCtrl,
              keyboardType: TextInputType.emailAddress,
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? 'Email is required'
                  : null,
            ),
            LoginIconField(
              label: 'Password *',
              hint: 'Enter password',
              icon: FontAwesomeIcons.lock,
              controller: _passCtrl,
              obscureText: true,
              validator: (v) =>
                  (v == null || v.isEmpty) ? 'Password is required' : null,
            ),
            const SizedBox(height: 10),
            GestureDetector(
              onTap: _submit,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.primaryGreen,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
                ),
                alignment: Alignment.center,
                child: Text(
                  'LOGIN SECURELY',
                  style: AppTextStyles.base(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Center(
              child: Wrap(
                alignment: WrapAlignment.center,
                children: [
                  Text(
                    'New Candidate? ',
                    style: AppTextStyles.base(
                      fontSize: 13,
                      color: AppColors.textMuted,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => context.go(AppRouter.admission),
                    child: Text(
                      'Register Here',
                      style: AppTextStyles.base(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryGreen,
                      ),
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
