import 'package:get_it/get_it.dart';
import 'package:tic_tac_toe/Data/Service/tcp_game_service.dart';
import 'package:tic_tac_toe/Presentation/BloC/BloC/game_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerLazySingleton<TcpGameService>(() => TcpGameService());

  sl.registerFactory(() => GameBloc(sl<TcpGameService>()));
}