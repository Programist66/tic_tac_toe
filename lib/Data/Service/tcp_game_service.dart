import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:tic_tac_toe/Domain/Models/game_message.dart';
import 'package:tic_tac_toe/Domain/Models/message_types.dart';

class TcpGameService {
  Socket? _socket;
  final _stateController = StreamController<Map<String, dynamic>>.broadcast();

  Stream<Map<String, dynamic>> get gameStateStream => _stateController.stream;

  Future<void> connect(String host, int port, String name) async {
    _socket = await Socket.connect(host, port);
    
    _socket!.listen((data) {
      final rawStrings = utf8.decode(data).split('\n');
      for (var str in rawStrings) {
        if (str.trim().isEmpty) continue;
        try {
          final json = jsonDecode(str);
          if (json['type'] == MessageTypes.update) {
            _stateController.add(json['payload']);
          }
        } catch (e) {
          log("Ошибка парсинга: $e");
        }
      }
    }, onDone: () => _socket?.destroy());

    send(GameMessage(type: MessageTypes.join, payload: {'Name': name}));
  }

  void send(GameMessage message) {
    _socket?.write('${jsonEncode(message.toJson())}\n');
  }

  void dispose() {
    _socket?.destroy();
    _stateController.close();
  }
}