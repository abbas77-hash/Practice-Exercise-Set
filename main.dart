import 'dart:io';

void main() {
  List<int> numbers = [];
  int sum = 0;
  int? maxNum;
  int? minNum;
  int evenCount = 0;
  int oddCount = 0;

  print("Enter numbers (0 to stop):");

  while (true) {
    int? input = int.tryParse(stdin.readLineSync()!);

    if (input == null) {
      print("Invalid input, try again.");
      continue;
    }

    if (input == 0) break;

    numbers.add(input);
    sum += input;

    // Max and Min
    if (maxNum == null || input > maxNum) {
      maxNum = input;
    }
    if (minNum == null || input < minNum) {
      minNum = input;
    }

    // Even/Odd
    if (input % 2 == 0) {
      evenCount++;
    } else {
      oddCount++;
    }
  }

  int count = numbers.length;
  double average = count > 0 ? sum / count : 0;

  print("\nAnalysis Results:");
  print("Count       : $count numbers");
  print("Sum         : $sum");
  print("Average     : ${average.toStringAsFixed(1)}");
  print("Maximum     : $maxNum");
  print("Minimum     : $minNum");
  print("Even numbers: $evenCount");
  print("Odd numbers : $oddCount");
}
