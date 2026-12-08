class Track {
  final String id;
  final String title;
  final String artist;
  final String album;
  final String artworkUrl;
  final String audioUrl;
  final Duration duration;

  Track({
    required this.id,
    required this.title,
    required this.artist,
    required this.album,
    required this.artworkUrl,
    required this.audioUrl,
    required this.duration,
  });

  factory Track.fromJson(Map<String, dynamic> json) {
    return Track(
      id: json['id'],
      title: json['title'],
      artist: json['artist'],
      album: json['album'],
      artworkUrl: json['artworkUrl'],
      audioUrl: json['audioUrl'],
      duration: Duration(seconds: json['durationSeconds'] ?? 0),
    );
  }
}
