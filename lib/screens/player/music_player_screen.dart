import 'package:flutter/material.dart';
import '../../models/music_model.dart';
import '../../stores/player_store.dart';

class MusicPlayerScreen extends StatefulWidget {
  final MusicModel music;
  final PlayerStore playerStore;

  const MusicPlayerScreen({
    super.key,
    required this.music,
    required this.playerStore,
  });

  @override
  State<MusicPlayerScreen> createState() => _MusicPlayerScreenState();
}

class _MusicPlayerScreenState extends State<MusicPlayerScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  final Duration _trackDuration = const Duration(seconds: 20);

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.toString().padLeft(2, '0');
    final seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: _trackDuration,
    )..addListener(() {
        setState(() {});
      });

    if (widget.playerStore.isPlaying) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _togglePlay() {
    if (_controller.isAnimating) {
      _controller.stop();
      widget.playerStore.togglePlay();
    } else {
      _controller.forward();
      widget.playerStore.togglePlay();
    }
  }

  @override
  Widget build(BuildContext context) {
    final elapsed = _trackDuration * _controller.value;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text('Now Playing'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_vert),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: Image.network(
                widget.music.image,
                height: 320,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 320,
                    width: double.infinity,
                    color: const Color(0xff2A2A2A),
                    child: const Icon(
                      Icons.music_note,
                      color: Colors.white54,
                      size: 64,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 28),
            Text(
              widget.music.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              widget.music.artist,
              style: TextStyle(
                color: Colors.grey.shade400,
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            Slider(
              activeColor: Colors.green,
              inactiveColor: Colors.white24,
              min: 0,
              max: 1,
              value: _controller.value.clamp(0.0, 1.0),
              onChanged: (value) {
                _controller.value = value;
              },
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _formatDuration(elapsed),
                    style: TextStyle(
                      color: Colors.grey.shade400,
                    ),
                  ),
                  Text(
                    _formatDuration(_trackDuration),
                    style: TextStyle(
                      color: Colors.grey.shade400,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 36),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    _controller.value = 0;
                    widget.playerStore.togglePlay();
                  },
                  icon: Icon(
                    Icons.skip_previous,
                    color: Colors.white,
                    size: 34,
                  ),
                ),
                const SizedBox(width: 20),
                GestureDetector(
                  onTap: _togglePlay,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(18),
                    child: Icon(
                      widget.playerStore.isPlaying
                          ? Icons.pause
                          : Icons.play_arrow,
                      color: Colors.black,
                      size: 36,
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                IconButton(
                  onPressed: () {
                    _controller.value = 1;
                    widget.playerStore.togglePlay();
                  },
                  icon: Icon(
                    Icons.skip_next,
                    color: Colors.white,
                    size: 34,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                Icon(Icons.shuffle, color: Colors.white54),
                Icon(Icons.repeat, color: Colors.white54),
                Icon(Icons.favorite_border, color: Colors.white54),
                Icon(Icons.more_horiz, color: Colors.white54),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
