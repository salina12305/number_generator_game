import 'package:material_ui/material_ui.dart';

class ResultSection extends StatelessWidget {
  final int correctCount;
  final int incorrectCount;
  final String roundFeedback;
  final bool? lastRoundWon;
  final bool isGameOver;
  final String finalOutcomeLabel;

  const ResultSection({
    super.key,
    required this.correctCount,
    required this.incorrectCount,
    required this.roundFeedback,
    required this.lastRoundWon,
    required this.isGameOver,
    required this.finalOutcomeLabel,
  });

  @override
  Widget build(BuildContext context) {
    Color feedbackColor = lastRoundWon == true ? Colors.green : Colors.red;

    Color finalOutcomeColor;

    if (correctCount > incorrectCount) {
      finalOutcomeColor = Colors.green;
    } else if (correctCount < incorrectCount) {
      finalOutcomeColor = Colors.red;
    } else {
      finalOutcomeColor = Colors.orange;
    }

    return Column(
      children: [
        SizedBox(
          height: 24,

          child: roundFeedback.isNotEmpty
              ? Text(
                  roundFeedback,
                  textAlign: TextAlign.center,

                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: feedbackColor,
                  ),
                )
              : null,
        ),

        const SizedBox(height: 12),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),

          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade300),
          ),

          child: Column(
            children: [
              const Text(
                'Result',

                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 12),

              Text(
                'Correct : $correctCount',

                style: const TextStyle(fontSize: 18),
              ),

              const SizedBox(height: 6),

              Text(
                'Incorrect : $incorrectCount',

                style: const TextStyle(fontSize: 18),
              ),

              if (isGameOver) ...[
                const SizedBox(height: 16),

                Text(
                  finalOutcomeLabel,

                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: finalOutcomeColor,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
