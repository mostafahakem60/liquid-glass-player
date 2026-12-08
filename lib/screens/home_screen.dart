import 'dart:async';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:liquid_glass_player/theme.dart';
import 'package:liquid_glass_player/models/track.dart';
import 'package:liquid_glass_player/widgets/liquid_glass_card.dart';
import 'package:liquid_glass_player/widgets/album_art.dart';
import 'package:liquid_glass_player/widgets/playback_controls.dart';
import 'package:liquid_glass_player/widgets/glass_slider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  final AudioPlayer _audioPlayer = AudioPlayer();
  late AnimationController _rotationController;
  late StreamSubscription<Duration> _positionSubscription;
  late StreamSubscription<Duration?> _durationSubscription;
  late StreamSubscription<PlayerState> _playerStateSubscription;

  Track _currentTrack = Track(
    id: '1',
    title: 'Blinding Lights',
    artist: 'The Weeknd',
    album: 'After Hours',
    artworkUrl: 'https://via.placeholder.com/300',
    audioUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3',
    duration: const Duration(minutes: 3, seconds: 20),
  );

  bool _isPlaying = false;
  bool _isLiked = false;
  bool _isShuffle = false;
  bool _isRepeat = false;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;
  double _volume = 0.8;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();

    _audioPlayer.setAudioSource(
      AudioSource.uri(Uri.parse(_currentTrack.audioUrl)),
    );
    _audioPlayer.setVolume(_volume);

    _positionSubscription = _audioPlayer.positionStream.listen((position) {
      setState(() => _position = position);
    });

    _durationSubscription = _audioPlayer.durationStream.listen((duration) {
      setState(() => _duration = duration ?? Duration.zero);
    });

    _playerStateSubscription = _audioPlayer.playerStateStream.listen((state) {
      setState(() => _isPlaying = state.playing);
    });
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _positionSubscription.cancel();
    _durationSubscription.cancel();
    _playerStateSubscription.cancel();
    _audioPlayer.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    setState(() {
      if (_isPlaying) {
        _audioPlayer.pause();
        _rotationController.stop();
      } else {
        _audioPlayer.play();
        _rotationController.repeat();
      }
      _isPlaying = !_isPlaying;
    });
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final isRTL = Directionality.of(context) == TextDirection.rtl;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: LiquidGlassCard(
          blur: 16,
          opacity: 0.10,
          borderRadius: BorderRadius.circular(16),
          padding: EdgeInsets.zero,
          child: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
            onPressed: () {},
          ),
        ),
        actions: [
          LiquidGlassCard(
            blur: 16,
            opacity: 0.10,
            borderRadius: BorderRadius.circular(16),
            padding: EdgeInsets.zero,
            child: IconButton(
              icon: const Icon(CupertinoIcons.search, color: Colors.white),
              onPressed: () {},
            ),
          ),
          const SizedBox(width: 12),
          LiquidGlassCard(
            blur: 16,
            opacity: 0.10,
            borderRadius: BorderRadius.circular(16),
            padding: EdgeInsets.zero,
            child: IconButton(
              icon: const Icon(CupertinoIcons.ellipsis_vertical, color: Colors.white),
              onPressed: () {},
            ),
          ),
        ],
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0A0A0A),
              Color(0xFF1A1A1A),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      AnimatedBuilder(
                        animation: _rotationController,
                        builder: (context, child) {
                          return Transform.rotate(
                            angle: _rotationController.value * 2 * 3.141592653589793,
                            child: AlbumArt(
                              imageUrl: _currentTrack.artworkUrl,
                              size: 280,
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 32),
                      LiquidGlassCard(
                        blur: 24,
                        opacity: 0.12,
                        borderRadius: BorderRadius.circular(32),
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Column(
                          children: [
                            Text(
                              _currentTrack.title,
                              style: Theme.of(context).textTheme.displayLarge,
                              textAlign: TextAlign.center,
                              textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _currentTrack.artist,
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                color: const Color(0xFF007AFF),
                                fontWeight: FontWeight.w500,
                              ),
                              textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _currentTrack.album,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Colors.white60,
                              ),
                              textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),
                      LiquidGlassCard(
                        blur: 20,
                        opacity: 0.10,
                        borderRadius: BorderRadius.circular(28),
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  _formatDuration(_position),
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontFamily: 'SFPro',
                                    fontSize: 13,
                                  ),
                                ),
                                Text(
                                  _formatDuration(_duration),
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontFamily: 'SFPro',
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            GlassSlider(
                              value: _position.inMilliseconds.toDouble(),
                              min: 0,
                              max: _duration.inMilliseconds.toDouble(),
                              onChanged: (value) {
                                _audioPlayer.seek(Duration(milliseconds: value.toInt()));
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      LiquidGlassCard(
                        blur: 20,
                        opacity: 0.10,
                        borderRadius: BorderRadius.circular(28),
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'الصوت',
                              style: TextStyle(
                                color: Colors.white70,
                                fontFamily: 'SFPro',
                                fontSize: 14,
                              ),
                            ),
                            GlassSlider(
                              value: _volume * 100,
                              min: 0,
                              max: 100,
                              onChanged: (value) {
                                setState(() => _volume = value / 100);
                                _audioPlayer.setVolume(_volume);
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 40),
                      PlaybackControls(
                        onPrevious: () {},
                        onPlayPause: _togglePlayPause,
                        onNext: () {},
                        isPlaying: _isPlaying,
                        onLike: () => setState(() => _isLiked = !_isLiked),
                        isLiked: _isLiked,
                        onShuffle: () => setState(() => _isShuffle = !_isShuffle),
                        isShuffle: _isShuffle,
                        onRepeat: () => setState(() => _isRepeat = !_isRepeat),
                        isRepeat: _isRepeat,
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
