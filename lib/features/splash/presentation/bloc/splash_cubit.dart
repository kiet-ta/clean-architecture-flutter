import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

enum SplashStatus { initial, loading, completed }

class SplashState {
  final SplashStatus status;
  const SplashState(this.status);
}

@injectable
class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(const SplashState(SplashStatus.initial));

  void initSplash() async {
    emit(const SplashState(SplashStatus.loading));
    // Simulate loading configuration/checking authentication
    await Future.delayed(const Duration(seconds: 2));
    emit(const SplashState(SplashStatus.completed));
  }
}
