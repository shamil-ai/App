import 'package:flutter/material.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';

enum ScrollAnimateType { fadeIn, slideUp, slideLeft, slideRight, scaleUp }

/// Mirrors CSS .scroll-animate + IntersectionObserver (threshold: 0.15, 800ms).
class ScrollReveal extends StatefulWidget {
  final Widget child;
  final ScrollController? scrollController;
  final ScrollAnimateType type;
  final double threshold;

  const ScrollReveal({
    super.key,
    required this.child,
    this.scrollController,
    this.type = ScrollAnimateType.fadeIn,
    this.threshold = 0.15,
  });

  @override
  State<ScrollReveal> createState() => _ScrollRevealState();
}

class _ScrollRevealState extends State<ScrollReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;
  late final Animation<double> _scale;
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AppSpacing.scrollAnimDuration,
    );
    final curved = CurvedAnimation(
      parent: _controller,
      curve: AppSpacing.scrollRevealCurve,
    );
    _opacity = Tween<double>(begin: 0.0, end: 1.0).animate(curved);

    final Offset beginOffset;
    switch (widget.type) {
      case ScrollAnimateType.slideUp:
        beginOffset = const Offset(0, 40);
        break;
      case ScrollAnimateType.slideLeft:
        beginOffset = const Offset(-40, 0);
        break;
      case ScrollAnimateType.slideRight:
        beginOffset = const Offset(40, 0);
        break;
      case ScrollAnimateType.scaleUp:
      case ScrollAnimateType.fadeIn:
        beginOffset = Offset.zero;
        break;
    }
    _slide = Tween<Offset>(begin: beginOffset, end: Offset.zero).animate(curved);
    _scale = Tween<double>(
      begin: widget.type == ScrollAnimateType.scaleUp ? 0.95 : 1.0,
      end: 1.0,
    ).animate(curved);

    widget.scrollController?.addListener(_checkVisibility);
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkVisibility());
  }

  void _checkVisibility() {
    if (!mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final viewportH = MediaQuery.of(context).size.height;
    final top = box.localToGlobal(Offset.zero).dy;
    final bottom = top + box.size.height;
    final visibleH =
        (bottom.clamp(0.0, viewportH) - top.clamp(0.0, viewportH));
    final ratio = box.size.height > 0 ? visibleH / box.size.height : 0.0;
    final inView = ratio >= widget.threshold || (top < viewportH * 0.88 && bottom > 0);

    if (inView != _visible) {
      _visible = inView;
      if (_visible) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    }
  }

  @override
  void dispose() {
    widget.scrollController?.removeListener(_checkVisibility);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Opacity(
          opacity: _opacity.value,
          child: Transform.translate(
            offset: _slide.value,
            child: Transform.scale(
              scale: _scale.value,
              child: child,
            ),
          ),
        );
      },
      child: widget.child,
    );
  }
}

/// Mirrors JS .slide-scroll character-by-character opacity reveal (0.1 -> 1.0).
class SlideScrollText extends StatefulWidget {
  final String text;
  final TextStyle style;
  final ScrollController? scrollController;
  final TextAlign textAlign;

  const SlideScrollText({
    super.key,
    required this.text,
    required this.style,
    this.scrollController,
    this.textAlign = TextAlign.start,
  });

  @override
  State<SlideScrollText> createState() => _SlideScrollTextState();
}

class _SlideScrollTextState extends State<SlideScrollText> {
  double _progress = 0.0;

  @override
  void initState() {
    super.initState();
    widget.scrollController?.addListener(_updateProgress);
    WidgetsBinding.instance.addPostFrameCallback((_) => _updateProgress());
  }

  void _updateProgress() {
    if (!mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final viewportH = MediaQuery.of(context).size.height;
    final top = box.localToGlobal(Offset.zero).dy;
    final start = viewportH * 0.90;
    final end = viewportH * 0.25;
    final next = ((start - top) / (start - end)).clamp(0.0, 1.0);
    if ((next - _progress).abs() > 0.01) {
      setState(() => _progress = next);
    }
  }

  @override
  void dispose() {
    widget.scrollController?.removeListener(_updateProgress);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final chars = widget.text.trim().replaceAll(RegExp(r'\s+'), ' ').split('');
    if (chars.isEmpty) return const SizedBox.shrink();

    final baseColor = widget.style.color ?? AppTextStyles.base().color!;
    final spans = <InlineSpan>[];
    final len = chars.length;

    // Group contiguous visible vs dimmed characters for clean, fast Text.rich rendering
    final litCount = (_progress * len).floor().clamp(0, len);
    if (litCount > 0) {
      spans.add(TextSpan(
        text: chars.take(litCount).join(),
        style: widget.style.copyWith(color: baseColor),
      ));
    }
    if (litCount < len) {
      spans.add(TextSpan(
        text: chars.skip(litCount).join(),
        style: widget.style.copyWith(color: baseColor.withOpacity(0.1)),
      ));
    }

    return Text.rich(
      TextSpan(children: spans),
      textAlign: widget.textAlign,
    );
  }
}
