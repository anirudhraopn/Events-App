import 'package:event_gallery/bloc/auth/auth_bloc.dart';
import 'package:event_gallery/bloc/auth/auth_events.dart';
import 'package:event_gallery/bloc/auth/auth_states.dart';
import 'package:event_gallery/screens/home/home_bnb.dart';
import 'package:event_gallery/utils/app_images.dart';
import 'package:event_gallery/utils/my_navigator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  showSnackBar(BuildContext context, String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<AuthBloc, AuthStates>(
        listener: (context, state) {
          if (state is GoogleAuthSuccess) {
            showSnackBar(context, 'Welcome!');
            MyNavigator.push(context, HomeBnb());
          }
          if (state is GoogleAuthFailure) {
            showSnackBar(context, 'Google sign in failed!');
          }
        },
        child: BlocBuilder<AuthBloc, AuthStates>(
          buildWhen: (previous, current) =>
              [Loading, Initial].contains(current.runtimeType),
          builder: (context, state) {
            if (state is Loading) {
              return Center(child: CircularProgressIndicator.adaptive());
            }

            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    icon: Image.asset(AppImages.googleLogo),
                    onPressed: () {
                      context.read<AuthBloc>().add(GoogleSignIn());
                    },
                    label: Text('Continue with Google'),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
