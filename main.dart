import 'dart:io';
import 'dart:math';

void main() {
  int choice = 0;
  int line = 1;

  while (choice != 6) {
    
    print("${line++} === Calculator Menu ===");
    print("${line++} 1. Addition 2. Subtraction");
    print("${line++} 3. Multiplication 4. Division");
    print("${line++} 5. Power 6. Exit");

    stdout.write("${line++} Choose option : ");
    choice = int.tryParse(stdin.readLineSync() ?? '') ?? -1;

    if (choice >= 1 && choice <= 5) {
      stdout.write("${line++} Enter two numbers : ");
      List<String> inputs = (stdin.readLineSync() ?? "").split(" ");
      if (inputs.length < 2) {
        print("Invalid input. Please enter two numbers.");
        continue;
      }
      double a = double.tryParse(inputs[0]) ?? 0;
      double b = double.tryParse(inputs[1]) ?? 0;

      double result;
      String expression;

      switch (choice) {
        case 1:
          result = a + b;
          expression = "$a + $b = $result";
          break;
        case 2:
          result = a - b;
          expression = "$a - $b = $result";
          break;
        case 3:
          result = a * b;
          expression = "$a * $b = $result";
          break;
        case 4:
          if (b == 0) {
            expression = "Error: Division by zero!";
          } else {
            result = a / b;
            expression = "$a / $b = $result";
          }
          break;
        case 5:
          result = pow(a, b).toDouble();
          expression = "$a ^ $b = $result";
          break;
        default:
          expression = "Invalid choice";
      }

      print("${line++} Result : $expression");
      print("${line++}\n");
      stdout.write("${line++} Press Enter to continue ...");
      stdin.readLineSync(); 
      print("");
    } else if (choice == 6) {
      print("Exiting program...");
    } else {
      print("Invalid choice. Try again.\n");
    }
  }
}
