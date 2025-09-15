






import 'package:flutter/material.dart';
import 'package:jjk_domain/src/widgets/custom_widget.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';


class EnmiVidaScreen extends StatefulWidget {
  const EnmiVidaScreen({super.key});

  @override
  createState() => _EnmiVidaScreenState();
}

class _EnmiVidaScreenState extends State<EnmiVidaScreen> {
  late VideoPlayerController _videoPlayerController;
  ChewieController? _chewieController;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _initializedVideo();
  }

  void _initializedVideo() async {
    try {
      _videoPlayerController = VideoPlayerController.asset('assets/videos/impacto_personal.mp4');
      await _videoPlayerController.initialize();
      _chewieController = ChewieController(
        videoPlayerController: _videoPlayerController,
        autoPlay: false,
        looping: true,
      );
      setState(() {});
    } catch (e) {
      setState(() {
        errorMessage = 'No se pudo cargar el video: $e';
      });
      debugPrint('No se pudo cargar el video: $e');
    }
  }


  
  @override
  void dispose() {
    _videoPlayerController.dispose();
    _chewieController!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    if (_chewieController == null || !_videoPlayerController.value.isInitialized) {
      return const Center(child: CircularProgressIndicator());
    }

    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.monitor_heart_outlined),
        title: titleText('Impacto Personal'),
        actions: [
          menu(context)
        ],
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
          child: Column( 
            //crossAxisAlignment: CrossAxisAlignment.center, 
            children: [
              SizedBox(height: 30),
              AspectRatio(
                aspectRatio: _videoPlayerController.value.aspectRatio,
                child: Chewie(controller: _chewieController!),
              )
            ],
          )
        ),
    );
  }
}
