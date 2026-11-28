import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import '../data/site_content.dart';
import '../router.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';

/// Fest #results section matching js/Manhajul-fest.js + css/Manhajul-fest.css.
class ResultChecker extends StatefulWidget {
  const ResultChecker({super.key});

  @override
  State<ResultChecker> createState() => _ResultCheckerState();
}

class _ResultCheckerState extends State<ResultChecker> {
  final TextEditingController _searchCtrl = TextEditingController();
  late final Map<String, List<FestResultItem>> _availableData;

  String _selectedCategory = '';
  String _selectedItem = '';
  FestResultItem? _displayedResult;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    // Match live site: 0/70 PNGs exist on server unless kUseResultPlaceholders == true
    _availableData =
        SiteContent.kUseResultPlaceholders ? SiteContent.festMasterData : {};
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  void _openSelectionSheet({
    required String title,
    required List<String> options,
    required String currentValue,
    required ValueChanged<String> onSelected,
  }) {
    showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: title,
      barrierColor: AppColors.sheetOverlay,
      transitionDuration: AppSpacing.sheetSlideDuration,
      pageBuilder: (ctx, anim, _) => const SizedBox.shrink(),
      transitionBuilder: (ctx, anim, _, __) {
        final curved = CurvedAnimation(
          parent: anim,
          curve: AppSpacing.sheetSpringCurve,
        );
        return Align(
          alignment: Alignment.bottomCenter,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 1),
              end: Offset.zero,
            ).animate(curved),
            child: Material(
              color: Colors.transparent,
              child: Container(
                width: double.infinity,
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(ctx).size.height * 0.80,
                ),
                decoration: const BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(AppSpacing.radiusSheet),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x1A000000),
                      blurRadius: 40,
                      offset: Offset(0, -10),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.fromLTRB(20, 25, 20, 15),
                          decoration: const BoxDecoration(
                            border: Border(
                              bottom: BorderSide(color: AppColors.slate100),
                            ),
                          ),
                          child: Text(
                            title,
                            style: AppTextStyles.base(
                              fontSize: 19.2,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textDark,
                            ),
                          ),
                        ),
                        Positioned(
                          top: 10,
                          child: Container(
                            width: 40,
                            height: 5,
                            decoration: BoxDecoration(
                              color: AppColors.slate300,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Flexible(
                      child: ListView.builder(
                        shrinkWrap: true,
                        padding: const EdgeInsets.only(bottom: 20),
                        itemCount: options.length,
                        itemBuilder: (context, index) {
                          final opt = options[index];
                          final selected = opt == currentValue ||
                              (currentValue.isEmpty && index == 0);
                          return InkWell(
                            onTap: () {
                              Navigator.of(ctx).pop();
                              onSelected(opt);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 25,
                                vertical: 16,
                              ),
                              decoration: BoxDecoration(
                                color: selected
                                    ? AppColors.paleGreen
                                    : AppColors.white,
                                border: const Border(
                                  bottom: BorderSide(color: AppColors.slate100),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    opt,
                                    style: AppTextStyles.base(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                      color: selected
                                          ? AppColors.primaryGreen
                                          : AppColors.textDark,
                                    ),
                                  ),
                                  FaIcon(
                                    selected
                                        ? FontAwesomeIcons.solidCircleCheck
                                        : FontAwesomeIcons.circle,
                                    size: 19,
                                    color: selected
                                        ? AppColors.primaryGreen
                                        : AppColors.slate300,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  List<_SearchMatch> _getMatches(String query) {
    final q = query.toLowerCase().trim();
    if (q.isEmpty) return const [];
    final out = <_SearchMatch>[];
    _availableData.forEach((cat, items) {
      for (final item in items) {
        if (item.name.toLowerCase().contains(q) ||
            cat.toLowerCase().contains(q)) {
          out.add(_SearchMatch(cat: cat, item: item));
        }
      }
    });
    return out;
  }

  @override
  Widget build(BuildContext context) {
    final hPad = AppSpacing.containerHorizontalPadding(context);
    final hasCategories = _availableData.isNotEmpty;
    final categoryDisplay = !hasCategories
        ? SiteContent.noResultsUploadedText
        : (_selectedCategory.isEmpty ? 'Select Category' : _selectedCategory);
    final itemDisplay = _selectedItem.isEmpty ? 'Select Item' : _selectedItem;
    final matches = _getMatches(_searchQuery);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 80),
      child: Column(
        children: [
          Text(
            SiteContent.festCheckResults,
            style: AppTextStyles.sectionHeading(fontSize: 32),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 15),
          Text(
            SiteContent.resultsSubDesc,
            style: AppTextStyles.body(context),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),

          // Search Bar (max-width: 500px)
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                    boxShadow: AppSpacing.shadowSm,
                    border: Border.all(color: AppColors.slate200),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _searchCtrl,
                          onChanged: (v) => setState(() => _searchQuery = v),
                          style: AppTextStyles.base(fontSize: 16),
                          decoration: InputDecoration(
                            hintText: SiteContent.resultsSearchHint,
                            hintStyle: AppTextStyles.base(
                              fontSize: 14.5,
                              color: AppColors.textMuted,
                            ),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 15,
                            ),
                          ),
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.only(right: 20),
                        child: FaIcon(
                          FontAwesomeIcons.magnifyingGlass,
                          color: AppColors.primaryGreen,
                          size: 16,
                        ),
                      ),
                    ],
                  ),
                ),

                // Search Dropdown
                if (_searchQuery.trim().isNotEmpty)
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(top: 10),
                    constraints: const BoxConstraints(maxHeight: 250),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                      boxShadow: AppSpacing.shadowLg,
                      border: Border.all(color: AppColors.slate100),
                    ),
                    child: matches.isEmpty
                        ? Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                            child: Text(
                              'No programs found...',
                              style: AppTextStyles.base(
                                fontSize: 16,
                                color: AppColors.textMuted,
                              ),
                            ),
                          )
                        : ListView.separated(
                            shrinkWrap: true,
                            itemCount: matches.length,
                            separatorBuilder: (_, __) => const Divider(
                              height: 1,
                              color: AppColors.slate100,
                            ),
                            itemBuilder: (context, idx) {
                              final m = matches[idx];
                              return InkWell(
                                onTap: () {
                                  setState(() {
                                    _selectedCategory = m.cat;
                                    _selectedItem = m.item.name;
                                    _displayedResult = m.item;
                                    _searchQuery = '';
                                    _searchCtrl.clear();
                                  });
                                },
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 12,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        m.cat.toUpperCase(),
                                        style: AppTextStyles.base(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.primaryGreen,
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        m.item.name,
                                        style: AppTextStyles.base(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 30),

          // Category Selector
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Category',
                  style: AppTextStyles.base(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: !hasCategories
                      ? null
                      : () {
                          final opts = [
                            'Select Category',
                            ..._availableData.keys,
                          ];
                          _openSelectionSheet(
                            title: 'Select Category',
                            options: opts,
                            currentValue: _selectedCategory,
                            onSelected: (val) {
                              setState(() {
                                _selectedCategory =
                                    val == 'Select Category' ? '' : val;
                                _selectedItem = '';
                                _displayedResult = null;
                              });
                            },
                          );
                        },
                  child: _SelectBox(label: categoryDisplay),
                ),
                const SizedBox(height: 20),
                Text(
                  'Item',
                  style: AppTextStyles.base(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: () {
                    final items = <String>[
                      'Select Item',
                      if (_selectedCategory.isNotEmpty &&
                          _availableData[_selectedCategory] != null)
                        ..._availableData[_selectedCategory]!.map((e) => e.name),
                    ];
                    _openSelectionSheet(
                      title: 'Select Item',
                      options: items,
                      currentValue: _selectedItem,
                      onSelected: (val) {
                        setState(() {
                          _selectedItem = val == 'Select Item' ? '' : val;
                          if (_selectedCategory.isNotEmpty &&
                              _selectedItem.isNotEmpty) {
                            _displayedResult = _availableData[_selectedCategory]
                                ?.firstWhere((e) => e.name == _selectedItem);
                          } else {
                            _displayedResult = null;
                          }
                        });
                      },
                    );
                  },
                  child: _SelectBox(label: itemDisplay),
                ),
              ],
            ),
          ),

          // Placeholder preview when kUseResultPlaceholders == true
          if (_displayedResult != null && SiteContent.kUseResultPlaceholders) ...[
            const SizedBox(height: 40),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Column(
                children: [
                  Text(
                    '$_selectedCategory - ${_displayedResult!.name}',
                    style: AppTextStyles.base(
                      fontSize: 20.8,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    height: 220,
                    decoration: BoxDecoration(
                      color: AppColors.slate200,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                      boxShadow: AppSpacing.shadowLg,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      'Result Preview Placeholder\n(${_displayedResult!.file})',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.base(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryGreen,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],

          const SizedBox(height: 48),
          GestureDetector(
            onTap: () => context.go(AppRouter.gallery),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 14),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                border: Border.all(color: AppColors.lightGreen),
                boxShadow: AppSpacing.shadowMd,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const FaIcon(
                    FontAwesomeIcons.images,
                    size: 16,
                    color: AppColors.primaryGreen,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    SiteContent.openAlifGallery,
                    style: AppTextStyles.base(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryGreen,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SelectBox extends StatelessWidget {
  final String label;

  const _SelectBox({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: AppColors.slate200),
        boxShadow: AppSpacing.shadowSm,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTextStyles.base(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          const FaIcon(
            FontAwesomeIcons.chevronDown,
            size: 14,
            color: AppColors.primaryGreen,
          ),
        ],
      ),
    );
  }
}

class _SearchMatch {
  final String cat;
  final FestResultItem item;

  const _SearchMatch({required this.cat, required this.item});
}
