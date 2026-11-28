import 'package:flutter/material.dart';
import 'router.dart';
import 'theme/app_theme.dart';

/// Root MaterialApp.router configured with exact site theme and no debug banner.
// TODO(UNVERIFIED): Visual pixel comparison against live browser screenshots (docs/reference/) pending device/browser capture
class ManhajulHidayaApp extends StatelessWidget {
  const ManhajulHidayaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Manhajul Hidaya',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      routerConfig: AppRouter.router,
    );
  }
}
