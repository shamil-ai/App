import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../data/local_portal_store.dart';
import '../data/site_content.dart';
import '../data/site_urls.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';
import '../widgets/footer.dart';
import '../widgets/forms.dart';
import '../widgets/hero_video.dart';
import '../widgets/nav_bar.dart';
import '../widgets/nav_drawer.dart';
import '../widgets/scroll_effects.dart';

/// Exact clone of contact.html + js/contact.js.
class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final ScrollController _scrollController = ScrollController();
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _msgCtrl = TextEditingController();

  WebViewController? _mapController;
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    if (!kIsWeb) {
      // TODO(UNVERIFIED): Live Google Maps iframe tile rendering offline is unverified until device test
      _mapController = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..loadRequest(Uri.parse(SiteUrls.googleMapsEmbed));
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate() || _sending) return;
    setState(() => _sending = true);

    await Future<void>.delayed(AppSpacing.contactSubmitDelay);
    await LocalPortalStore.saveContactMessage(
      name: _nameCtrl.text,
      email: _emailCtrl.text,
      phone: _phoneCtrl.text,
      message: _msgCtrl.text,
    );

    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        content: Text(
          SiteContent.contactSuccessMsg,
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

    if (!mounted) return;
    _nameCtrl.clear();
    _emailCtrl.clear();
    _phoneCtrl.clear();
    _msgCtrl.clear();
    FocusScope.of(context).unfocus();
    setState(() => _sending = false);
  }

  String? _required(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Required' : null;

  @override
  void dispose() {
    _scrollController.dispose();
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _msgCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenH = AppSpacing.screenHeight(context);
    final isMobile600 = AppSpacing.isMobile600(context);
    final isBelow992 = AppSpacing.isBelow992(context);
    final hPad = AppSpacing.containerHorizontalPadding(context);

    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const SiteNavHeader(activePage: NavPageType.contact),
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  children: [
                    // Hero Section (32vh <=600px, 38vh >600px)
                    HeroVideo(
                      minHeight: screenH * (isMobile600 ? 0.32 : 0.38),
                      bottomRadius: AppSpacing.radiusLg,
                      overlayColor: AppColors.contactHeroOverlay,
                      showMuteButton: false,
                      child: Text(
                        'CONTACT US',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.contactHeroTitle(context),
                      ),
                    ),

                    // Floating Form & Map Card
                    Transform.translate(
                      offset: Offset(0, isMobile600 ? -30 : -40),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: hPad),
                        child: ScrollReveal(
                          scrollController: _scrollController,
                          type: ScrollAnimateType.slideUp,
                          child: Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(
                              isMobile600 ? 20 : (isBelow992 ? 30 : 40),
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.cardBg,
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusLg,
                              ),
                              border: Border.all(color: AppColors.slate100),
                              boxShadow: AppSpacing.shadowLg,
                            ),
                            child: isBelow992
                                ? Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      _contactForm(),
                                      const SizedBox(height: 40),
                                      _mapWidget(),
                                    ],
                                  )
                                : Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        flex: 12,
                                        child: _contactForm(),
                                      ),
                                      const SizedBox(width: 40),
                                      Expanded(
                                        flex: 10,
                                        child: _mapWidget(),
                                      ),
                                    ],
                                  ),
                          ),
                        ),
                      ),
                    ),

                    // Info Cards Section
                    Padding(
                      padding: EdgeInsets.fromLTRB(hPad, 20, hPad, 60),
                      child: isMobile600
                          ? const Column(
                              children: [
                                _ContactInfoCard(
                                  icon: FontAwesomeIcons.locationDot,
                                  title: 'Our Location',
                                  body: 'NEDIYIRUPPU, MALAPPURAM,\nKERALA 673638',
                                ),
                                SizedBox(height: 25),
                                _ContactInfoCard(
                                  icon: FontAwesomeIcons.envelope,
                                  title: 'Email Us',
                                  body: 'manhajulhidayacm@gmail.com',
                                ),
                                SizedBox(height: 25),
                                _ContactInfoCard(
                                  icon: FontAwesomeIcons.phone,
                                  title: 'Call Us',
                                  body: '+91 98955 80156',
                                ),
                              ],
                            )
                          : const Row(
                              children: [
                                Expanded(
                                  child: _ContactInfoCard(
                                    icon: FontAwesomeIcons.locationDot,
                                    title: 'Our Location',
                                    body:
                                        'NEDIYIRUPPU, MALAPPURAM,\nKERALA 673638',
                                  ),
                                ),
                                SizedBox(width: 25),
                                Expanded(
                                  child: _ContactInfoCard(
                                    icon: FontAwesomeIcons.envelope,
                                    title: 'Email Us',
                                    body: 'manhajulhidayacm@gmail.com',
                                  ),
                                ),
                                SizedBox(width: 25),
                                Expanded(
                                  child: _ContactInfoCard(
                                    icon: FontAwesomeIcons.phone,
                                    title: 'Call Us',
                                    body: '+91 98955 80156',
                                  ),
                                ),
                              ],
                            ),
                    ),

                    SiteFooter(
                      variant: FooterVariant.contact,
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

  Widget _contactForm() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Get In Touch',
            style: AppTextStyles.base(
              fontSize: 28.8,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            width: 40,
            height: 3.5,
            decoration: BoxDecoration(
              color: AppColors.lightGreen,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 30),
          ContactFloatingField(
            label: 'Name *',
            controller: _nameCtrl,
            validator: _required,
          ),
          ContactFloatingField(
            label: 'Email Address *',
            controller: _emailCtrl,
            keyboardType: TextInputType.emailAddress,
            validator: _required,
          ),
          ContactFloatingField(
            label: 'Phone Number *',
            controller: _phoneCtrl,
            keyboardType: TextInputType.phone,
            validator: _required,
          ),
          ContactFloatingField(
            label: 'Message / Enquiry *',
            controller: _msgCtrl,
            maxLines: 5,
            validator: _required,
          ),
          GestureDetector(
            onTap: _submit,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
              decoration: BoxDecoration(
                color: AppColors.primaryGreen,
                borderRadius: BorderRadius.circular(AppSpacing.radiusBtn),
                boxShadow: AppSpacing.contactSubmitShadow,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _sending ? 'Sending...' : 'Send Message',
                    style: AppTextStyles.base(
                      fontSize: 15.2,
                      fontWeight: FontWeight.w600,
                      color: AppColors.white,
                    ),
                  ),
                  const SizedBox(width: 10),
                  FaIcon(
                    _sending
                        ? FontAwesomeIcons.spinner
                        : FontAwesomeIcons.paperPlane,
                    size: 14,
                    color: AppColors.white,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _mapWidget() {
    return Container(
      width: double.infinity,
      height: 350,
      decoration: BoxDecoration(
        color: AppColors.slate100,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: AppColors.slate200),
        boxShadow: AppSpacing.shadowSm,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        child: _mapController != null
            ? WebViewWidget(controller: _mapController!)
            : Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const FaIcon(
                      FontAwesomeIcons.mapLocationDot,
                      size: 40,
                      color: AppColors.primaryGreen,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Nediyiruppu, Malappuram, Kerala',
                      style: AppTextStyles.base(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    GestureDetector(
                      onTap: () => launchUrl(
                        Uri.parse(SiteUrls.googleMapsOpen),
                        mode: LaunchMode.externalApplication,
                      ),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primaryGreen,
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusBtn,
                          ),
                        ),
                        child: Text(
                          'Open in Google Maps',
                          style: AppTextStyles.base(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}

class _ContactInfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;

  const _ContactInfoCard({
    required this.icon,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 35),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.slate100),
        boxShadow: AppSpacing.shadowMd,
      ),
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            margin: const EdgeInsets.only(bottom: 20),
            decoration: const BoxDecoration(
              color: AppColors.paleGreen,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: FaIcon(icon, size: 20.8, color: AppColors.primaryGreen),
          ),
          Text(
            title,
            style: AppTextStyles.base(
              fontSize: 19.2,
              fontWeight: FontWeight.w600,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            body,
            textAlign: TextAlign.center,
            style: AppTextStyles.base(
              fontSize: 15.2,
              color: AppColors.textMuted,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
