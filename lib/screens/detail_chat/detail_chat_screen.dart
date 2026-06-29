import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:waclone/widgets/chat_input_field.dart';
import 'package:waclone/widgets/message_bubble.dart';
import '../../utils/color.dart';
import 'detail_chat_provider.dart';

class DetailChatScreen extends StatefulWidget {
  const DetailChatScreen({super.key, required this.chatID});

  final double chatID;

  @override
  State<DetailChatScreen> createState() => _DetailChatScreenState();
}

class _DetailChatScreenState extends State<DetailChatScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DetailChatProvider>().loadMessages(widget.chatID);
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
              backgroundImage: const NetworkImage(
                'https://api.dicebear.com/7.x/personas/png?seed=3232',
              ),
            ),
            Consumer<DetailChatProvider>(
              builder: (context, provider, child) {
                return Text(provider.contactName);
              },
            ),
          ],
        ),
        centerTitle: false,
        leadingWidth: 25,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.video_call_outlined),
          ),
          IconButton(onPressed: () {}, icon: const Icon(Icons.call_outlined)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
        ],
      ),
      // Body
      body: Container(
        color: const Color(0xFFEFE7DE),
        child: const _MessageList(),
      ),
    );
  }
}

class _MessageList extends StatelessWidget {
  const _MessageList({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DetailChatProvider>();

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            controller: provider.scrollController,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            itemCount: provider.chats.length,
            itemBuilder: (context, index) {
              final chat = provider.chats[index];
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
            provider.send(message);
          },
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}
