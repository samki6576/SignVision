import 'dart:io';

import 'package:camera/camera.dart';
import 'package:path_provider/path_provider.dart';
import 'package:video_player/video_player.dart';

Future<String> saveLocalVideo(XFile source) async {
  final directory = await getApplicationDocumentsDirectory();
  final recordings =
      Directory('${directory.path}${Platform.pathSeparator}signoff');
  await recordings.create(recursive: true);
  final destination =
      '${recordings.path}${Platform.pathSeparator}${DateTime.now().millisecondsSinceEpoch}.mp4';
  await source.saveTo(destination);
  return destination;
}

Future<bool> localVideoExists(String path) async => File(path).exists();

Future<void> deleteLocalVideo(String path) async {
  final file = File(path);
  if (await file.exists()) await file.delete();
}

VideoPlayerController createLocalVideoPlayer(String path) =>
    VideoPlayerController.file(File(path));
