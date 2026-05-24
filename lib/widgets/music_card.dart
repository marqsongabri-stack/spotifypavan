import 'package:flutter/material.dart';
import '../models/music_model.dart';

class MusicCard extends StatelessWidget {

  final MusicModel music;
  final VoidCallback onTap;

  const MusicCard({
    super.key,
    required this.music,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 150,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                music.image,
                height: 150,
                width: 150,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 150,
                    width: 150,
                    color: const Color(0xff2A2A2A),
                    child: const Icon(
                      Icons.music_note,
                      color: Colors.white54,
                      size: 32,
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 8),

            Text(
              music.title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            const SizedBox(height: 4),

            Text(
              music.artist,
              style: TextStyle(
                color: Colors.grey.shade400,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
