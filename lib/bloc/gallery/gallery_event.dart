sealed class GalleryEvent {
  const GalleryEvent();
}

class LikeImage extends GalleryEvent {
  final String eventId;
  final String image;

  LikeImage({required this.eventId, required this.image});
}

class UnlikeImage extends GalleryEvent {
  final String eventId;
  final String image;

  UnlikeImage({required this.eventId, required this.image});
}
