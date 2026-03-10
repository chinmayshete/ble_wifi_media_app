import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/media_service.dart';

class MediaScreen extends StatelessWidget {
  const MediaScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final media = Provider.of<MediaService>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Media Player")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            ElevatedButton(
              onPressed: () => media.play(),
              child: const Text("Play"),
            ),

            ElevatedButton(
              onPressed: () => media.pause(),
              child: const Text("Pause"),
            ),

            ElevatedButton(
              onPressed: () => media.stop(),
              child: const Text("Stop"),
            ),

          ],
        ),
      ),
    );
  }
}