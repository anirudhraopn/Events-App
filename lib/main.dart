import 'package:event_gallery/bloc/auth/auth_bloc.dart';
import 'package:event_gallery/bloc/events/events_bloc.dart';
import 'package:event_gallery/bloc/gallery/gallery_bloc.dart';
import 'package:event_gallery/screens/auth/auth_screen.dart';
import 'package:event_gallery/services/locator.dart';
import 'package:event_gallery/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupLocators();
  runApp(const MyApp());
}

final navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthBloc()),
        BlocProvider(create: (context) => locator<EventsBloc>()),
        BlocProvider(create: (context) => locator<GalleryBloc>()),
      ],
      child: MaterialApp(
        title: 'Event Gallery',
        debugShowCheckedModeBanner: false,
        navigatorKey: navigatorKey,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.primary,
            brightness: Brightness.dark,
          ),
          scaffoldBackgroundColor: AppColors.background,
          bottomNavigationBarTheme: BottomNavigationBarThemeData(
            backgroundColor: AppColors.secondaryBackground,
          ),
          cardColor: AppColors.secondaryBackground,
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.background,
              padding: const EdgeInsets.all(16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(8),
              ),
            ),
          ),
          brightness: Brightness.dark,
          appBarTheme: AppBarTheme(centerTitle: true),
        ),
        home: AuthScreen(),
      ),
    );
  }
}
