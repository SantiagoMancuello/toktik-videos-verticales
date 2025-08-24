import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class FullScreenPlayer extends StatefulWidget {
  final String caption;
  final String videoUrl;

  const FullScreenPlayer({
    super.key,
    required this.caption,
    required this.videoUrl,
  });

  @override
  State<FullScreenPlayer> createState() => _FullScreenPlayerState();
}

class _FullScreenPlayerState extends State<FullScreenPlayer> {
  late VideoPlayerController controller;
  bool _isDisposed = false;

  @override
  void initState() {
    super.initState();
    controller = VideoPlayerController.asset(widget.videoUrl)
      ..setLooping(true) // Loop continuo
      ..play();
  }

  @override
  void dispose() {
    _isDisposed = true;
    if (controller.value.isInitialized) {
      controller.pause();
    }
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
      // print('Caption recibido: ${widget.caption}');
    return FutureBuilder(
      future: controller.initialize(),
      builder: (context, snapshot) {
        if (_isDisposed) return const SizedBox.shrink();

        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator(strokeWidth: 2));
        }

        return Stack(
          children: [
            // Video player que ocupa toda la pantalla
            SizedBox.expand(
              child: FittedBox(
                fit: BoxFit.cover,
                child: SizedBox(
                  width: controller.value.size.width,
                  height: controller.value.size.height,
                  child: VideoPlayer(controller),
                ),
              ),
            ),
              Positioned(
  top: 40,
  right: 20,
  child: IconButton(
    icon: Icon(
      controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
      color: Colors.white,
      size: 30,
    ),
    onPressed: () {
      setState(() {
        if (controller.value.isPlaying) {
          controller.pause();
        } else {
          controller.play();
        }
      });
    },
  ),
),   // Gradiente negro en la parte inferior para mejorar legibilidad
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              height: 200,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black87,
                      Colors.black54,
                      Colors.transparent,
                    ],
                    stops: [0.0, 0.7, 1.0],
                  ),
                ),
              ),
            ),
            // Caption superpuesto sobre el gradiente
            if (widget.caption.isNotEmpty)
              Positioned(
                bottom: 60,
                left: 20,
                right: 20,
                child: Text(
                  widget.caption,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    shadows: [
                      Shadow(
                        offset: Offset(1, 1),
                        blurRadius: 3,
                        color: Colors.black,
                      ),
                    ],
                  ),
                  maxLines: 5,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
          ],
        );
      },
    );
  }
}