class UtilFunctions {
  static removeDummyQuery(String url) {
    final mainUrl = url;
    final split = mainUrl.split('?');
    split.removeLast();
    return split.join('?');
  }
}
