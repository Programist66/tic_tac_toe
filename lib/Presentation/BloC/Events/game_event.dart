import 'package:equatable/equatable.dart';

abstract class GameEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class ConnectEvent extends GameEvent {
  final String host, name;
  final int port;
  ConnectEvent(this.host, this.port, this.name);
}

class MoveEvent extends GameEvent {
  final int x, y;
  MoveEvent(this.x, this.y);
}

class SendChatEvent extends GameEvent {
  final String text;
  SendChatEvent(this.text);
}

class UpdateStateEvent extends GameEvent {
  final Map<String, dynamic> state;
  UpdateStateEvent(this.state);
}