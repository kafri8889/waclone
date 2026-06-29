import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:waclone/screens/chat/chat_provider.dart';
import 'package:waclone/screens/detail_chat/detail_chat_screen.dart';
import 'package:waclone/utils/color.dart';
import 'package:waclone/utils/time.dart';
import '../../data/enum/message_status.dart';
import '../../data/model/chat.dart';
import '../../data/local_chat_data_provider.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar
      appBar: AppBar(
        title: const Text(
          'WhatsApp',
          style: TextStyle(fontWeight: FontWeight.w600, color: Colors.green),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.camera_alt_outlined),
          ),
          IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
        ],
        // Bottom AppBar
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(100),
          child: Column(
            children: [
              // Search Bar
              Container(
                height: 45,
                margin: const EdgeInsets.symmetric(
                  horizontal: 14,
                ).copyWith(bottom: 8),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: AppColors.lightGray,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  spacing: 9,
                  children: [
                    const Icon(Icons.search, color: Colors.black54),
                    Expanded(
                      child: TextField(
                        decoration: const InputDecoration(
                          hintText: 'Ask Meta AI or Search',
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Chat Filters
              Consumer<ChatProvider>(
                builder: (_, provider, child) {
                  return SizedBox(
                    height: 45,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 6,
                      ),
                      itemCount: provider.filters.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final filter = provider.filters[index];
                        final isSelected = provider.selectedFilter == filter;

                        return GestureDetector(
                          onTap: () {
                            provider.setFilter(filter);
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? Colors.green.shade100
                                  : AppColors.lightGray,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: isSelected
                                    ? Colors.green
                                    : Colors.transparent,
                                width: 1.5,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                filter,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: isSelected
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                  color: isSelected
                                      ? Colors.green
                                      : Colors.black54,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      // Body
      body: const _ChatList(),
      // FloatingActionButton
      floatingActionButton: Column(
        spacing: 20,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton.small(
            heroTag: '1',
            backgroundColor: AppColors.backgroundColor,
            onPressed: () {},
            child: Image.network(
              height: 30,
              width: 30,
              'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3b/Meta_AI_Logo_%28Ring_Only%29.png/120px-Meta_AI_Logo_%28Ring_Only%29.png',
            ),
          ),
          FloatingActionButton(
            heroTag: '2',
            onPressed: () {},
            child: const Icon(Icons.message),
          ),
        ],
      ),
    );
  }
}

class _ChatList extends StatelessWidget {
  const _ChatList({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ChatProvider>();

    return ListView.builder(
      itemCount: provider.chats.length,
      itemBuilder: (context, index) {
        final chat = provider.chats[index];
        return ListTile(
          // title
          title: Text(
            chat.name,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          // subTitle
          subtitle: Builder(
            builder: (ctx) {
              // Kalo pengirimnya kita, ubah layoutnya, kasih status pengiriman
              if (chat.isMe) {
                return Row(
                  children: [
                    switch (chat.status) {
                      MessageStatus.pending => const Icon(
                        Icons.access_time_rounded,
                        size: 16,
                        color: Colors.grey,
                      ),
                      MessageStatus.sent => const Icon(
                        Icons.done,
                        size: 16,
                        color: Colors.grey,
                      ),
                      MessageStatus.delivered => const Icon(
                        Icons.done_all,
                        size: 16,
                        color: Colors.grey,
                      ),
                      MessageStatus.read => const Icon(
                        Icons.done_all,
                        size: 16,
                        color: Colors.blue,
                      ),
                    },
                    const SizedBox(width: 4),
                    Text(chat.message),
                  ],
                );
              }
              return Text(chat.message);
            },
          ),
          // leading
          leading: CircleAvatar(
            backgroundImage: NetworkImage(
              'https://api.dicebear.com/7.x/personas/png?seed=$index',
            ),
          ),
          // trailing
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(formatTime(chat.timeInMillis)),
              Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: chat.isMe || chat.status == MessageStatus.read
                      ? Colors.transparent
                      : Colors.green,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
          // onTap
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailChatScreen(chatID: chat.chatID),
              ),
            );
          },
        );
      },
    );
  }
}
