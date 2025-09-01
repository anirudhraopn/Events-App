import 'package:flutter/material.dart';

class PhotoScreen extends StatefulWidget {
  const PhotoScreen({super.key, required this.imagesList, required this.index});
  final List<String> imagesList;
  final int index;
  @override
  State<PhotoScreen> createState() => _PhotoScreenState();
}

class _PhotoScreenState extends State<PhotoScreen> {
  late final ValueNotifier<int> currentImageIndex;

  @override
  void initState() {
    currentImageIndex = ValueNotifier(widget.index);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ValueListenableBuilder<int>(
        valueListenable: currentImageIndex,
        builder: (context, index, child) => Center(
          child: InteractiveViewer(
            child: Image.network(widget.imagesList[index]),
          ),
        ),
      ),
    );
  }
}
