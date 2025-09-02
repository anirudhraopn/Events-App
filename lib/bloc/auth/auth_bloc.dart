import 'package:event_gallery/bloc/auth/auth_events.dart';
import 'package:event_gallery/bloc/auth/auth_states.dart';
import 'package:event_gallery/utils/app_error_handler.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthBloc extends Bloc<AuthEvents, AuthStates> {
  AuthBloc([super.initialState = const Initial()]) {
    on<GoogleSignIn>((event, emit) async {
      await _googleSignIn(event, emit);
    });
  }

  Future<void> _googleSignIn(
    GoogleSignIn event,
    Emitter<AuthStates> emit,
  ) async {
    try {
      emit(Loading());
      await Future.delayed(Durations.extralong4);
      if (emit.isDone) return;
      emit(GoogleAuthSuccess());
    } catch (e, s) {
      AppErrorHandler.onError(e, s, '_googleSignIn');
      emit(GoogleAuthFailure());
      emit(Initial());
    }
  }
}
