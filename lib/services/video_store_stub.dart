import 'package:camera/camera.dart';
import 'package:video_player/video_player.dart';

Future<String> saveLocalVideo(XFile source) async => source.path;
Future<bool> localVideoExists(String path) async => path.isNotEmpty;
Future<void> deleteLocalVideo(String path) async {}
VideoPlayerController createLocalVideoPlayer(String path) =>
    VideoPlayerController.networkUrl(Uri.parse(path));
