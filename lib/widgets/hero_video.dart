import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:video_player/video_player.dart';
import '../data/site_urls.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

/// Full-bleed looping background video hero matching .hero-section CSS.
class HeroVideo extends StatefulWidget {
  final double minHeight;
  final double bottomRadius;
  final Color overlayColor;
  final bool showMuteButton;
  final Widget child;

  const HeroVideo({
    super.key,
    required this.minHeight,
    required this.bottomRadius,
    required this.overlayColor,
    required this.child,
    this.showMuteButton = true,
  });

  @override
  State<HeroVideo> createState() => _HeroVideoState();
}

class _HeroVideoState extends State<HeroVideo> {
  late final VideoPlayerController _controller;
  bool _initialized = false;
  bool _isMuted = true;
  bool _unmutedOnce = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(SiteUrls.videoManhajul)
      ..setLooping(true)
      ..setVolume(0.0)
      ..initialize().then((_) {
        if (!mounted) return;
        setState(() => _initialized = true);
        _controller.play();
      }).catchError((_) {
        // Fallback stays dark slate (#1e293b) if codec unavailable
      });
  }

  void _toggleMute() {
    if (!_initialized) return;
    setState(() {
      _isMuted = !_isMuted;
      _controller.setVolume(_isMuted ? 0.0 : 1.0);
    });
  }

  void _handleBodyTapOnce() {
    if (!widget.showMuteButton || _unmutedOnce || !_initialized) return;
    _unmutedOnce = true;
    if (_isMuted) {
      setState(() {
        _isMuted = false;
        _controller.setVolume(1.0);
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: _handleBodyTapOnce,
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(widget.bottomRadius),
          bottomRight: Radius.circular(widget.bottomRadius),
        ),
        child: Container(
          width: double.infinity,
          constraints: BoxConstraints(minHeight: widget.minHeight),
          decoration: const BoxDecoration(
            color: AppColors.darkSlate,
            boxShadow: AppSpacing.shadowMd,
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (_initialized)
                Positioned.fill(
                  child: FittedBox(
                    fit: BoxFit.cover,
                    child: SizedBox(
                      width: _controller.value.size.width,
                      height: _controller.value.size.height,
                      child: VideoPlayer(_controller),
                    ),
                  ),
                ),
              Positioned.fill(
                child: Container(color: widget.overlayColor),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 32),
                child: widget.child,
              ),
              if (widget.showMuteButton)
                Positioned(
                  bottom: 20,
                  right: 20,
                  child: GestureDetector(
                    onTap: _toggleMute,
                    child: Container(
                      width: 45,
                      height: 45,
                      decoration: BoxDecoration(
                        color: AppColors.audioBtnBg,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.white, width: 2),
                      ),
                      alignment: Alignment.center,
                      child: FaIcon(
                        _isMuted
                            ? FontAwesomeIcons.volumeXmark
                            : FontAwesomeIcons.volumeHigh,
                        color: AppColors.white,
                        size: 16,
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
