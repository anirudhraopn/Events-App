import 'package:event_gallery/bloc/events/events_bloc.dart';
import 'package:event_gallery/bloc/events/events_event.dart';
import 'package:event_gallery/screens/home/account_screen.dart';
import 'package:event_gallery/screens/home/home_screen.dart';
import 'package:event_gallery/utils/custom_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeBnb extends StatefulWidget {
  const HomeBnb({super.key});

  @override
  State<HomeBnb> createState() => _HomeBnbState();
}

class _HomeBnbState extends State<HomeBnb> {
  final ValueNotifier<int> bnbIndex = ValueNotifier(0);

  final pages = [buildRoute(0, HomeScreen()), buildRoute(1, AccountScreen())];

  static final navigatorKeys = [
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
  ];

  static buildRoute(int index, Widget rootWidget) {
    return Navigator(
      key: navigatorKeys[index],
      onGenerateRoute: (settings) =>
          MaterialPageRoute(builder: (context) => rootWidget),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    context.read<EventsBloc>().add(FetchEvent());
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: bnbIndex,
      builder: (context, index, _) => Scaffold(
        body: pages[index],
        bottomNavigationBar: BottomNavigationBar(
          onTap: (value) {
            bnbIndex.value = value;
          },
          currentIndex: index,
          items: [
            BottomNavigationBarItem(
              icon: Icon(CustomIcons.event),
              label: 'EVENTS',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'ACCOUNT'),
          ],
        ),
      ),
    );
  }
}
