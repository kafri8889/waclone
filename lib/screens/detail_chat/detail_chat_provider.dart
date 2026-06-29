import 'dart:math';
import 'package:flutter/material.dart';
import '../../data/enum/message_status.dart';
import '../../data/local_chat_data_provider.dart';
import '../../data/model/chat.dart';

class DetailChatProvider extends ChangeNotifier {
  String _contactName = "";
  final List<Chat> _chats = [];
  final ScrollController _scrollController = ScrollController();

  String get contactName => _contactName;
  List<Chat> get chats => _chats;
  ScrollController get scrollController => _scrollController;

  void loadMessages(double chatID) {
    final chatList = LocalChatDataProvider.messages.where(
      (chat) => chat.chatID == chatID,
    );
    if (chatList.isNotEmpty) {
      _contactName = chatList.first.name;
    }
    _chats.clear();
    _chats.addAll(chatList);
    notifyListeners();
  }

  void send(String message) {
    final chatToSend = Chat(
      id: Random().nextDouble(),
      chatID: double.maxFinite, // Should ideally be dynamic, keeping as is
      name: _contactName,
      message: message,
      timeInMillis: DateTime.now().millisecondsSinceEpoch,
      isMe: true,
      status: MessageStatus.read,
    );

    Future.delayed(const Duration(seconds: 2), () {
      final targetChat = Chat(
        id: Random().nextDouble(),
        chatID: double.maxFinite,
        name: _contactName,
        message: "{Placeholder balasan chat}",
        timeInMillis: DateTime.now().millisecondsSinceEpoch,
        isMe: false,
        status: MessageStatus.read,
      );
      _chats.add(targetChat);
      notifyListeners();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scrollController.hasClients) {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 500),
            curve: Curves.fastOutSlowIn,
          );
        }
      });
    });

    _chats.add(chatToSend);

    notifyListeners();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 500),
          curve: Curves.fastOutSlowIn,
        );
      }
    });
  }
}
