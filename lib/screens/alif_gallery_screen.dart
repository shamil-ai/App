import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import '../data/site_urls.dart';
import '../router.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';
import '../widgets/footer.dart';

/// Exact clone of alif-gallery.html + js/alif-gallery.js.
class AlifGalleryScreen extends StatefulWidget {
  const AlifGalleryScreen({super.key});

  @override
  State<AlifGalleryScreen> createState() => _AlifGalleryScreenState();
}

class _AlifGalleryScreenState extends State<AlifGalleryScreen> {
  final ScrollController _scrollController = ScrollController();

  Map<String, List<String>> _galleryData = {};
  List<String> _folders = [];
  String? _selectedFolder;
  List<String> _photos = [];
  bool _loading = true;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _fetchGallery();
  }

  Future<void> _fetchGallery() async {
    try {
      final url =
          '${SiteUrls.galleryJsonBase}?t=${DateTime.now().millisecondsSinceEpoch}';
      final res = await http.get(Uri.parse(url));
      if (res.statusCode != 200) throw Exception('Gallery data not found');
      final decoded = jsonDecode(res.body) as Map<String, dynamic>;
      final parsed = <String, List<String>>{};
      decoded.forEach((key, val) {
        if (val is List) {
          parsed[key] = val.map((e) => e.toString()).toList();
        }
      });

      final folders = parsed.keys.toList()..sort((a, b) => b.compareTo(a));
      setState(() {
        _galleryData = parsed;
        _folders = folders;
        _loading = false;
      });

      final alif5 = folders.where((f) => f.contains('5.0')).toList();
      if (alif5.isNotEmpty) {
        _renderFolder(alif5.first);
      }
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _errorText = 'Failed to load photos. Please try again later.';
      });
    }
  }

  String _formatFolderLabel(String folder) {
    final lower = folder.toLowerCase();
    if (lower.startsWith('alif-')) {
      return folder
          .replaceFirst(RegExp(r'alif-', caseSensitive: false), 'Alif ')
          .replaceFirst('-', '.');
    }
    if (lower.contains('alifmanhaj')) return 'Alif Manhaj';
    return folder.isEmpty
        ? folder
        : folder[0].toUpperCase() + folder.substring(1);
  }

  Future<void> _onFolderTap(String folder) async {
    final displayName = _formatFolderLabel(folder);
    if (folder.contains('5.0') || displayName.contains('5.0')) {
      _renderFolder(folder);
      return;
    }

    final passCtrl = TextEditingController();
    final submitted = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          'Enter Password',
          style: AppTextStyles.base(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Please enter the password to view $displayName:',
              style: AppTextStyles.base(fontSize: 14),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: passCtrl,
              obscureText: true,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(null),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(passCtrl.text),
            child: const Text('OK'),
          ),
        ],
      ),
    );
    passCtrl.dispose();

    if (submitted == null) return;
    if (submitted == 'msa') {
      _renderFolder(folder);
    } else if (mounted) {
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          content: Text(
            'Incorrect Password! Access Denied.',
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

  void _renderFolder(String folder) {
    final raw = _galleryData[folder] ?? [];
    final imageRegex = RegExp(r'\.(jpg|jpeg|png|webp)$', caseSensitive: false);
    final urls = <String>[];
    for (final p in raw) {
      if (imageRegex.hasMatch(p)) {
        final finalPath = p.startsWith('$folder/') ? p : '$folder/$p';
        urls.add('${SiteUrls.galleryPhotoBase}${Uri.encodeFull(finalPath)}');
      }
    }
    setState(() {
      _selectedFolder = folder;
      _photos = urls;
    });
  }

  Future<void> _downloadPhoto(String url) async {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  void _openLightbox(int initialIndex) {
    showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Lightbox',
      barrierColor: AppColors.lightboxBackdrop,
      pageBuilder: (ctx, _, __) => _GalleryLightbox(
        photos: _photos,
        initialIndex: initialIndex,
        onDownload: _downloadPhoto,
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = AppSpacing.screenWidth(context);
    final cols = w >= 1024 ? 10 : (w >= 768 ? 8 : (w >= 640 ? 6 : 4));

    return Scaffold(
      backgroundColor: AppColors.bgGallery,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Fixed Gallery Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              decoration: const BoxDecoration(
                color: AppColors.brandGreenGallery,
                boxShadow: AppSpacing.shadowMd,
              ),
              child: Column(
                children: [
                  Text(
                    'Alif Gallery',
                    style: AppTextStyles.base(
                      fontSize: w >= 640 ? 30 : 24,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Explore event photos and memorable moments',
                    style: AppTextStyles.base(
                      fontSize: w >= 640 ? 14 : 12,
                      color: AppColors.paleGreen,
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (_folders.isNotEmpty)
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 8,
                      runSpacing: 8,
                      children: _folders.map((f) {
                        final active = f == _selectedFolder;
                        return GestureDetector(
                          onTap: () => _onFolderTap(f),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color:
                                  active ? AppColors.white : AppColors.white20,
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusPill,
                              ),
                              border: Border.all(
                                color: active
                                    ? AppColors.white
                                    : AppColors.white30,
                              ),
                              boxShadow: AppSpacing.shadowSm,
                            ),
                            child: Text(
                              _formatFolderLabel(f),
                              style: AppTextStyles.base(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: active
                                    ? AppColors.brandGreenGallery
                                    : AppColors.white,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  const SizedBox(height: 12),
                  GestureDetector(
                    onTap: () => context.go(AppRouter.fest),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusPill),
                        boxShadow: AppSpacing.shadowSm,
                      ),
                      child: Text(
                        '← Back to Manhaj Festival',
                        style: AppTextStyles.base(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: AppColors.brandGreenGallery,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Scrollable Content + Footer
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(w >= 640 ? 16 : 8),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(minHeight: 360),
                        child: _buildBody(cols, w >= 640 ? 8 : 6),
                      ),
                    ),
                    const SizedBox(height: 40),
                    SiteFooter(
                      variant: FooterVariant.gallery,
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

  Widget _buildBody(int cols, double spacing) {
    if (_loading) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 48),
        child: Center(
          child: Text(
            'Loading photos...',
            style: AppTextStyles.base(fontSize: 14, color: AppColors.textMuted),
          ),
        ),
      );
    }
    if (_errorText != null) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 48),
        child: Center(
          child: Text(
            _errorText!,
            style: AppTextStyles.base(fontSize: 14, color: AppColors.logoutRed),
          ),
        ),
      );
    }
    if (_selectedFolder == null) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 48),
        child: Center(
          child: Text(
            'Please select a folder to view photos.',
            style: AppTextStyles.base(fontSize: 14, color: AppColors.textMuted),
          ),
        ),
      );
    }
    if (_photos.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 48),
        child: Center(
          child: Text(
            'No photos found in this folder.',
            style: AppTextStyles.base(fontSize: 14, color: AppColors.textMuted),
          ),
        ),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _photos.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: cols,
        crossAxisSpacing: spacing,
        mainAxisSpacing: spacing,
        childAspectRatio: 1.0,
      ),
      itemBuilder: (context, index) {
        final photoUrl = _photos[index];
        return GestureDetector(
          onTap: () => _openLightbox(index),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: AppColors.slate200),
              boxShadow: AppSpacing.shadowSm,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    photoUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: AppColors.slate100,
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.broken_image_outlined,
                        color: AppColors.textMuted,
                        size: 20,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 4,
                    right: 4,
                    child: GestureDetector(
                      onTap: () => _downloadPhoto(photoUrl),
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: AppColors.black60,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.download,
                          size: 12,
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
      },
    );
  }
}

class _GalleryLightbox extends StatefulWidget {
  final List<String> photos;
  final int initialIndex;
  final Future<void> Function(String url) onDownload;

  const _GalleryLightbox({
    required this.photos,
    required this.initialIndex,
    required this.onDownload,
  });

  @override
  State<_GalleryLightbox> createState() => _GalleryLightboxState();
}

class _GalleryLightboxState extends State<_GalleryLightbox> {
  late final PageController _pageController;
  late int _index;

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex;
    _pageController = PageController(initialPage: _index);
  }

  void _prev() {
    final next = (_index - 1 + widget.photos.length) % widget.photos.length;
    _pageController.jumpToPage(next);
  }

  void _next() {
    final next = (_index + 1) % widget.photos.length;
    _pageController.jumpToPage(next);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: AppColors.white20,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      '×',
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: widget.photos.length,
                  onPageChanged: (i) => setState(() => _index = i),
                  itemBuilder: (context, i) => Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusBtn),
                      child: Image.network(
                        widget.photos[i],
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${_index + 1} / ${widget.photos.length}',
                      style: AppTextStyles.base(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.white,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => widget.onDownload(widget.photos[_index]),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.brandGreenGallery,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusPill),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.download,
                              size: 16,
                              color: AppColors.white,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Download Photo',
                              style: AppTextStyles.base(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppColors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        _NavArrowBtn(
                          icon: FontAwesomeIcons.chevronLeft,
                          onTap: _prev,
                        ),
                        const SizedBox(width: 8),
                        _NavArrowBtn(
                          icon: FontAwesomeIcons.chevronRight,
                          onTap: _next,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavArrowBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _NavArrowBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: AppColors.darkSlate,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.slate400),
        ),
        alignment: Alignment.center,
        child: FaIcon(icon, size: 13, color: AppColors.white),
      ),
    );
  }
}
