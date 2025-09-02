import 'dart:async';

import 'package:event_gallery/bloc/gallery/gallery_event.dart';
import 'package:event_gallery/bloc/gallery/gallery_state.dart';
import 'package:event_gallery/dummy_data/dummy_data.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GalleryBloc extends Bloc<GalleryEvent, GalleryState> {
  GalleryBloc([
    super.initialState = const ImagesReady(images: DummyData.eventImageUrls),
  ]) {
    on<LikeImage>(_likeImage);
    on<UnlikeImage>(_unlikeImage);
  }

  final List<String> _likedImages = [];

  String _getId(String eventId, String url) {
    return '$eventId=$url';
  }

  String _getUrl(String id) {
    return id.split('=').sublist(1).join('=');
  }

  FutureOr<void> _likeImage(LikeImage event, Emitter<GalleryState> emit) {
    _likedImages.add(_getId(event.eventId, event.image));
    emit(LikeSuccessful(likedImages: _likedImages.toList()));
  }

  FutureOr<void> _unlikeImage(UnlikeImage event, Emitter<GalleryState> emit) {
    _likedImages.remove(_getId(event.eventId, event.image));
    emit(UnlikeSuccessful(likedImages: _likedImages.toList()));
  }
}
