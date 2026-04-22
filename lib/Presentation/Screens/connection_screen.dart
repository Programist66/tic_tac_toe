import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tic_tac_toe/Domain/DI/injection_container.dart';
import 'package:tic_tac_toe/Presentation/BloC/BloC/game_bloc.dart';
import 'package:tic_tac_toe/Presentation/BloC/Events/game_event.dart';
import 'package:tic_tac_toe/Presentation/Screens/game_screen.dart';

class ConnectionScreen extends StatefulWidget {
  const ConnectionScreen({super.key});
  @override
  State<ConnectionScreen> createState() => _ConnectionScreenState();
}

class _ConnectionScreenState extends State<ConnectionScreen> {
  final _ipController = TextEditingController(text: '127.0.0.1');
  final _nameController = TextEditingController(text: 'Player');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(controller: _ipController, decoration: const InputDecoration(labelText: 'IP Server')),
            TextField(controller: _nameController, decoration: const InputDecoration(labelText: 'Name')),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(
                  builder: (_) => BlocProvider(
                    create: (context) => sl<GameBloc>()..add(ConnectEvent(_ipController.text, 8888, _nameController.text)),
                    child: const GameScreen(),
                  ),
                ));
              }, 
              child: const Text('Connect')
            )
          ],
        ),
      ),
    );
  }
}