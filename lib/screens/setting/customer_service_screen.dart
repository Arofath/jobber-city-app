import 'dart:io';

import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:jobber_city_app/utils/theme/asset_icon.dart';

class CustomerServiceScreen extends StatefulWidget {
  const CustomerServiceScreen({super.key});

  @override
  State<CustomerServiceScreen> createState() => _CustomerServiceScreenState();
}

class _CustomerServiceScreenState extends State<CustomerServiceScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final ImagePicker _picker = ImagePicker();

  bool _showEmoji = false;

  List<_ChatMessage> messages = [
    _ChatMessage(text: 'Hello, good morning.', isUser: false),
    _ChatMessage(
      text:
          'I am a Customer Service.\nIs there anything I can help you with? 😄',
      isUser: false,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() {}); // refresh send/mic button
    });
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

  // ---------- SEND TEXT ----------
  void sendText() {
    if (_controller.text.trim().isEmpty) return;

    setState(() {
      messages.add(_ChatMessage(text: _controller.text, isUser: true));
    });

    _controller.clear();
    _scrollToBottom();

    // Fake AI reply
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        messages.add(
          _ChatMessage(text: 'Thanks 😊\nCan you explain more?', isUser: false),
        );
      });
      _scrollToBottom();
    });
  }

  // ---------- VOICE PLACEHOLDER ----------
  void startVoice() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('🎤 Voice recording coming soon')),
    );
  }

  // ---------- PICK IMAGE ----------
  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        messages.add(_ChatMessage(image: File(image.path), isUser: true));
      });
      _scrollToBottom();
    }
  }

  // ---------- CAMERA ----------
  Future<void> openCamera() async {
    final XFile? photo = await _picker.pickImage(source: ImageSource.camera);

    if (photo != null) {
      setState(() {
        messages.add(_ChatMessage(image: File(photo.path), isUser: true));
      });
      _scrollToBottom();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Customer Service',
          style: TextStyle(
            color: Colors.black,
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          Image.asset(AssetIcon.phone, width: 28),
          const SizedBox(width: 16),
          Image.asset(AssetIcon.viewMore, width: 26),
          const SizedBox(width: 16),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return _chatBubble(messages[index]);
              },
            ),
          ),

          _chatInput(),

          if (_showEmoji)
            SizedBox(
              height: 250,
              child: EmojiPicker(
                onEmojiSelected: (category, emoji) {
                  _controller.text += emoji.emoji;
                },
              ),
            ),
        ],
      ),
    );
  }

  // ---------- CHAT BUBBLE ----------
  Widget _chatBubble(_ChatMessage msg) {
    return Align(
      alignment: msg.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        constraints: const BoxConstraints(maxWidth: 260),
        decoration: BoxDecoration(
          color: msg.isUser ? Colors.blue : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(16),
        ),
        child: msg.image != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(msg.image!, width: 200),
              )
            : Text(
                msg.text!,
                style: TextStyle(
                  fontSize: 15,
                  color: msg.isUser ? Colors.white : Colors.black,
                ),
              ),
      ),
    );
  }

  // ---------- CHAT INPUT ----------
  Widget _chatInput() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
        child: Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.emoji_emotions_outlined,
                        color: Colors.grey,
                      ),
                      onPressed: () {
                        FocusScope.of(context).unfocus();
                        setState(() {
                          _showEmoji = !_showEmoji;
                        });
                      },
                    ),
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        onTap: () {
                          setState(() {
                            _showEmoji = false;
                          });
                        },
                        decoration: const InputDecoration(
                          hintText: 'Type a message...',
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.attach_file, color: Colors.grey),
                      onPressed: pickImage,
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.camera_alt_outlined,
                        color: Colors.grey,
                      ),
                      onPressed: openCamera,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),

            // 🔁 SEND ↔ MIC BUTTON
            CircleAvatar(
              radius: 24,
              backgroundColor: Colors.blue,
              child: IconButton(
                icon: Icon(
                  _controller.text.trim().isNotEmpty ? Icons.send : Icons.mic,
                  color: Colors.white,
                ),
                onPressed: () {
                  if (_controller.text.trim().isNotEmpty) {
                    sendText();
                  } else {
                    startVoice();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------- MESSAGE MODEL ----------
class _ChatMessage {
  final String? text;
  final File? image;
  final bool isUser;

  _ChatMessage({this.text, this.image, required this.isUser});
}
