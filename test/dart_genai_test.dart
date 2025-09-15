import 'package:dart_genai/dart_genai.dart';
import 'package:dartantic_interface/dartantic_interface.dart';
import 'package:test/test.dart';

void main() {
  test('calculate', () {
    expect(calculate(), 42);
  });

  test('addMessageToHistory', () {
    final history = [ChatMessage.system('You are a helpful assistant.')];
    const message = 'Hello, world!';

    final newHistory = addMessageToHistory(message, history);

    expect(newHistory.length, 2);
    expect(newHistory.last.role, ChatMessageRole.user);
    expect(newHistory.last.text, message);
  });
}
