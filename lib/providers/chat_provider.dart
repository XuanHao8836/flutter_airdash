import 'package:flutter_riverpod/flutter_riverpod.dart';

final messagesProvider =
    StateNotifierProvider<ChatNotifier, List<String>>((ref) {
  return ChatNotifier();
});

class ChatNotifier extends StateNotifier<List<String>> {
  ChatNotifier() : super([]);

  void addMessage(String msg) {
    state = [...state, msg];
  }
}
