import 'package:event_gallery/config/config.dart';

class Event {
  final String id;
  final String name;
  final String imageUrl;
  bool isLiked = false;

  Event({required this.id, required this.name, required this.imageUrl});

  factory Event.fromMap(StringMap map) {
    return Event(id: map['id'], name: map['name'], imageUrl: map['images']);
  }
}
