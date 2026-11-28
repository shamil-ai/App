import 'dart:async';
import 'package:flutter/material.dart';
import '../data/site_content.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';
import 'scroll_effects.dart';

/// Animated counters mirroring .counter-section on Home and Fest pages.
class StatsRow extends StatefulWidget {
  final List<StatCounterData> items;
  final ScrollController scrollController;
  final bool isFestCard;

  const StatsRow({
    super.key,
    required this.items,
    required this.scrollController,
    this.isFestCard = false,
  });

  @override
  State<StatsRow> createState() => _StatsRowState();
}

class _StatsRowState extends State<StatsRow> {
  late List<String> _displayValues;
  bool _counted = false;
  final List<Timer> _timers = [];

  @override
  void initState() {
    super.initState();
    _displayValues = widget.items.map((e) => e.value).toList();
    widget.scrollController.addListener(_checkTrigger);
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkTrigger());
  }

  void _checkTrigger() {
    if (_counted || !mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final viewportH = MediaQuery.of(context).size.height;
    final top = box.localToGlobal(Offset.zero).dy;
    final bottom = top + box.size.height;
    final visible = (bottom.clamp(0.0, viewportH) - top.clamp(0.0, viewportH));
    if (box.size.height > 0 && visible / box.size.height >= 0.3) {
      _counted = true;
      _runCounters();
    }
  }

  void _runCounters() {
    final steps = widget.isFestCard ? 30 : 40;
    final tickMs = widget.isFestCard ? 40 : 30;

    for (var i = 0; i < widget.items.length; i++) {
      final item = widget.items[i];
      var count = 0.0;
      final step = item.target / steps;
      final timer = Timer.periodic(Duration(milliseconds: tickMs), (t) {
        if (!mounted) {
          t.cancel();
          return;
        }
        count += step;
        if (count < item.target) {
          setState(() => _displayValues[i] = '${count.ceil()}');
        } else {
          setState(() => _displayValues[i] = item.value);
          t.cancel();
        }
      });
      _timers.add(timer);
    }
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_checkTrigger);
    for (final t in _timers) {
      t.cancel();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hPad = AppSpacing.containerHorizontalPadding(context);

    if (widget.isFestCard) {
      final isMobile = AppSpacing.isTabletOrBelow768(context);
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 40),
        child: Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 40),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          decoration: BoxDecoration(
            color: AppColors.cardBg,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            boxShadow: AppSpacing.shadowMd,
          ),
          child: isMobile
              ? Column(
                  children: [
                    for (var i = 0; i < widget.items.length; i++) ...[
                      _CounterItemTile(
                        displayValue: _displayValues[i],
                        label: widget.items[i].label,
                        isFest: true,
                      ),
                      if (i < widget.items.length - 1)
                        const SizedBox(height: 20),
                    ],
                  ],
                )
              : Row(
                  children: [
                    for (var i = 0; i < widget.items.length; i++)
                      Expanded(
                        child: _CounterItemTile(
                          displayValue: _displayValues[i],
                          label: widget.items[i].label,
                          isFest: true,
                        ),
                      ),
                  ],
                ),
        ),
      );
    }

    // Home dark counter grid: repeat(auto-fit, minmax(130px, 1fr)), gap 30px
    final contentWidth = AppSpacing.screenWidth(context) - (hPad * 2);
    final cols = ((contentWidth + 30) / (130 + 30)).floor().clamp(1, 4);

    return Container(
      width: double.infinity,
      color: AppColors.textDark,
      padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 60),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: widget.items.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: cols,
          mainAxisSpacing: 30,
          crossAxisSpacing: 30,
          mainAxisExtent: 86,
        ),
        itemBuilder: (context, index) {
          return ScrollReveal(
            scrollController: widget.scrollController,
            type: ScrollAnimateType.scaleUp,
            child: _CounterItemTile(
              displayValue: _displayValues[index],
              label: widget.items[index].label,
              isFest: false,
            ),
          );
        },
      ),
    );
  }
}

class _CounterItemTile extends StatelessWidget {
  final String displayValue;
  final String label;
  final bool isFest;

  const _CounterItemTile({
    required this.displayValue,
    required this.label,
    required this.isFest,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          displayValue,
          style: isFest
              ? AppTextStyles.counterNumberFest()
              : AppTextStyles.counterNumberHome(context),
        ),
        const SizedBox(height: 5),
        Text(
          label.toUpperCase(),
          style: AppTextStyles.base(
            fontSize: isFest ? 16 : 14,
            fontWeight: isFest ? FontWeight.w500 : FontWeight.w400,
            color: isFest ? AppColors.textMuted : AppColors.slate400,
            letterSpacing: 1.0,
          ),
        ),
      ],
    );
  }
}
