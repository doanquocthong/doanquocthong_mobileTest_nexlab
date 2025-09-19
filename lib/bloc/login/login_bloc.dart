import 'package:doanquocthong_mobiletest_nexlab/bloc/login/login_event.dart';
import 'package:doanquocthong_mobiletest_nexlab/bloc/login/login_state.dart';
import 'package:doanquocthong_mobiletest_nexlab/data/api_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final ApiService api;

  LoginBloc(this.api) : super(const LoginState()) {
    on<LoginSubmitted>((event, emit) async {
      emit(state.copyWith(status: LoginStatus.loading));
      try {
        final ok = await api.login(event.email, event.password);
        if(ok) {
          emit(state.copyWith(status: LoginStatus.success));
        } else {
          emit(state.copyWith(
            status: LoginStatus.failure, error: 'Sai email hoặc mật khẩu'
          ));
        }
      } catch (e) {
        emit(state.copyWith(status: LoginStatus.failure, error: e.toString()));
      }
    });
  }
}