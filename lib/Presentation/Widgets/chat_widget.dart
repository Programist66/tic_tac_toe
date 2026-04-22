import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tic_tac_toe/Presentation/BloC/BloC/game_bloc.dart';
import 'package:tic_tac_toe/Presentation/BloC/Events/game_event.dart';

class ChatWidget extends StatelessWidget {
  final List<String> history;
  final _controller = TextEditingController();

  ChatWidget({super.key, required this.history});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      color: Colors.grey[200],
      child: Column(
        children: [
          Expanded(
            child: ListView(children: history.map((e) => Text(e)).toList()),
          ),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  onSubmitted: (value) => _send(context),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.send),
                onPressed: () {
                  _send(context);
                  _controller.clear();
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _send(BuildContext context) {
    context.read<GameBloc>().add(SendChatEvent(_controller.text));
  }
}
