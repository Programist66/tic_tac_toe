import 'package:equatable/equatable.dart';

class GameState extends Equatable {
  final Map<String, dynamic>? data;
  final bool isConnecting;
  final String? error;

  const GameState({this.data, this.isConnecting = false, this.error});

  @override
  List<Object?> get props => [data, isConnecting, error];
}