import 'dart:math';

import 'package:flutter/material.dart';
import 'package:wa_clone/widgets/chat_input_fields.dart';
import 'package:wa_clone/widgets/message_buble.dart';

import '../../data/enum/message_status.dart';
import '../../data/local_chat_data_provider.dart';
import '../../data/model/chat.dart';
import '../../utils/color.dart';

class DetailChatScreen extends StatefulWidget {
  const DetailChatScreen({super.key, required this.chatID});

  final double chatID;

  @override
  State createState() => _DetailChatScreenState();
}

class _DetailChatScreenState extends State<DetailChatScreen> {
  String _contactName = "";
  final List<Chat> _chats = [];
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    loadMessages(widget.chatID);
  }

  void loadMessages(double chatID) {
    final chatList = LocalChatDataProvider.messages.where(
      (chat) => chat.chatID == chatID,
    );
    setState(() {
      _contactName = chatList.first.name;
      _chats.clear();
      _chats.addAll(chatList);
    });
  }

  void send(String message) {
    final chatToSend = Chat(
      id: Random().nextDouble(),
      chatID: double.maxFinite,
      name: _contactName,
      message: message,
      timeInMillis: DateTime.now().millisecondsSinceEpoch,
      isMe: true,
      status: MessageStatus.read,
    );

    Future.delayed(Duration(seconds: 2), () {
      final targetChat = Chat(
        id: Random().nextDouble(),
        chatID: double.maxFinite,
        name: _contactName,
        message: "{Placeholder balasan chat}",
        timeInMillis: DateTime.now().millisecondsSinceEpoch,
        isMe: false,
        status: MessageStatus.read,
      );

      setState(() {
        _chats.add(targetChat);
      });

      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: Duration(milliseconds: 500),
          curve: Curves.fastOutSlowIn,
        );
      });
    });

    setState(() {
      _chats.add(chatToSend);
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: Duration(milliseconds: 500),
        curve: Curves.fastOutSlowIn,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGray,
      // Appbar
      appBar: AppBar(
        title: Row(
          spacing: 12,
          children: [
            CircleAvatar(
              backgroundImage: NetworkImage(
                'https://api.dicebear.com/7.x/personas/png?seed=3232',
              ),
            ),
            Text(_contactName),
          ],
        ),
        centerTitle: false,
        leadingWidth: 25,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.video_call_outlined)),
          IconButton(onPressed: () {}, icon: Icon(Icons.call_outlined)),
          IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
        ],
      ),

      // Body
      body: Container(
        // Wallpaper Chat
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/chat_wallpaper.jpg'),
            fit: BoxFit.cover,
            opacity: 0.5, // Atur transparansi wallpaper (0.0 - 1.0)
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                itemCount: _chats.length,
                itemBuilder: (context, index) {
                  final chat = _chats[index];

                  return Align(
                    alignment: chat.isMe
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: MessageBubble(chat: chat),
                  );
                },
              ),
            ),

            // Input Area
            ChatInputField(
              onSubmit: (message) {
                send(message);
              },
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
