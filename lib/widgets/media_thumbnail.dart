import 'package:flutter/material.dart';

class MediaThumbnail extends StatelessWidget {
  final String url;
  final bool isVideo;
  final String? alt;
  final VoidCallback? onTap;
  const MediaThumbnail({Key? key, required this.url, this.isVideo=false, this.alt, this.onTap}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Container(
          decoration: BoxDecoration(color: Colors.grey.shade100),
          child: Stack(
            children: [
              Positioned.fill(
                child: isVideo
                  ? Center(
                      child: Icon(Icons.play_circle_fill, color: Colors.blue, size: 36))
                  : Image.network(url, fit: BoxFit.cover, errorBuilder: (_,__,___)=>const Icon(Icons.broken_image)),
              ),
              if(isVideo) Positioned(
                top: 6, right: 6,
                child: CircleAvatar(radius: 12, backgroundColor: Colors.white70, child: Icon(Icons.videocam, color: Colors.blue, size: 15)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
