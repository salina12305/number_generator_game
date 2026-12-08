import 'package:material_ui/material_ui.dart';
import 'package:number_generator_game/models/number_generator_model.dart';
import 'package:number_generator_game/widget/number_button_widget.dart';
import 'package:number_generator_game/widget/result_widget.dart';

class NumberGeneratorPage extends StatefulWidget {
  const NumberGeneratorPage({super.key});

  @override
  State<NumberGeneratorPage> createState() {
    return NumberGeneratorPageState();
  }
}

class NumberGeneratorPageState extends State<NumberGeneratorPage> {
  NumberGeneratorLogic game = NumberGeneratorLogic();

  void selectNumber(int number) {
    setState(() {
      game.selectNumber(number);
    });
  }

  void playAgain() {
    setState(() {
      game.reset();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Number Generator'), centerTitle: true),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              game.isGameOver
                  ? 'Game Over (10 / 10 rounds)'
                  : 'Round ${game.currentRound} of 10',

              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // const Text(
            //   'Pick the greatest number between the following two',
            //   textAlign: TextAlign.center,
            //   style: TextStyle(fontSize: 16),
            // ),
            const SizedBox(height: 24),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                NumberButton(
                  number: game.firstNumber,
                  onPressed: game.isGameOver
                      ? null
                      : () => selectNumber(game.firstNumber),
                ),

                NumberButton(
                  number: game.secondNumber,
                  onPressed: game.isGameOver
                      ? null
                      : () => selectNumber(game.secondNumber),
                ),
              ],
            ),

            const SizedBox(height: 24),

            ResultSection(
              correctCount: game.correctCount,
              incorrectCount: game.incorrectCount,
              roundFeedback: game.feedbackMessage,
              lastRoundWon: null,
              isGameOver: game.isGameOver,
              finalOutcomeLabel: game.isGameOver ? game.finalResultMessage : '',
            ),

            const SizedBox(height: 20),

            if (game.isGameOver)
              ElevatedButton(
                onPressed: playAgain,
                child: const Text('Play Again'),
              ),
          ],
        ),
      ),
    );
  }
}
