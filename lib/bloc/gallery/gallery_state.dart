sealed class GalleryState {
  const GalleryState();
}

class ImagesReady extends GalleryState {
  final List<String> images;

  const ImagesReady({required this.images});
}

class LikeSuccessful extends GalleryState {
  final List<String> likedImages;

  LikeSuccessful({required this.likedImages});
}

class UnlikeSuccessful extends GalleryState {
  final List<String> likedImages;

  UnlikeSuccessful({required this.likedImages});
}
