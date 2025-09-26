import 'dart:io';
import 'dart:math';

void main() {
  final Random rng = Random();
  print('=== Number Guessing Game ===');

  bool playAgain = true;
  do {
    final int target = rng.nextInt(100) + 1; 
    int attempts = 0;

    print("\nI'm thinking of a number between 1 - 100");
    while (true) {
      stdout.write('Guess: ');
      String? line = stdin.readLineSync();

      if (line == null) {
        print('\nNo input detected. Exiting game.');
        return;
      }

      line = line.trim();
      if (line.isEmpty) {
        print('Please enter a number.');
        continue; 
      }

      int? guess = int.tryParse(line);

      if (guess == null) {
        print('Invalid input. Enter an integer between 1 and 100.');
        continue;
      }

      if (guess < 1 || guess > 100) {
        print('Out of range. Please guess a number between 1 and 100.');
        continue;
      }

      attempts++; 

      if (guess > target) {
        print('Too high! Try again.');
      } else if (guess < target) {
        print('Too low! Try again.');
      } else {
        print('Correct! You got it in $attempts ${attempts == 1 ? "attempt" : "attempts"}.');

        stdout.write('Well done');
        for (int i = 0; i < 3; i++) {
          stdout.write('.'); 
          sleep(Duration(milliseconds: 200)); 
        }
        print('\n');
        break; 
      }
    }
    while (true) {
      stdout.write('Play again? (y/n): ');
      String? resp = stdin.readLineSync();
      if (resp == null) {
        playAgain = false;
        break;
      }
      resp = resp.trim().toLowerCase();
      if (resp.isEmpty) {
        print('Please enter y or n.');
        continue;
      }

      switch (resp[0]) {
        case 'y':
          playAgain = true;
          break;
        case 'n':
          playAgain = false;
          break;
        default:
          print('Please enter y (yes) or n (no).');
          continue; 
      }
      break;
    }
  } while (playAgain);

  print('Thanks for playing!');
}
