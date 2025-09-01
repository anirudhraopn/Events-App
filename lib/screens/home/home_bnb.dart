import 'package:event_gallery/screens/home/account_screen.dart';
import 'package:event_gallery/screens/home/home_screen.dart';
import 'package:event_gallery/utils/custom_icons.dart';
import 'package:flutter/material.dart';

class HomeBnb extends StatefulWidget {
  const HomeBnb({super.key});

  @override
  State<HomeBnb> createState() => _HomeBnbState();
}

class _HomeBnbState extends State<HomeBnb> {
  final ValueNotifier<int> bnbIndex = ValueNotifier(0);

  final pages = [HomeScreen(), AccountScreen()];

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
          items: [
            BottomNavigationBarItem(
              icon: Icon(CustomIcons.event),
              label: 'EVENTS',
            ),
          ],
        ),
      ),
    );
  }
}
