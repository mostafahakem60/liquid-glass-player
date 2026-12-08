import 'package:flutter/material.dart';

class AlbumArt extends StatelessWidget {
  final String imageUrl;
  final double size;
  final BorderRadius borderRadius;

  const AlbumArt({
    super.key,
    required this.imageUrl,
    this.size = 280,
    this.borderRadius = const BorderRadius.all(Radius.circular(32)),
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: Stack(
        children: [
          Image.network(
            imageUrl,
            width: size,
            height: size,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: size,
                height: size,
                color: const Color(0xFF1A1A1A),
                child: const Icon(
                  Icons.music_note,
                  size: 64,
                  color: Color(0xFF5AC8FA),
                ),
              );
            },
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.4),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
