import 'dart:io';

void main() {
  int totalCalories = 0;

  print("=== Calories Calculator ===");

  stdout.write("How many meals did you eat today? ");
  
  int? meals = int.tryParse(stdin.readLineSync()!);
  
  if (meals == null) {
    print("Please enter a valid number");
    return;
  }

  // Check meals limit
  if (meals < 1 || meals > 10) {
    print("Please enter a number between 1 and 10");
    return;
  }

  for (int i = 1; i <= meals; i++) {
    stdout.write("Enter calories for meal $i: ");
    
    int? calories = int.tryParse(stdin.readLineSync()!);
    
    if (calories == null) {
      print("Please enter a valid number for meal $i");
      return;
    }

    totalCalories += calories;
  }

  print("\nTotal Calories = $totalCalories");

  if (totalCalories < 2000) {
    print('Warning! You are under the healthy range');
  } else if (totalCalories > 2500) {
    print('Warning! You exceeded the healthy range');
  } else {
    print('Great! Your calories are within the healthy range');
  }
}