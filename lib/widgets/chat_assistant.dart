import 'dart:async';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../data/chatbot_brain.dart';
import '../data/site_content.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';

/// Floating AI Assistant button (.ai-chat-btn) and Malayalam chat window.
class ChatAssistantOverlay extends StatefulWidget {
  const ChatAssistantOverlay({super.key});

  @override
  State<ChatAssistantOverlay> createState() => _ChatAssistantOverlayState();
}

class _ChatAssistantOverlayState extends State<ChatAssistantOverlay> {
  bool _isOpen = false;
  bool _isTyping = false;
  final TextEditingController _inputController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final List<_ChatMessage> _messages = [
    const _ChatMessage(text: SiteContent.chatWelcome, isUser: false),
  ];

  @override
  void initState() {
    super.initState();
    ChatbotBrain.ensureLoaded();
  }

  void _toggleChat() {
    setState(() => _isOpen = !_isOpen);
    _scrollToBottom();
  }

  void _sendMessage([String? preset]) {
    final msg = (preset ?? _inputController.text).trim();
    if (msg.isEmpty || _isTyping) return;
    if (preset == null) {
      _inputController.clear();
    }

    setState(() {
      _messages.add(_ChatMessage(text: msg, isUser: true));
      _isTyping = true;
    });
    _scrollToBottom();

    Timer(AppSpacing.chatBotDelay, () async {
      final reply = await ChatbotBrain.ask(msg);
      if (!mounted) return;
      setState(() {
        _isTyping = false;
        _messages.add(_ChatMessage(text: reply, isUser: false));
      });
      _scrollToBottom();
    });
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  void dispose() {
    _inputController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenW = AppSpacing.screenWidth(context);
    final screenH = AppSpacing.screenHeight(context);
    final isMobile576 = screenW <= 576;

    final windowWidth = isMobile576 ? screenW - 30 : 340.0;
    final windowHeight =
        isMobile576 ? (screenH * 0.70).clamp(320.0, 520.0) : 460.0;

    return Stack(
      children: [
        // AI Chat Trigger Button (bottom: 95px, right: 25px)
        Positioned(
          bottom: 95,
          right: 25,
          child: GestureDetector(
            onTap: _toggleChat,
            child: Container(
              width: 60,
              height: 60,
              decoration: const BoxDecoration(
                gradient: AppColors.greenGradient,
                shape: BoxShape.circle,
                boxShadow: AppSpacing.chatFabShadow,
              ),
              alignment: Alignment.center,
              child: const FaIcon(
                FontAwesomeIcons.robot,
                color: AppColors.white,
                size: 26,
              ),
            ),
          ),
        ),

        // AI Chat Window
        if (_isOpen)
          Positioned(
            bottom: isMobile576 ? 85 : 165,
            right: isMobile576 ? 15 : 25,
            left: isMobile576 ? 15 : null,
            child: Material(
              color: Colors.transparent,
              child: Container(
                width: windowWidth,
                height: windowHeight,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  boxShadow: AppSpacing.shadowLg,
                  border: Border.all(color: const Color(0x1A000000)),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  child: Column(
                    children: [
                      // Header
                      Container(
                        color: AppColors.primaryGreen,
                        padding: const EdgeInsets.all(15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                const FaIcon(
                                  FontAwesomeIcons.robot,
                                  color: AppColors.white,
                                  size: 15,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  SiteContent.chatHeaderTitle,
                                  style: AppTextStyles.base(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.white,
                                  ),
                                ),
                              ],
                            ),
                            GestureDetector(
                              onTap: _toggleChat,
                              child: const FaIcon(
                                FontAwesomeIcons.xmark,
                                color: AppColors.white,
                                size: 18,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Body
                      Expanded(
                        child: Container(
                          color: AppColors.bgColor,
                          child: ListView(
                            controller: _scrollController,
                            padding: const EdgeInsets.all(15),
                            children: [
                              for (var i = 0; i < _messages.length; i++) ...[
                                _ChatBubble(message: _messages[i]),
                                if (i == 0) ...[
                                  const SizedBox(height: 8),
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 8,
                                    children: SiteContent.chatQuickChips
                                        .map(
                                          (chip) => GestureDetector(
                                            onTap: () =>
                                                _sendMessage(chip.query),
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 12,
                                                vertical: 6,
                                              ),
                                              decoration: BoxDecoration(
                                                color: AppColors.paleGreen,
                                                borderRadius:
                                                    BorderRadius.circular(
                                                  AppSpacing.radiusChip,
                                                ),
                                                border: Border.all(
                                                  color: AppColors.lightGreen,
                                                ),
                                              ),
                                              child: Text(
                                                chip.label,
                                                style: AppTextStyles.base(
                                                  fontSize: 12,
                                                  color: AppColors.primaryGreen,
                                                ),
                                              ),
                                            ),
                                          ),
                                        )
                                        .toList(),
                                  ),
                                ],
                                const SizedBox(height: 12),
                              ],
                              if (_isTyping) const _TypingDotsBubble(),
                            ],
                          ),
                        ),
                      ),

                      // Footer Input
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: const BoxDecoration(
                          color: AppColors.white,
                          border: Border(
                            top: BorderSide(color: AppColors.slate200),
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _inputController,
                                onSubmitted: (_) => _sendMessage(),
                                style: AppTextStyles.base(fontSize: 14),
                                decoration: InputDecoration(
                                  hintText: SiteContent.chatInputHint,
                                  hintStyle: AppTextStyles.base(
                                    fontSize: 13.5,
                                    color: AppColors.textMuted,
                                  ),
                                  filled: true,
                                  fillColor: AppColors.slate100,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 15,
                                    vertical: 10,
                                  ),
                                  isDense: true,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      AppSpacing.radiusLg,
                                    ),
                                    borderSide: const BorderSide(
                                      color: AppColors.slate300,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      AppSpacing.radiusLg,
                                    ),
                                    borderSide: const BorderSide(
                                      color: AppColors.slate300,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      AppSpacing.radiusLg,
                                    ),
                                    borderSide: const BorderSide(
                                      color: AppColors.primaryGreen,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            GestureDetector(
                              onTap: () => _sendMessage(),
                              child: Container(
                                width: 40,
                                height: 40,
                                decoration: const BoxDecoration(
                                  color: AppColors.primaryGreen,
                                  shape: BoxShape.circle,
                                ),
                                alignment: Alignment.center,
                                child: const FaIcon(
                                  FontAwesomeIcons.paperPlane,
                                  color: AppColors.white,
                                  size: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _ChatMessage {
  final String text;
  final bool isUser;

  const _ChatMessage({required this.text, required this.isUser});
}

class _ChatBubble extends StatelessWidget {
  final _ChatMessage message;

  const _ChatBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment:
          message.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: AppSpacing.screenWidth(context) * 0.72,
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: message.isUser ? AppColors.primaryGreen : AppColors.white,
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(AppSpacing.radiusMd),
              topRight: const Radius.circular(AppSpacing.radiusMd),
              bottomLeft: Radius.circular(
                message.isUser ? AppSpacing.radiusMd : 3,
              ),
              bottomRight: Radius.circular(
                message.isUser ? 3 : AppSpacing.radiusMd,
              ),
            ),
            border: message.isUser
                ? null
                : Border.all(color: AppColors.slate200),
            boxShadow: const [
              BoxShadow(
                color: Color(0x0D000000),
                blurRadius: 2,
                offset: Offset(0, 1),
              ),
            ],
          ),
          child: Text(
            message.text,
            style: AppTextStyles.base(
              fontSize: 13.5,
              height: 1.5,
              color: message.isUser ? AppColors.white : AppColors.textDark,
            ),
          ),
        ),
      ),
    );
  }
}

class _TypingDotsBubble extends StatefulWidget {
  const _TypingDotsBubble();

  @override
  State<_TypingDotsBubble> createState() => _TypingDotsBubbleState();
}

class _TypingDotsBubbleState extends State<_TypingDotsBubble>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AppSpacing.typingLoopDuration,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(AppSpacing.radiusMd),
            topRight: Radius.circular(AppSpacing.radiusMd),
            bottomRight: Radius.circular(AppSpacing.radiusMd),
            bottomLeft: Radius.circular(3),
          ),
          border: Border.all(color: AppColors.slate200),
        ),
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(3, (index) {
                final phase = (_controller.value - index * 0.14) % 1.0;
                final active = phase >= 0 && phase <= 0.4;
                final dy = active ? -4.0 : 0.0;
                final opacity = active ? 1.0 : 0.4;
                return Transform.translate(
                  offset: Offset(0, dy),
                  child: Opacity(
                    opacity: opacity,
                    child: Container(
                      width: 6,
                      height: 6,
                      margin: EdgeInsets.only(right: index < 2 ? 3 : 0),
                      decoration: const BoxDecoration(
                        color: AppColors.primaryGreen,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                );
              }),
            );
          },
        ),
      ),
    );
  }
}
