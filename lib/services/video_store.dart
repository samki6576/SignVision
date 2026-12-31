import 'package:camera/camera.dart';
import 'package:video_player/video_player.dart';
import 'video_store_stub.dart' if (dart.library.io) 'video_store_io.dart'
    as platform;

Future<String> saveLocalVideo(XFile source) => platform.saveLocalVideo(source);
Future<bool> localVideoExists(String path) => platform.localVideoExists(path);
Future<void> deleteLocalVideo(String path) => platform.deleteLocalVideo(path);
VideoPlayerController createLocalVideoPlayer(String path) =>
    platform.createLocalVideoPlayer(path);
