import 'dart:io';

import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

// ── Message model ─────────────────────────────────────────────
class _ChatMessage {
  final String? text;
  final File? image;
  final bool isUser;
  final DateTime time;
  final bool isRead;

  _ChatMessage({
    this.text,
    this.image,
    required this.isUser,
    DateTime? time,
    this.isRead = false,
  }) : time = time ?? DateTime.now();
}

// ── Theme tokens ──────────────────────────────────────────────
class _CSTheme {
  final Color scaffoldBg;
  final Color appBarBg;
  final Color myBubble;
  final Color theirBubble;
  final Color theirBubbleBorder; // light mode only border
  final Color inputPillBg;
  final Color inputBarBg;
  final Color divider;
  final Color onlineGreen;
  final Color accentBlue;
  final Color hintColor;
  final Color iconColor;
  final Color timeColor;
  final Color myText;
  final Color theirText;
  final Color nameText;
  final Color dateChipBg;
  final Color dateChipText;
  final Color sheetBg;
  final Color sheetHandle;
  final Color attachLabelColor;
  final bool pillBorder; // show border on input pill

  const _CSTheme({
    required this.scaffoldBg,
    required this.appBarBg,
    required this.myBubble,
    required this.theirBubble,
    required this.theirBubbleBorder,
    required this.inputPillBg,
    required this.inputBarBg,
    required this.divider,
    required this.onlineGreen,
    required this.accentBlue,
    required this.hintColor,
    required this.iconColor,
    required this.timeColor,
    required this.myText,
    required this.theirText,
    required this.nameText,
    required this.dateChipBg,
    required this.dateChipText,
    required this.sheetBg,
    required this.sheetHandle,
    required this.attachLabelColor,
    required this.pillBorder,
  });

  // 🌙 Dark
  factory _CSTheme.dark() => const _CSTheme(
    scaffoldBg: Color(0xFF0F1117),
    appBarBg: Color(0xFF14161F),
    myBubble: Color(0xFF246BFD),
    theirBubble: Color(0xFF1E2130),
    theirBubbleBorder: Colors.transparent,
    inputPillBg: Color(0xFF1E2130),
    inputBarBg: Color(0xFF14161F),
    divider: Color(0xFF2C2F3E),
    onlineGreen: Color(0xFF22C55E),
    accentBlue: Color(0xFF246BFD),
    hintColor: Color(0xFF5A6478),
    iconColor: Color(0xFF8A94A6),
    timeColor: Color(0xFF5A6478),
    myText: Color(0xFFFFFFFF),
    theirText: Color(0xFFE2E8F0),
    nameText: Color(0xFFFFFFFF),
    dateChipBg: Color(0xFF1E2130),
    dateChipText: Color(0xFF8A94A6),
    sheetBg: Color(0xFF1E2130),
    sheetHandle: Color(0xFF2C2F3E),
    attachLabelColor: Color(0xFF8A94A6),
    pillBorder: false,
  );

  // ☀️ Light
  factory _CSTheme.light() => const _CSTheme(
    scaffoldBg: Color(0xFFFFFFFF),
    appBarBg: Color(0xFFFFFFFF),
    myBubble: Color(0xFF246BFD),
    theirBubble: Color(0xFFFFFFFF),
    theirBubbleBorder: Color(0xFFE5E7EB),
    inputPillBg: Color(0xFFEEEEF0), // ✅ grey pill — no split colour
    inputBarBg: Color(0xFFFFFFFF),
    divider: Color(0xFFE5E7EB),
    onlineGreen: Color(0xFF22C55E),
    accentBlue: Color(0xFF246BFD),
    hintColor: Color(0xFFAAAAAA),
    iconColor: Color(0xFF9CA3AF),
    timeColor: Color(0xFF9CA3AF),
    myText: Color(0xFFFFFFFF),
    theirText: Color(0xFF111827),
    nameText: Color(0xFF111827),
    dateChipBg: Color(0xFFF0F2F5),
    dateChipText: Color(0xFF6B7280),
    sheetBg: Color(0xFFFFFFFF),
    sheetHandle: Color(0xFFE5E7EB),
    attachLabelColor: Color(0xFF6B7280),
    pillBorder: false,
  );
}

