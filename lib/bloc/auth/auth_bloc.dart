import 'package:event_gallery/bloc/auth/auth_events.dart';
import 'package:event_gallery/bloc/auth/auth_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthBloc extends Bloc<AuthEvents, AuthStates> {
  AuthBloc([super.initialState = const Initial()]) {
    on((event, emit) {
      switch (event) {
        case GoogleSignIn():
      }
    });
  }

  @override
  void onEvent(event) {
    super.onEvent(event);
  }

  Future<void> googleSignIn(AuthEvents event, Emitter<AuthStates> emit) async {
    try {
      emit(Loading());
      await Future.delayed(Durations.extralong4);
      emit(GoogleAuthSuccess());
    } catch (_, _) {
      emit(GoogleAuthFailure());
    }
  }
}
