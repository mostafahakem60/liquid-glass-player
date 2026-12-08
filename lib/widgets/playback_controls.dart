import 'package:flutter/material.dart';
import 'package:cupertino_icons/cupertino_icons.dart';

class PlaybackControls extends StatelessWidget {
  final VoidCallback onPrevious;
  final VoidCallback onPlayPause;
  final VoidCallback onNext;
  final bool isPlaying;
  final VoidCallback onLike;
  final bool isLiked;
  final VoidCallback onShuffle;
  final bool isShuffle;
  final VoidCallback onRepeat;
  final bool isRepeat;

  const PlaybackControls({
    super.key,
    required this.onPrevious,
    required this.onPlayPause,
    required this.onNext,
    required this.isPlaying,
    required this.onLike,
    required this.isLiked,
    required this.onShuffle,
    required this.isShuffle,
    required this.onRepeat,
    required this.isRepeat,
  });

  @override
  Widget build(BuildContext context) {
    return LiquidGlassCard(
      blur: 28,
      opacity: 0.10,
      borderRadius: const BorderRadius.all(Radius.circular(40)),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _controlButton(
            icon: isShuffle ? CupertinoIcons.shuffle : CupertinoIcons.shuffle,
            color: isShuffle ? const Color(0xFF007AFF) : Colors.white70,
            onPressed: onShuffle,
          ),
          _controlButton(
            icon: CupertinoIcons.backward_fill,
            color: Colors.white,
            onPressed: onPrevious,
            size: 24,
          ),
          _controlButton(
            icon: isPlaying ? CupertinoIcons.pause_fill : CupertinoIcons.play_fill,
            color: Colors.white,
            onPressed: onPlayPause,
            size: 32,
            isPrimary: true,
          ),
          _controlButton(
            icon: CupertinoIcons.forward_fill,
            color: Colors.white,
            onPressed: onNext,
            size: 24,
          ),
          _controlButton(
            icon: isRepeat ? CupertinoIcons.repeat : CupertinoIcons.repeat,
            color: isRepeat ? const Color(0xFF007AFF) : Colors.white70,
            onPressed: onRepeat,
          ),
          _controlButton(
            icon: isLiked ? CupertinoIcons.heart_fill : CupertinoIcons.heart,
            color: isLiked ? const Color(0xFFFF3B30) : Colors.white70,
            onPressed: onLike,
          ),
        ],
      ),
    );
  }

  Widget _controlButton({
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
    double size = 28,
    bool isPrimary = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: isPrimary
            ? const Color(0xFF007AFF)
            : Colors.white.withOpacity(0.08),
        shape: BoxShape.circle,
        boxShadow: isPrimary
            ? [
                BoxShadow(
                  color: const Color(0xFF007AFF).withOpacity(0.4),
                  blurRadius: 16,
                  spreadRadius: 2,
                ),
              ]
            : null,
      ),
      child: IconButton(
        icon: Icon(icon, color: color, size: size),
        onPressed: onPressed,
        padding: EdgeInsets.all(isPrimary ? 16 : 12),
        constraints: const BoxConstraints(),
      ),
    );
  }
}
