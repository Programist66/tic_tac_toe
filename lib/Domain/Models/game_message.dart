class GameMessage {
  final String type;
  final dynamic payload;
  GameMessage({required this.type, this.payload});

  Map<String, dynamic> toJson() => {'type': type, 'payload': payload};
}