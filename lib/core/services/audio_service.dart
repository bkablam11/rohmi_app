import 'package:audioplayers/audioplayers.dart';

class AudioService {
  final AudioPlayer _player = AudioPlayer();

  // Fonction pour jouer l'audio selon la langue
  Future<void> playArtefactDescription(String artifactId, String lang) async {
    // On construit l'URL ou le chemin local :
    // Supabase URL + /audio/{lang}/{artifactId}.mp3
    String url =
        "https://ton-bucket-supabase.supabase.co/storage/v1/object/public/audios/$lang/$artifactId.mp3";

    await _player.play(UrlSource(url));
  }

  void stop() => _player.stop();
}
