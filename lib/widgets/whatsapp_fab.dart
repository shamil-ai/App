import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/site_urls.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

/// Floating WhatsApp button (.whatsapp-float) fixed bottom-right 25px, 55x55px.
class WhatsappFab extends StatelessWidget {
  const WhatsappFab({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => launchUrl(
        Uri.parse(SiteUrls.whatsappUrl),
        mode: LaunchMode.externalApplication,
      ),
      child: Container(
        width: 55,
        height: 55,
        decoration: const BoxDecoration(
          color: AppColors.whatsappGreen,
          shape: BoxShape.circle,
          boxShadow: AppSpacing.fabShadow,
        ),
        alignment: Alignment.center,
        child: const FaIcon(
          FontAwesomeIcons.whatsapp,
          color: AppColors.white,
          size: 28,
        ),
      ),
    );
  }
}
