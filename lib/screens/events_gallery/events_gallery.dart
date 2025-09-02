import 'package:event_gallery/dummy_data/dummy_data.dart';
import 'package:event_gallery/models/event.dart';
import 'package:event_gallery/screens/events_gallery/photo_screen.dart';
import 'package:event_gallery/utils/app_colors.dart';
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
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Scrollbar(
          child: GridView.builder(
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
                child: GridTile(
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(8),
                    ),
                    color: AppColors.secondaryBackground,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(images[index], fit: BoxFit.cover),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