// ── Screen ────────────────────────────────────────────────────
class CustomerServiceScreen extends StatefulWidget {
  const CustomerServiceScreen({super.key});

  @override
  State<CustomerServiceScreen> createState() => _CustomerServiceScreenState();
}

class _CustomerServiceScreenState extends State<CustomerServiceScreen>
    with TickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final ImagePicker _picker = ImagePicker();
  late AnimationController _typingController;

  bool _showEmoji = false;
  bool _isTyping = false;
  bool _hasText = false;

  List<_ChatMessage> messages = [
    _ChatMessage(
      text: 'Hello! Good morning 👋',
      isUser: false,
      time: DateTime.now().subtract(const Duration(minutes: 10)),
    ),
    _ChatMessage(
      text:
          'I\'m your Customer Service assistant.\nHow can I help you today? 😊',
      isUser: false,
      time: DateTime.now().subtract(const Duration(minutes: 9)),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _typingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
    _controller.addListener(() {
      setState(() => _hasText = _controller.text.trim().isNotEmpty);
    });
  }

  @override
  void dispose() {
    _typingController.dispose();
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _sendText() {
    if (_controller.text.trim().isEmpty) return;
    HapticFeedback.lightImpact();
    setState(() {
      messages.add(_ChatMessage(text: _controller.text.trim(), isUser: true));
      _hasText = false;
    });
    _controller.clear();
    _scrollToBottom();
    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) setState(() => _isTyping = true);
      _scrollToBottom();
    });
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      setState(() {
        _isTyping = false;
        messages.add(
          _ChatMessage(
            text:
                'Thanks for reaching out! 😊\nCould you provide more details so I can assist you better?',
            isUser: false,
          ),
        );
      });
      _scrollToBottom();
    });
  }

  Future<void> _pickImage(ImageSource source) async {
    final XFile? file = await _picker.pickImage(source: source);
    if (file != null) {
      HapticFeedback.lightImpact();
      setState(
        () => messages.add(_ChatMessage(image: File(file.path), isUser: true)),
      );
      _scrollToBottom();
    }
  }

  void _showAttachmentSheet(_CSTheme t) {
    showModalBottomSheet(
      context: context,
      backgroundColor: t.sheetBg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: t.sheetHandle,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _AttachOption(
                    icon: Icons.photo_library_rounded,
                    label: 'Gallery',
                    color: const Color(0xFF246BFD),
                    labelColor: t.attachLabelColor,
                    onTap: () {
                      Navigator.pop(context);
                      _pickImage(ImageSource.gallery);
                    },
                  ),
                  _AttachOption(
                    icon: Icons.camera_alt_rounded,
                    label: 'Camera',
                    color: const Color(0xFF22C55E),
                    labelColor: t.attachLabelColor,
                    onTap: () {
                      Navigator.pop(context);
                      _pickImage(ImageSource.camera);
                    },
                  ),
                  _AttachOption(
                    icon: Icons.insert_drive_file_rounded,
                    label: 'Document',
                    color: const Color(0xFFF59E0B),
                    labelColor: t.attachLabelColor,
                    onTap: () => Navigator.pop(context),
                  ),
                  _AttachOption(
                    icon: Icons.headset_mic_rounded,
                    label: 'Audio',
                    color: const Color(0xFFEF4444),
                    labelColor: t.attachLabelColor,
                    onTap: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  String _formatTime(DateTime t) {
    final h = t.hour % 12 == 0 ? 12 : t.hour % 12;
    final m = t.minute.toString().padLeft(2, '0');
    return '$h:$m ${t.hour >= 12 ? 'PM' : 'AM'}';
  }

  String _dayName(DateTime t) {
    final now = DateTime.now();
    if (t.day == now.day) return 'Today';
    if (t.day == now.day - 1) return 'Yesterday';
    return '${t.day}/${t.month}/${t.year}';
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final t = isDark ? _CSTheme.dark() : _CSTheme.light();

    return Scaffold(
      backgroundColor: t.scaffoldBg,
      appBar: _buildAppBar(t),
      body: Column(
        children: [
          // ── Messages ──────────────────────────────────────
          Expanded(
            child: GestureDetector(
              onTap: () {
                FocusScope.of(context).unfocus();
                if (_showEmoji) setState(() => _showEmoji = false);
              },
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                itemCount: messages.length + (_isTyping ? 1 : 0),
                itemBuilder: (context, index) {
                  if (_isTyping && index == messages.length) {
                    return _buildTypingBubble(t);
                  }
                  final msg = messages[index];
                  final prev = index > 0 ? messages[index - 1] : null;
                  final isLastInGroup =
                      index == messages.length - 1 ||
                      messages[index + 1].isUser != msg.isUser;
                  final showDateSep =
                      prev == null || msg.time.day != prev.time.day;

                  return Column(
                    children: [
                      if (showDateSep) _buildDateChip(msg.time, t),
                      _buildBubble(msg, isLastInGroup, t),
                    ],
                  );
                },
              ),
            ),
          ),

          // ── Input ─────────────────────────────────────────
          _buildInputBar(t),

          // ── Emoji picker ──────────────────────────────────
          if (_showEmoji)
            SizedBox(
              height: 260,
              child: EmojiPicker(
                onEmojiSelected: (_, emoji) {
                  _controller.text += emoji.emoji;
                  _controller.selection = TextSelection.fromPosition(
                    TextPosition(offset: _controller.text.length),
                  );
                },
                config: Config(
                  emojiViewConfig: EmojiViewConfig(
                    backgroundColor: isDark
                        ? const Color(0xFF14161F)
                        : const Color(0xFFF9F9F9),
                  ),
                  categoryViewConfig: CategoryViewConfig(
                    backgroundColor: isDark
                        ? const Color(0xFF1E2130)
                        : Colors.white,
                    iconColor: isDark
                        ? const Color(0xFF5A6478)
                        : const Color(0xFF9CA3AF),
                    iconColorSelected: const Color(0xFF246BFD),
                    indicatorColor: const Color(0xFF246BFD),
                  ),
                  bottomActionBarConfig: BottomActionBarConfig(
                    backgroundColor: isDark
                        ? const Color(0xFF1E2130)
                        : Colors.white,
                    buttonColor: isDark
                        ? const Color(0xFF1E2130)
                        : Colors.white,
                    buttonIconColor: isDark
                        ? const Color(0xFF5A6478)
                        : const Color(0xFF9CA3AF),
                  ),
                  searchViewConfig: SearchViewConfig(
                    backgroundColor: isDark
                        ? const Color(0xFF1E2130)
                        : Colors.white,
                    buttonIconColor: isDark
                        ? const Color(0xFF5A6478)
                        : const Color(0xFF9CA3AF),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ── AppBar ────────────────────────────────────────────────
  PreferredSizeWidget _buildAppBar(_CSTheme t) {
    return AppBar(
      backgroundColor: t.appBarBg,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      titleSpacing: 0,
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back_ios_new_rounded,
          size: 18,
          color: t.nameText,
        ),
        onPressed: () => Navigator.pop(context),
      ),
      title: Row(
        children: [
          Stack(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: t.accentBlue.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.support_agent_rounded,
                  color: t.accentBlue,
                  size: 22,
                ),
              ),
              Positioned(
                bottom: 1,
                right: 1,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: t.onlineGreen,
                    shape: BoxShape.circle,
                    border: Border.all(color: t.appBarBg, width: 2),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Customer Service',
                style: TextStyle(
                  color: t.nameText,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.2,
                ),
              ),
              Row(
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    margin: const EdgeInsets.only(right: 4),
                    decoration: BoxDecoration(
                      color: t.onlineGreen,
                      shape: BoxShape.circle,
                    ),
                  ),
                  Text(
                    'Always active',
                    style: TextStyle(
                      color: t.onlineGreen,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: t.accentBlue.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.call_rounded, color: t.accentBlue, size: 18),
          ),
          onPressed: () {},
        ),
        IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: t.accentBlue.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.more_vert_rounded, color: t.accentBlue, size: 18),
          ),
          onPressed: () {},
        ),
        const SizedBox(width: 4),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 0.5, color: t.divider),
      ),
    );
  }

  // ── Date chip ─────────────────────────────────────────────
  Widget _buildDateChip(DateTime time, _CSTheme t) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
          decoration: BoxDecoration(
            color: t.dateChipBg,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            '${_dayName(time)}, ${_formatTime(time)}',
            style: TextStyle(
              fontSize: 11,
              color: t.dateChipText,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.3,
            ),
          ),
        ),
      ),
    );
  }

  // ── Chat bubble ───────────────────────────────────────────
  Widget _buildBubble(_ChatMessage msg, bool isLastInGroup, _CSTheme t) {
    final isUser = msg.isUser;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.only(top: 2, bottom: isLastInGroup ? 10 : 2),
      child: Row(
        mainAxisAlignment: isUser
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // CS avatar
          if (!isUser) ...[
            if (isLastInGroup)
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: t.accentBlue.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.support_agent_rounded,
                  color: t.accentBlue,
                  size: 16,
                ),
              )
            else
              const SizedBox(width: 28),
            const SizedBox(width: 8),
          ],

          Flexible(
            child: Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.72,
              ),
              padding: msg.image != null
                  ? const EdgeInsets.all(4)
                  : const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: isUser ? t.myBubble : t.theirBubble,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(18),
                  topRight: const Radius.circular(18),
                  bottomLeft: Radius.circular(
                    isUser ? 18 : (isLastInGroup ? 4 : 18),
                  ),
                  bottomRight: Radius.circular(
                    isUser ? (isLastInGroup ? 4 : 18) : 18,
                  ),
                ),
                // ✅ light mode: thin border on their white bubble
                border: (!isUser && !isDark)
                    ? Border.all(color: t.theirBubbleBorder, width: 0.5)
                    : null,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(isDark ? 0.15 : 0.05),
                    blurRadius: isDark ? 6 : 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: isUser
                    ? CrossAxisAlignment.end
                    : CrossAxisAlignment.start,
                children: [
                  if (msg.image != null)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.file(
                        msg.image!,
                        width: 220,
                        fit: BoxFit.cover,
                      ),
                    )
                  else
                    Text(
                      msg.text!,
                      style: TextStyle(
                        fontSize: 14.5,
                        height: 1.5,
                        color: isUser ? t.myText : t.theirText,
                      ),
                    ),
                  if (msg.image == null) ...[
                    const SizedBox(height: 4),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _formatTime(msg.time),
                          style: TextStyle(
                            fontSize: 10,
                            color: isUser
                                ? t.myText.withOpacity(0.55)
                                : t.timeColor,
                          ),
                        ),
                        if (isUser) ...[
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.done_all_rounded,
                            size: 13,
                            color: Color(0xFF93C5FD),
                          ),
                        ],
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Typing bubble ─────────────────────────────────────────
  Widget _buildTypingBubble(_CSTheme t) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: t.accentBlue.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.support_agent_rounded,
              color: t.accentBlue,
              size: 16,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: t.theirBubble,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18),
                bottomLeft: Radius.circular(4),
                bottomRight: Radius.circular(18),
              ),
            ),
            child: AnimatedBuilder(
              animation: _typingController,
              builder: (_, __) => Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(3, (i) {
                  final tv = (_typingController.value + i / 3) % 1.0;
                  final scale = 0.6 + 0.4 * (tv < 0.5 ? tv * 2 : (1 - tv) * 2);
                  return Container(
                    margin: EdgeInsets.only(right: i < 2 ? 4 : 0),
                    width: 7 * scale,
                    height: 7 * scale,
                    decoration: BoxDecoration(
                      color: t.iconColor,
                      shape: BoxShape.circle,
                    ),
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Input bar ─────────────────────────────────────────────
  Widget _buildInputBar(_CSTheme t) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: t.inputBarBg,
        border: Border(top: BorderSide(color: t.divider, width: 0.5)),
      ),
      padding: EdgeInsets.only(
        left: 12,
        right: 12,
        top: 10,
        bottom: MediaQuery.of(context).padding.bottom + 10,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // ── + attachment ─────────────────────────────────
          // ✅ light = plain icon; dark = circle bg
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: GestureDetector(
              onTap: () => _showAttachmentSheet(t),
              child: isDark
                  ? Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: t.inputPillBg,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.add_rounded,
                        color: t.iconColor,
                        size: 22,
                      ),
                    )
                  : Icon(Icons.add_rounded, color: t.iconColor, size: 26),
            ),
          ),
          const SizedBox(width: 8),

          // ── Grey pill text field ──────────────────────────
          Expanded(
            child: Container(
              constraints: const BoxConstraints(maxHeight: 120),
              decoration: BoxDecoration(
                color: t.inputPillBg, // ✅ single solid color — no split
                borderRadius: BorderRadius.circular(26),
                border: isDark
                    ? Border.all(color: t.divider, width: 0.5)
                    : null,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Emoji toggle
                  GestureDetector(
                    onTap: () {
                      FocusScope.of(context).unfocus();
                      setState(() => _showEmoji = !_showEmoji);
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 12),
                      child: Icon(
                        _showEmoji
                            ? Icons.keyboard_rounded
                            : Icons.emoji_emotions_outlined,
                        color: _showEmoji ? t.accentBlue : t.iconColor,
                        size: 22,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),

                  // Text input
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      maxLines: null,
                      textCapitalization: TextCapitalization.sentences,
                      onTap: () => setState(() => _showEmoji = false),
                      cursorColor: t.accentBlue,
                      style: TextStyle(
                        color: t.theirText,
                        fontSize: 15,
                        height: 1.4,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Type a message...',
                        hintStyle: TextStyle(color: t.hintColor, fontSize: 15),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 12,
                        ),
                        // ✅ transparent fill kills Flutter's default white bg
                        filled: true,
                        fillColor: Colors.transparent,
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),

          // ── Send / Mic ────────────────────────────────────
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            transitionBuilder: (child, anim) =>
                ScaleTransition(scale: anim, child: child),
            child: _hasText
                ? GestureDetector(
                    key: const ValueKey('send'),
                    onTap: _sendText,
                    child: Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: t.accentBlue,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: t.accentBlue.withOpacity(0.4),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.send_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  )
                : GestureDetector(
                    key: const ValueKey('mic'),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: const Text('🎤 Voice recording coming soon'),
                          backgroundColor: isDark
                              ? const Color(0xFF1E2130)
                              : const Color(0xFF374151),
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      );
                    },
                    // ✅ light = plain icon; dark = circle bg
                    child: isDark
                        ? Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: t.inputPillBg,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.mic_rounded,
                              color: t.iconColor,
                              size: 22,
                            ),
                          )
                        : Padding(
                            padding: const EdgeInsets.only(bottom: 2),
                            child: Icon(
                              Icons.mic_rounded,
                              color: t.iconColor,
                              size: 26,
                            ),
                          ),
                  ),
          ),
        ],
      ),
    );
  }
}

// ── Attachment option tile ─────────────────────────────────────
class _AttachOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final Color labelColor;
  final VoidCallback onTap;

  const _AttachOption({
    required this.icon,
    required this.label,
    required this.color,
    required this.labelColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 26),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: labelColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
