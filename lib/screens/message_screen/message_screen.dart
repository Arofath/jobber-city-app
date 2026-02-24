import 'package:flutter/material.dart';
import 'package:flutter_chat_types/flutter_chat_types.dart' as types;
import 'package:flutter_chat_ui/flutter_chat_ui.dart';
import 'package:uuid/uuid.dart';

class MessageScreen extends StatefulWidget {
  const MessageScreen({super.key});

  @override
  State<MessageScreen> createState() => _MessageScreenState();
}

class _MessageScreenState extends State<MessageScreen> {
  final List<types.Message> _messages = [];

  // The local user (You - Purple bubbles)
  final _user = const types.User(id: '82091008-a484-4a89-ae75-a22bf8d6f3ac');

  // The remote user (Orlando - Cream bubbles)
  final _orlando = const types.User(
    id: 'orlando-id',
    firstName: 'Orlando',
    lastName: 'Diggs',
    imageUrl: 'https://i.pravatar.cc/300?img=11', // Sample avatar
  );

  @override
  void initState() {
    super.initState();
    _loadMessages();
  }

  void _loadMessages() {
    // Adding the initial messages from your image
    final initialMessages = [
      types.TextMessage(
        author: _orlando,
        createdAt: DateTime.now().millisecondsSinceEpoch,
        id: const Uuid().v4(),
        text: 'Oh yes, please send your CV/Resume here',
      ),
      types.TextMessage(
        author: _user,
        createdAt: DateTime.now().millisecondsSinceEpoch,
        id: const Uuid().v4(),
        text:
            'I saw the UI/UX Designer vacancy that you uploaded on linkedin yesterday and I am interested in joining your company.',
      ),
      types.TextMessage(
        author: _orlando,
        createdAt: DateTime.now().millisecondsSinceEpoch,
        id: const Uuid().v4(),
        text: 'Morning, Can i help you ?',
      ),
      types.TextMessage(
        author: _user,
        createdAt: DateTime.now().millisecondsSinceEpoch,
        id: const Uuid().v4(),
        text: 'I want to apply a job',
      ),
      types.TextMessage(
        author: _orlando,
        createdAt: DateTime.now().millisecondsSinceEpoch,
        id: const Uuid().v4(),
        text: 'Why are you intertested ?',
      ),
      types.TextMessage(
        author: _user,
        createdAt: DateTime.now().millisecondsSinceEpoch,
        id: const Uuid().v4(),
        text: 'Hello sir, Good Morning',
      ),
      types.TextMessage(
        author: _orlando,
        createdAt: DateTime.now().millisecondsSinceEpoch,
        id: const Uuid().v4(),
        text: 'You can come to office ?',
      ),
      types.TextMessage(
        author: _user,
        createdAt: DateTime.now().millisecondsSinceEpoch,
        id: const Uuid().v4(),
        text: 'Hello sir, Good Morning',
      ),
    ];

    setState(() {
      _messages.addAll(initialMessages);
    });
  }

  void _addMessage(types.Message message) {
    setState(() {
      _messages.insert(0, message);
    });
  }

  void _handleSendPressed(types.PartialText message) {
    final textMessage = types.TextMessage(
      author: _user,
      createdAt: DateTime.now().millisecondsSinceEpoch,
      id: const Uuid().v4(),
      text: message.text,
    );

    _addMessage(textMessage);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: const Icon(Icons.arrow_back, color: Color(0xFF1A075F)),
          ),
          onPressed: () {},
        ),
        title: Row(
          children: [
            CircleAvatar(
              backgroundImage: NetworkImage(_orlando.imageUrl!),
              radius: 20,
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Orlando Diggs',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '● Online',
                  style: TextStyle(color: Colors.green, fontSize: 12),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.phone_outlined, color: Colors.orange),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.search, color: Colors.orange),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Chat(
        messages: _messages,
        onSendPressed: _handleSendPressed,
        user: _user,
        showUserAvatars: true,
        showUserNames: true,
        theme: DefaultChatTheme(
          // Colors from image
          primaryColor: const Color(0xFF1A075F), // Dark Purple
          secondaryColor: const Color(0xFFFDEFD9), // Cream/Beige
          backgroundColor: Colors.white,

          // Input Field Styling
          inputBackgroundColor: const Color(0xFFF8F8F8),
          inputTextColor: Colors.black,
          inputPadding: const EdgeInsets.all(20),
          inputMargin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          inputBorderRadius: const BorderRadius.all(Radius.circular(15)),

          // Message text colors
          sentMessageBodyTextStyle: const TextStyle(
            color: Colors.white,
            fontSize: 14,
          ),
          receivedMessageBodyTextStyle: const TextStyle(
            color: Colors.black87,
            fontSize: 14,
          ),

          // Send Button Styling
          sendButtonIcon: Container(
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(
              color: Color(0xFF1A075F),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.send, color: Colors.white, size: 20),
          ),
        ),
      ),
    );
  }
}
