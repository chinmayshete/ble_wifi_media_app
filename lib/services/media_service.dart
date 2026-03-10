import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class MediaService extends ChangeNotifier {

  final player = AudioPlayer();

  Future play() async {
    await player.setUrl("https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3");
    player.play();
  }

  void pause() {
    player.pause();
  }

  void stop() {
    player.stop();
  }
}