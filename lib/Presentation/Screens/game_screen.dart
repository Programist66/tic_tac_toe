import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tic_tac_toe/Presentation/BloC/BloC/game_bloc.dart';
import 'package:tic_tac_toe/Presentation/BloC/States/game_state.dart';
import 'package:tic_tac_toe/Presentation/Widgets/board_widget.dart';
import 'package:tic_tac_toe/Presentation/Widgets/chat_widget.dart';
import 'package:tic_tac_toe/Presentation/Widgets/player_info.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Крестики-Нолики 25x25')),
      body: BlocConsumer<GameBloc, GameState>(
        listener: (context, state) {
          if (state.data != null) {
            String status = state.data!['Status'];
            if (status.startsWith('Win') || status == 'Draw') {
              _showEndGameDialog(context, status);
            }
          }
        },
        builder: (context, state) {
          if (state.data == null) {
            return const Center(child: CircularProgressIndicator());
          }

          bool isXTurn = state.data!['IsXTurn'] ?? true;
          String status = state.data!['Status'];

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    PlayerInfo(
                      name: state.data!['PlayerXName'],
                      symbol: 'X',
                      isActive: isXTurn && status == 'Playing',
                      color: Colors.red,
                    ),
                    const Text(
                      'VS',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    PlayerInfo(
                      name: state.data!['PlayerOName'],
                      symbol: 'O',
                      isActive: !isXTurn && status == 'Playing',
                      color: Colors.blue,
                    ),
                  ],
                ),
              ),
              Expanded(child: BoardWidget(board: state.data!['Board'])),
              ChatWidget(
                history: List<String>.from(state.data!['ChatHistory']),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showEndGameDialog(BuildContext context, String status) {
    String message = "";
    if (status == 'WinX') {
      message = "Победили Крестики!";
    } else if (status == 'WinO') {
      message = "Победили Нолики!";
    } else {
      message = "Ничья!";
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text("Игра окончена"),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.of(context).popUntil((route) => route.isFirst),
            child: const Text("В меню"),
          ),
        ],
      ),
    );
  }
}
