import 'package:flutter/material.dart';
import 'package:tic_tac_toe/Domain/DI/injection_container.dart' as di;
import 'package:tic_tac_toe/Presentation/Screens/connection_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const TicTacToeApp());
}

class TicTacToeApp extends StatelessWidget {
  const TicTacToeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TicTacToe 25x25',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ConnectionScreen(),
    );
  }
}
