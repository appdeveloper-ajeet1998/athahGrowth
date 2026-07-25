import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

void showVideoPopup(
    BuildContext context,
    String? videoUrl,
    ) {
  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: "Video",
    barrierColor: Colors.black87,
    transitionDuration: const Duration(milliseconds: 300),
    pageBuilder: (_, __, ___) {
      return ProductVideoPlayerPopup(
        videoUrl: videoUrl,
      );
    },
  );
}

class ProductVideoPlayerPopup extends StatefulWidget {
  final String? videoUrl;

  const ProductVideoPlayerPopup({
    super.key,
    required this.videoUrl,
  });

  @override
  State<ProductVideoPlayerPopup> createState() =>
      _ProductVideoPlayerPopupState();
}

class _ProductVideoPlayerPopupState
    extends State<ProductVideoPlayerPopup> {

   VideoPlayerController? controller;

  bool loading = true;

  @override
  void initState() {
    super.initState();
    initializeVideo();
  }

  Future<void> initializeVideo() async {

    try {

      if (widget.videoUrl != null &&
          widget.videoUrl!.isNotEmpty) {

        controller =
            VideoPlayerController.networkUrl(
              Uri.parse(widget.videoUrl!),
            );

      } else {

        // controller =
        //     VideoPlayerController.asset(
        //       "assets/videos/dummy_video.mp4",
        //     );

      }

      await controller!.initialize();

      controller!.setLooping(true);

      controller!.play();

      setState(() {
        loading = false;
      });

    } catch (e) {

      // controller =
      //     VideoPlayerController.asset(
      //       "assets/videos/dummy_video.mp4",
      //     );
      debugPrint("Video Error: $e");
    //  debugPrintStack(stackTrace: s);

    }
  }

  @override
  void dispose() {

    controller!.pause();

    controller!.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.black,

      body: SafeArea(

        child: Stack(

          children: [

            Center(

              child: loading
                  ? const CircularProgressIndicator(
                color: Color(0xffD4AF37),
              )
                  : AspectRatio(
                aspectRatio:
                controller!.value.aspectRatio,
                child: VideoPlayer(controller!),
              ),
            ),

            Positioned(

              top: 20,

              right: 20,

              child: GestureDetector(

                onTap: () {

                  controller!.pause();

                  Navigator.pop(context);

                },

                child: Container(

                  height: 45,

                  width: 45,

                  decoration: BoxDecoration(

                    color: Colors.black54,

                    borderRadius:
                    BorderRadius.circular(50),

                    border: Border.all(
                      color: const Color(0xffD4AF37),
                    ),

                  ),

                  child: const Icon(
                    Icons.close,
                    color: Color(0xffD4AF37),
                  ),

                ),

              ),

            ),

            if (!loading)

              Positioned(

                bottom: 30,

                left: 20,

                right: 20,

                child: VideoProgressIndicator(

                  controller!,

                  allowScrubbing: true,

                  colors:
                  const VideoProgressColors(

                    playedColor:
                    Color(0xffD4AF37),

                    bufferedColor:
                    Colors.white24,

                    backgroundColor:
                    Colors.white12,

                  ),

                ),

              ),

          ],

        ),

      ),

    );
  }
}