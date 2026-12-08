import 'package:material_ui/material_ui.dart';
import 'package:number_generator_game/pages/number_generator_screen.dart';

class NumberGeneratorApp extends StatelessWidget {
  const NumberGeneratorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Number Generator',
      debugShowCheckedModeBanner: false,

      home: NumberGeneratorPage(),
    );
  }
}
