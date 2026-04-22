import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tic_tac_toe/Presentation/BloC/BloC/game_bloc.dart';
import 'package:tic_tac_toe/Presentation/BloC/Events/game_event.dart';

class BoardWidget extends StatelessWidget {
  final List<dynamic> board;
  const BoardWidget({super.key, required this.board});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double boardSize = constraints.maxWidth < constraints.maxHeight 
            ? constraints.maxWidth 
            : constraints.maxHeight;
        
        double cellSize = boardSize / 25;

        return Center(
          child: SizedBox(
            width: boardSize,
            height: boardSize,
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(), 
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 25,
              ),
              itemCount: 625,
              itemBuilder: (ctx, i) {
                int x = i % 25, y = i ~/ 25;
                int val = board[y][x];
                return GestureDetector(
                  onTap: () => context.read<GameBloc>().add(MoveEvent(x, y)),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(width: 0.1, color: Colors.black54),
                      color: Colors.white,
                    ),
                    child: Center(
                      child: Text(
                        val == 1 ? 'X' : (val == 2 ? 'O' : ''),
                        style: TextStyle(
                          fontSize: cellSize * 0.6,
                          fontWeight: FontWeight.bold,
                          color: val == 1 ? Colors.red : Colors.blue,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}