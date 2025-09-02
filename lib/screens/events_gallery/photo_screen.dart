import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:event_gallery/bloc/gallery/gallery_bloc.dart';
import 'package:event_gallery/bloc/gallery/gallery_event.dart';
import 'package:event_gallery/bloc/gallery/gallery_state.dart';
import 'package:event_gallery/utils/app_colors.dart';
import 'package:event_gallery/utils/util_functions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PhotoScreen extends StatefulWidget {
  const PhotoScreen({
    super.key,
    required this.imagesList,
    required this.index,
    required this.eventId,
  });
  final List<String> imagesList;
  final int index;
  final String eventId;
  @override
  State<PhotoScreen> createState() => _PhotoScreenState();
}

class _PhotoScreenState extends State<PhotoScreen> {
  late final ValueNotifier<int> currentImageIndex;
  final ValueNotifier<bool> slideshowNotifier = ValueNotifier(false);

  Timer? scrollTimer;

  @override
  void initState() {
    currentImageIndex = ValueNotifier(widget.index);
    resetTimer();
    super.initState();
  }

  resetTimer() {
    if (!slideshowNotifier.value) return;
    scrollTimer?.cancel();
    scrollTimer = Timer(Duration(seconds: 5), () {
      final newIndex = (currentImageIndex.value + 1).remainder(
        widget.imagesList.length,
      );
      currentImageIndex.value = newIndex;
      resetTimer();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (details) {
        scrollTimer?.cancel();
      },
      onPointerUp: (event) => resetTimer(),
      child: ValueListenableBuilder<int>(
        valueListenable: currentImageIndex,
        builder: (context, index, child) => BlocBuilder<GalleryBloc, GalleryState>(
          builder: (context, state) {
            bool isLiked = false;
            final id =
                '${widget.eventId}=${widget.imagesList[currentImageIndex.value]}';
            if (state is LikeSuccessful) {
              isLiked = state.likedImages.contains(id);
            }
            if (state is UnlikeSuccessful) {
              isLiked = state.likedImages.contains(id);
            }
            return Scaffold(
              appBar: AppBar(
                title: Column(
                  children: [
                    Text('Photos'),
                    Text('#${index + 1}', style: TextStyle(fontSize: 12)),
                  ],
                ),
                actions: [
                  ValueListenableBuilder<bool>(
                    valueListenable: slideshowNotifier,
                    builder: (context, value, child) => IconButton(
                      tooltip: 'Slideshow',
                      onPressed: () {
                        if (scrollTimer?.isActive == true) {
                          scrollTimer?.cancel();
                          slideshowNotifier.value = false;
                        } else {
                          slideshowNotifier.value = true;
                          resetTimer();
                        }
                      },
                      icon: Icon(
                        Icons.slideshow,
                        color: value ? AppColors.primary : Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              body: Stack(
                children: [
                  Center(
                    child: InteractiveViewer(
                      child: CachedNetworkImage(
                        imageUrl: UtilFunctions.removeDummyQuery(
                          widget.imagesList[index],
                        ),

                        // fadeInDuration: Duration.zero,
                        // fadeOutDuration: Duration.zero,
                        imageBuilder: (context, imageProvider) => Container(
                          decoration: BoxDecoration(
                            image: DecorationImage(image: imageProvider),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 40,
                    left: 0,
                    right: 0,
                    child: Align(
                      alignment: Alignment.center,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(100),
                        onTap: () {
                          context.read<GalleryBloc>().add(
                            isLiked
                                ? UnlikeImage(
                                    eventId: widget.eventId,
                                    image: widget.imagesList[index],
                                  )
                                : LikeImage(
                                    eventId: widget.eventId,
                                    image: widget.imagesList[index],
                                  ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isLiked ? AppColors.primary : null,
                              border: Border.all(color: Colors.white),
                            ),
                            child: Icon(
                              isLiked
                                  ? Icons.thumb_up
                                  : Icons.thumb_up_outlined,
                              size: 40,
                              color: isLiked
                                  ? AppColors.background
                                  : Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
