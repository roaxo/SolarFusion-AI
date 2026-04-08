import 'package:flutter/material.dart';
import 'package:solarfusion/screens/alt_welcome_screen.dart';
import 'package:video_player/video_player.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late VideoPlayerController _vidController;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _fadeController, curve: Curves.easeIn));

    _initVideo();
    // goWelconeScreen();
  }

  Future<void> _initVideo() async {
    _vidController = VideoPlayerController.asset(
      'assets/videos/PanelAnimation_cut.mp4',
    );
    await _vidController.initialize();
    _vidController.setLooping(false);
    _vidController.setVolume(0); // mute
    _vidController.play();
    setState(() {});
    _fadeController.forward();

    _vidController.addListener(() {
      if (_vidController.value.hasError) {
        print('❌ Video error: ${_vidController.value.errorDescription}');
      }
      if (_vidController.value.position >= _vidController.value.duration) {
        _goWelconeScreen();
      }
    });
  }

  _goWelconeScreen() async {
    await Future.delayed(const Duration(seconds: 1), () {
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 700),
          pageBuilder: (_, __, ___) => AltWelcomeScreen(),
          transitionsBuilder: (_, animation, __, child) {
            final scale = Tween<double>(begin: 0.8, end: 1.0).animate(
              CurvedAnimation(parent: animation, curve: Curves.easeOutExpo),
            );

            return ScaleTransition(
              scale: scale,
              child: FadeTransition(opacity: animation, child: child),
            );
          },
        ),
      );
    });
  }

  void dispose() {
    _vidController.dispose();
    _fadeController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.black,
      body: _vidController.value.isInitialized
          ? Stack(
              alignment: Alignment.center,
              children: [
                SizedBox.expand(
                  child: FittedBox(
                    fit: BoxFit.cover,
                    child: SizedBox(
                      width: _vidController.value.size.width,
                      height: _vidController.value.size.height,
                      child: VideoPlayer(_vidController),
                    ),
                  ),
                ),

                // Image.asset(
                //   "assets/images/splash_bg.png",
                //   width: media.width,
                //   height: media.height,
                //   fit: BoxFit.cover,
                //   color: const Color(0xfff5f5f5),
                //   colorBlendMode: BlendMode.overlay,
                // ),
                Opacity(
                  opacity: 0.7, // 0.0 = invisible, 1.0 = fully visible
                  child: Image.asset(
                    "assets/images/main_logo.png",
                    width: media.width * 0.7,
                    height: media.height * 0.7,
                    fit: BoxFit.contain,
                  ),
                ),
              ],
            )
          : const SizedBox.shrink(),
    );
  }
}
