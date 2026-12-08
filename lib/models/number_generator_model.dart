import 'dart:math';

class NumberGeneratorLogic {
  static const int totalRounds = 10;
  static const int minNumber = 1;
  static const int maxNumber = 100;

  final Random _random = Random();

  int firstNumber = 0;
  int secondNumber = 0;
  int correctCount = 0;
  int incorrectCount = 0;
  int roundsPlayed = 0;
  String feedbackMessage = '';

  NumberGeneratorLogic() {
    generateNumbers();
  }

  int get currentRound => isGameOver ? totalRounds : roundsPlayed + 1;
  bool get isGameOver => roundsPlayed >= totalRounds;

  void generateNumbers() {
    firstNumber = _random.nextInt(maxNumber) + minNumber;
    do {
      secondNumber = _random.nextInt(maxNumber) + minNumber;
    } while (secondNumber == firstNumber);
  }

  void selectNumber(int selectedNumber) {
    if (isGameOver) return;

    final int otherNumber = selectedNumber == firstNumber
        ? secondNumber
        : firstNumber;

    if (selectedNumber > otherNumber) {
      correctCount++;
      feedbackMessage = 'Correct!';
    } else {
      incorrectCount++;
      feedbackMessage = 'Incorrect!';
    }

    roundsPlayed++;

    if (!isGameOver) {
      generateNumbers();
    }
  }

  String get finalResultMessage {
    if (!isGameOver) return feedbackMessage;

    if (correctCount > incorrectCount) {
      return 'You Won!';
    } else if (incorrectCount > correctCount) {
      return 'You Lose!';
    } else {
      return "It's a Draw!";
    }
  }

  void reset() {
    correctCount = 0;
    incorrectCount = 0;
    roundsPlayed = 0;
    feedbackMessage = '';
    generateNumbers();
  }
}
