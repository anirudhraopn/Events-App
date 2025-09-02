import 'package:event_gallery/dummy_data/dummy_data.dart';
import 'package:event_gallery/models/event.dart';
import 'package:event_gallery/screens/events_gallery/photo_screen.dart';
import 'package:event_gallery/utils/my_navigator.dart';
import 'package:flutter/material.dart';

class EventsGallery extends StatelessWidget {
  const EventsGallery({super.key, required this.event});
  final Event event;

  @override
  Widget build(BuildContext context) {
    final images = DummyData.eventImageUrls;
    return Scaffold(
      appBar: AppBar(title: Text(event.name)),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 50,
          childAspectRatio: 1,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
        ),
        itemCount: images.length,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              MyNavigator.push(
                context,
                PhotoScreen(
                  imagesList: images,
                  index: index,
                  eventId: event.id,
                ),
              );
            },
            child: GridTile(child: Image.network(images[index])),
          );
        },
      ),
    );
  }
}
