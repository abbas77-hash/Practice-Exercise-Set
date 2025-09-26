import 'dart:io';

void main() {
  print("=== Text Analyzer ===");
  stdout.write("Enter text: ");
  String input = stdin.readLineSync() ?? "";

  int charCount = input.length;

  List<String> words = input
      .toLowerCase()
      .split(RegExp(r'\s+'))
      .where((word) => word.isNotEmpty)
      .toList();
  int wordCount = words.length;

  int sentenceCount = RegExp(r'[.!?]').allMatches(input).length;
  if (sentenceCount == 0 && input.isNotEmpty) {
    sentenceCount = 1;
  }

  Map<String, int> wordFreq = {};
  for (var word in words) {
    word = word.replaceAll(RegExp(r'[^\w]'), '');
    if (word.isNotEmpty) {
      wordFreq[word] = (wordFreq[word] ?? 0) + 1;
    }
  }

  String mostFreqWord = "";
  int maxFreq = 0;
  wordFreq.forEach((word, count) {
    if (count > maxFreq) {
      mostFreqWord = word;
      maxFreq = count;
    }
  });

  int vowels = 0, consonants = 0;
  for (var ch in input.toLowerCase().runes) {
    String char = String.fromCharCode(ch);
    if (RegExp(r'[aeiou]').hasMatch(char)) {
      vowels++;
    } else if (RegExp(r'[a-z]').hasMatch(char)) {
      consonants++;
    }
  }

  int uniqueWords = wordFreq.keys.length;

  print("\nAnalysis Results:");
  print("Characters: $charCount (including spaces)");
  print("Words: $wordCount");
  print("Sentences: $sentenceCount");
  print('Most frequent word: "$mostFreqWord" (appears $maxFreq times)');
  print("Vowels: $vowels, Consonants: $consonants");
  print("Unique words: $uniqueWords");
}
