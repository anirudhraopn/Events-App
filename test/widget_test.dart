// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:event_gallery/bloc/gallery/gallery_bloc.dart';
import 'package:event_gallery/dummy_data/dummy_data.dart';
import 'package:event_gallery/screens/events_gallery/photo_screen.dart';
import 'package:event_gallery/services/locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUpAll(() {
    setupLocators();
  });
  testWidgets('Like Test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [BlocProvider(create: (context) => GalleryBloc())],
        child: MaterialApp(
          home: const PhotoScreen(
            eventId: '1',
            imagesList: [...DummyData.eventImageUrls],
            index: 2,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(InteractiveViewer), findsOne);
    expect(find.byIcon(Icons.thumb_up_outlined), findsOne);
    await tester.tap(find.byIcon(Icons.thumb_up_outlined));
    await tester.pump();
    expect(find.byIcon(Icons.thumb_up), findsOne);
    await tester.tap(find.byIcon(Icons.thumb_up));
    await tester.pump();
    expect(find.byIcon(Icons.thumb_up_outlined), findsOne);
  });
}
