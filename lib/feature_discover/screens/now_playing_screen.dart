import 'dart:math';
import 'package:flutter/material.dart';
import 'package:podkes_app/appColor/app_color.dart';

class NowPlayingScreen extends StatefulWidget {
  final String image;
  final String title;
  final String subtitle;

  const NowPlayingScreen({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
  });

  @override
  State<NowPlayingScreen> createState() => _NowPlayingScreenState();
}

class _NowPlayingScreenState extends State<NowPlayingScreen>
    with SingleTickerProviderStateMixin {
  bool isPlaying = false;
  late final AnimationController _waveController;

  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
  }

  @override
  void dispose() {
    _waveController.dispose();
    super.dispose();
  }

  void _togglePlay() {
    setState(() {
      isPlaying = !isPlaying;
      if (isPlaying) {
        _waveController.repeat();
      } else {
        _waveController.stop();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(
      context,
    ).textTheme.bodyLarge?.copyWith(fontSize: 22, fontWeight: FontWeight.w700);

    final subtitleStyle = Theme.of(
      context,
    ).textTheme.bodyMedium?.copyWith(color: AppColors.greyText, fontSize: 16);

    final appBarTitleStyle = Theme.of(
      context,
    ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500, fontSize: 16);

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: AppColors.scaffoldBackground,
        title: Text("Now Playing", style: appBarTitleStyle),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          color: AppColors.whiteText,
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              widget.image,
              width: 300,
              height: 300,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 20),
          Text(widget.title, style: titleStyle, textAlign: TextAlign.center),
          const SizedBox(height: 8),
          Text(
            widget.subtitle,
            style: subtitleStyle,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 30),

          // Waveform bars
          SizedBox(
            height: 60,
            child: AnimatedBuilder(
              animation: _waveController,
              builder: (context, child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(20, (index) {
                    final phase = index / 20 * 2 * pi;
                    double height = isPlaying
                        ? 10 +
                              40 *
                                  (0.5 +
                                      0.5 *
                                          sin(
                                            _waveController.value * 2 * pi +
                                                phase,
                                          ))
                        : 10;
                    return Container(
                      width: 5,
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                      height: height,
                      decoration: BoxDecoration(
                        color: AppColors.whiteText,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    );
                  }),
                );
              },
            ),
          ),

          const SizedBox(height: 20),
          // Audio controls
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                iconSize: 48,
                color: AppColors.whiteText,
                icon: const Icon(Icons.skip_previous),
                onPressed: () {},
              ),
              IconButton(
                iconSize: 64,
                color: AppColors.whiteText,
                icon: Icon(isPlaying ? Icons.pause_circle : Icons.play_circle),
                onPressed: _togglePlay,
              ),
              IconButton(
                iconSize: 48,
                color: AppColors.whiteText,
                icon: const Icon(Icons.skip_next),
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}
