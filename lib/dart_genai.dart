import 'package:dartantic_interface/dartantic_interface.dart';

int calculate() {
  return 6 * 7;
}

List<ChatMessage> addMessageToHistory(String message, List<ChatMessage> history) {
  final newMessage = ChatMessage.user(message);
  return [...history, newMessage];
}