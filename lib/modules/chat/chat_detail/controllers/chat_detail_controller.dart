import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/data/services/mock_data_service.dart';

class ChatDetailController extends GetxController {
  final mockService = Get.find<MockDataService>();
  final String chatId;

  final chat = Rxn<MockChat>();
  final textController = TextEditingController();
  final scrollController = ScrollController();

  ChatDetailController(this.chatId);

  @override
  void onInit() {
    super.onInit();
    chat.value = mockService.chats.firstWhereOrNull((c) => c.id == chatId);

    // Mark messages as read
    if (chat.value != null) {
      _markAsRead();
    }
  }

  void _markAsRead() {
    // In a real app, this would update the backend
    // For mock, just update local state
    final updatedMessages = chat.value!.messages.map((m) {
      if (!m.isRead && m.senderId != 'user_123') {
        // Assuming 'user_123' is current user
        return MockMessage(
          id: m.id,
          senderId: m.senderId,
          text: m.text,
          timestamp: m.timestamp,
          isRead: true,
        );
      }
      return m;
    }).toList();

    // Update chat in mock service
    final updatedChat = MockChat(
      id: chat.value!.id,
      otherUserId: chat.value!.otherUserId,
      otherUserName: chat.value!.otherUserName,
      otherUserImage: chat.value!.otherUserImage,
      messages: updatedMessages,
    );

    final index = mockService.chats.indexWhere((c) => c.id == chatId);
    if (index != -1) {
      mockService.chats[index] = updatedChat;
      chat.value = updatedChat;
    }
  }

  void sendMessage() {
    final text = textController.text.trim();
    if (text.isEmpty || chat.value == null) return;

    final newMessage = MockMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      senderId: 'user_123', // Current User ID
      text: text,
      timestamp: DateTime.now(),
      isRead: false,
    );

    final updatedMessages = List<MockMessage>.from(chat.value!.messages)
      ..add(newMessage);

    final updatedChat = MockChat(
      id: chat.value!.id,
      otherUserId: chat.value!.otherUserId,
      otherUserName: chat.value!.otherUserName,
      otherUserImage: chat.value!.otherUserImage,
      messages: updatedMessages,
    );

    // Update Mock Service
    final index = mockService.chats.indexWhere((c) => c.id == chatId);
    if (index != -1) {
      mockService.chats[index] = updatedChat;
      chat.value = updatedChat; // Update local observable
    }

    textController.clear();
    // Scroll to bottom
    Future.delayed(const Duration(milliseconds: 100), () {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void onClose() {
    textController.dispose();
    scrollController.dispose();
    super.onClose();
  }
}
