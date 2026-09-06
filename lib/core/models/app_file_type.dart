enum AppFileType {
  image,
  video,
  audio,
  file;

  factory AppFileType.fromMimeType(String mimeType) {
    if (mimeType.startsWith('image/')) {
      return AppFileType.image;
    } else if (mimeType.startsWith('video/')) {
      return AppFileType.video;
    } else if (mimeType.startsWith('audio/')) {
      return AppFileType.audio;
    } else {
      return AppFileType.file;
    }
  }
}
