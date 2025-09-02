import 'package:flutter/material.dart';

class UtilFunctions {
  static removeDummyQuery(String url) {
    final mainUrl = url;
    final split = mainUrl.split('?');
    split.removeLast();
    return split.join('?');
  }

  static showSnackBar(BuildContext context, String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }
}
