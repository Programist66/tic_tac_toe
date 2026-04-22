import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tic_tac_toe/Data/Service/tcp_game_service.dart';
import 'package:tic_tac_toe/Domain/Models/game_message.dart';
import 'package:tic_tac_toe/Domain/Models/message_types.dart';
import 'package:tic_tac_toe/Presentation/BloC/Events/game_event.dart';
import 'package:tic_tac_toe/Presentation/BloC/States/game_state.dart';

class GameBloc extends Bloc<GameEvent, GameState> {
  final TcpGameService _service;

  GameBloc(this._service) : super(const GameState()) {
    on<ConnectEvent>((event, emit) async {
      emit(const GameState(isConnecting: true));
      try {
        await _service.connect(event.host, event.port, event.name);
        _service.gameStateStream.listen((s) => add(UpdateStateEvent(s)));
      } catch (e) {
        emit(GameState(error: e.toString()));
      }
    });

    on<UpdateStateEvent>((event, emit) => emit(GameState(data: event.state)));

    on<MoveEvent>((event, emit) {
      _service.send(GameMessage(type: MessageTypes.move, payload: {'X': event.x, 'Y': event.y}));
    });

    on<SendChatEvent>((event, emit) {
      _service.send(GameMessage(type: MessageTypes.chat, payload: {'Text': event.text}));
    });
  }
}