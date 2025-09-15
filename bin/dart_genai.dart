import 'dart:io';

import 'package:dartantic_ai/dartantic_ai.dart';
import 'package:dartantic_interface/dartantic_interface.dart' show ChatMessage;

void main(List<String> arguments) async {
  final agent = Agent('openai');
  final history = [
    ChatMessage.system('You are a helpful assistant, answer in concise.'),
  ];

  while (true) {
    stdout.write('You: ');
    final userInput = stdin.readLineSync();

    if (userInput == null || userInput.toLowerCase() == '/exit') {
      print('Exiting chat.');
      break;
    }

    final res = agent.sendStream(userInput, history: history);

    stdout.write('AI: ');
    await for (final data in res) {
      stdout.write(data.output);
    }
    print('\n');
  }
}
