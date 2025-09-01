sealed class GalleryEvent {
  const GalleryEvent();
}

class LikeImage extends GalleryEvent {
  final String eventId;
  final String image;

  LikeImage({required this.eventId, required this.image});
}

class UnikeImage extends GalleryEvent {
  final String eventId;
  final String image;

  UnikeImage({required this.eventId, required this.image});
}
