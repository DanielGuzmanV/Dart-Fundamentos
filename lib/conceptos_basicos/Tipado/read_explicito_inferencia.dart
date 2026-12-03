import 'dart:io';

void main() {
  // 1. Tipado explícito para almacenar cardinales y ordinales en inglés
  final Map<int, String> cardinalNames = {
    1: 'one',
    2: 'two',
    3: 'three',
    4: 'four',
    5: 'five',
  };

  final Map<int, String> ordinalNames = {
    1: '1st (first)',
    2: '2nd (second)',
    3: '3rd (third)',
    4: '4th (fourth)',
    5: '5th (fifth)',
  };

  print('=== THURSDAY PRACTICE: NUMBERS & HOUSE OBJECTS ===');
  stdout.write('Enter a number between 1 and 5: ');

  // Read input from terminal using dart:io
  final String? inputRaw = stdin.readLineSync();

  // Strongly-typed conversion from String to int
  final int? selectedNumber = int.tryParse(inputRaw ?? '');

  if (selectedNumber == null || selectedNumber < 1 || selectedNumber > 5) {
    print('Invalid input. Please enter a valid integer between 1 and 5.');
    return;
  }

  // Retrieving strictly-typed results based on cardinal (quantity) and ordinal (position)
  final String cardinalWord = cardinalNames[selectedNumber]!;
  final String ordinalWord = ordinalNames[selectedNumber]!;

  print('\n--- RESULTS ---');
  print('Cardinal (Quantity) : $selectedNumber -> $cardinalWord kitchen chairs');
  print('Ordinal (Position)  : Index $selectedNumber -> The $ordinalWord object in the dining room');
}