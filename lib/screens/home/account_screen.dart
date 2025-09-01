import 'package:event_gallery/main.dart';
import 'package:event_gallery/screens/auth/auth_screen.dart';
import 'package:event_gallery/utils/my_navigator.dart';
import 'package:flutter/material.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              ListTile(
                title: Text('Logout'),
                onTap: () {
                  MyNavigator.pushAndRemoveUntil(
                    navigatorKey.currentState!.context,
                    AuthScreen(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
