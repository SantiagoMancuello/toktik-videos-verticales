import 'package:flutter/material.dart';
import 'package:toktik/domain/entities/videos_post.dart';
import 'package:toktik/presentation/widgets/shared/video/fullscreen_player.dart' show FullScreenPlayer;
import 'package:toktik/shared/video_buttons.dart';

class VideoScrollableView extends StatelessWidget {
  
  final List<VideoPost> videos;

  const VideoScrollableView({
    super.key,
    required this.videos,
    });

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      scrollDirection: Axis.vertical,
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: videos.length,
      itemBuilder: (context, index) {

        final VideoPost videoPost = videos[index];

        return Stack(
          children: [
            // video player + gradiente
            FullScreenPlayer(
              videoUrl: videoPost.videoUrl,
               caption: videoPost.caption,),
            //botones
            Positioned(
              bottom: 50,
              right: 10,
              child: VideoButtons(video: videoPost)),
            // Add your widgets here
          ],
        );
      }
      );
  }
}