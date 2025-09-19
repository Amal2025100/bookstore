import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ImageViewerPage extends StatelessWidget {
  final String path;
  final String? heroTag;
  final String? caption;

  const ImageViewerPage({super.key, required this.path, this.heroTag, this.caption});

  @override
  Widget build(BuildContext context) {
    final content = _buildImage(path);

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Center(
            child: heroTag != null
                ? Hero(tag: heroTag!, child: content)
                : content,
          ),
          if (caption != null && caption!.isNotEmpty)
            Positioned(
              left: 16,
              right: 16,
              bottom: 24,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  caption!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          SafeArea(
            child: Align(
              alignment: Alignment.topLeft,
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.pop(context),
                tooltip: 'Back',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImage(String path) {
    final isNetwork = path.startsWith('http');
    if (isNetwork) {
      return InteractiveViewer(
        minScale: 0.5,
        maxScale: 4,
        child: Image.network(
          path,
          fit: BoxFit.contain,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400, maxHeight: 400),
              child: const Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
            );
          },
          errorBuilder: (context, error, stack) => const Icon(
            Icons.broken_image,
            color: Colors.white70,
            size: 80,
          ),
        ),
      );
    }
    if (path.toLowerCase().endsWith('.svg')) {
      return InteractiveViewer(
        minScale: 0.5,
        maxScale: 4,
        child: SvgPicture.asset(
          path,
          fit: BoxFit.contain,
        ),
      );
    }
    return InteractiveViewer(
      minScale: 0.5,
      maxScale: 4,
      child: Image.asset(
        path,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stack) => const Icon(
          Icons.broken_image,
          color: Colors.white70,
          size: 80,
        ),
      ),
    );
  }
}
