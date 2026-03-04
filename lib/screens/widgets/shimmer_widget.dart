import 'package:Bloomee/theme_data/default.dart';
import 'package:flutter/material.dart';

/// Shimmer effect widget for loading states
class ShimmerEffect extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final Color baseColor;
  final Color highlightColor;
  final LinearGradient? gradient;

  const ShimmerEffect({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 1500),
    this.baseColor = const Color(0xFF2A2A2A),
    this.highlightColor = const Color(0xFF3D3D3D),
    this.gradient,
  });

  @override
  State<ShimmerEffect> createState() => _ShimmerEffectState();
}

class _ShimmerEffectState extends State<ShimmerEffect>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );
    _animation = Tween<double>(begin: -1.0, end: 2.0).animate(_controller);
    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return ShaderMask(
          blendMode: BlendMode.srcATop,
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                widget.baseColor,
                widget.highlightColor,
                widget.baseColor,
              ],
              stops: [
                (_animation.value - 0.5).clamp(0.0, 1.0),
                _animation.value.clamp(0.0, 1.0),
                (_animation.value + 0.5).clamp(0.0, 1.0),
              ],
            ).createShader(bounds);
          },
          child: widget.child,
        );
      },
    );
  }
}

/// Shimmer container for skeleton loading
class ShimmerContainer extends StatelessWidget {
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;
  final Duration duration;

  const ShimmerContainer({
    super.key,
    this.width,
    this.height,
    this.borderRadius,
    this.duration = const Duration(milliseconds: 1500),
  });

  @override
  Widget build(BuildContext context) {
    return ShimmerEffect(
      duration: duration,
      baseColor: Default_Theme.surfaceElevated,
      highlightColor: Default_Theme.surfaceColor,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Default_Theme.surfaceElevated,
          borderRadius: borderRadius ?? BorderRadius.circular(12),
        ),
      ),
    );
  }
}

/// Shimmer circle for avatar/profile loading
class ShimmerCircle extends StatelessWidget {
  final double size;
  final Duration duration;

  const ShimmerCircle({
    super.key,
    required this.size,
    this.duration = const Duration(milliseconds: 1500),
  });

  @override
  Widget build(BuildContext context) {
    return ShimmerEffect(
      duration: duration,
      baseColor: Default_Theme.surfaceElevated,
      highlightColor: Default_Theme.surfaceColor,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: Default_Theme.surfaceElevated,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

/// Shimmer text line for titles/subtitles
class ShimmerText extends StatelessWidget {
  final double? width;
  final double height;
  final Duration duration;

  const ShimmerText({
    super.key,
    this.width,
    this.height = 16,
    this.duration = const Duration(milliseconds: 1500),
  });

  @override
  Widget build(BuildContext context) {
    return ShimmerEffect(
      duration: duration,
      baseColor: Default_Theme.surfaceElevated,
      highlightColor: Default_Theme.surfaceColor,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Default_Theme.surfaceElevated,
          borderRadius: BorderRadius.circular(4),
        ),
      ),
    );
  }
}

/// Shimmer card for song/album/playlist loading
class ShimmerCard extends StatelessWidget {
  final bool isWide;
  final Duration duration;

  const ShimmerCard({
    super.key,
    this.isWide = false,
    this.duration = const Duration(milliseconds: 1500),
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        width: isWide ? 250 : 150,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ShimmerContainer(
              width: isWide ? 250 : 150,
              height: isWide ? 250 : 150,
              borderRadius: BorderRadius.circular(16),
              duration: duration,
            ),
            const SizedBox(height: 10),
            ShimmerText(
              width: isWide ? 200 : 120,
              height: 16,
              duration: duration,
            ),
            const SizedBox(height: 6),
            ShimmerText(
              width: isWide ? 180 : 100,
              height: 14,
              duration: duration,
            ),
          ],
        ),
      ),
    );
  }
}

/// Shimmer song tile for list loading
class ShimmerSongTile extends StatelessWidget {
  final Duration duration;

  const ShimmerSongTile({
    super.key,
    this.duration = const Duration(milliseconds: 1200),
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          // Album art placeholder
          ShimmerContainer(
            width: 55,
            height: 55,
            borderRadius: BorderRadius.circular(10),
            duration: duration,
          ),
          const SizedBox(width: 12),
          // Text content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShimmerText(
                  width: 200,
                  height: 16,
                  duration: duration,
                ),
                const SizedBox(height: 6),
                ShimmerText(
                  width: 150,
                  height: 14,
                  duration: duration,
                ),
              ],
            ),
          ),
          // Options button placeholder
          ShimmerCircle(
            size: 35,
            duration: duration,
          ),
        ],
      ),
    );
  }
}

/// Shimmer grid for albums/artists/playlists
class ShimmerGrid extends StatelessWidget {
  final int crossAxisCount;
  final int itemCount;
  final Duration duration;

  const ShimmerGrid({
    super.key,
    this.crossAxisCount = 3,
    this.itemCount = 6,
    this.duration = const Duration(milliseconds: 1500),
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.75,
      ),
      itemCount: itemCount,
      itemBuilder: (context, index) {
        return ShimmerCard(
          duration: duration,
        );
      },
    );
  }
}

/// Shimmer list for songs
class ShimmerList extends StatelessWidget {
  final int itemCount;
  final Duration duration;

  const ShimmerList({
    super.key,
    this.itemCount = 10,
    this.duration = const Duration(milliseconds: 1200),
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: itemCount,
      itemBuilder: (context, index) {
        return ShimmerSongTile(
          duration: duration,
        );
      },
    );
  }
}

/// Shimmer horizontal list for home screen carousels
class ShimmerHorizontalList extends StatelessWidget {
  final int itemCount;
  final Duration duration;

  const ShimmerHorizontalList({
    super.key,
    this.itemCount = 5,
    this.duration = const Duration(milliseconds: 1500),
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: itemCount,
        itemBuilder: (context, index) {
          return ShimmerCard(
            duration: duration,
          );
        },
      ),
    );
  }
}

/// Shimmer progress bar for mini player
class ShimmerProgressBar extends StatelessWidget {
  final Duration duration;

  const ShimmerProgressBar({
    super.key,
    this.duration = const Duration(milliseconds: 1500),
  });

  @override
  Widget build(BuildContext context) {
    return ShimmerEffect(
      duration: duration,
      baseColor: Default_Theme.surfaceElevated,
      highlightColor: Default_Theme.surfaceColor,
      child: Container(
        width: double.infinity,
        height: 4,
        decoration: BoxDecoration(
          color: Default_Theme.surfaceElevated,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }
}

/// Shimmer for search results
class ShimmerSearchResults extends StatelessWidget {
  final Duration duration;

  const ShimmerSearchResults({
    super.key,
    this.duration = const Duration(milliseconds: 1200),
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Search bar placeholder
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: ShimmerContainer(
            height: 50,
            borderRadius: BorderRadius.circular(25),
            duration: duration,
          ),
        ),
        // Results list
        Expanded(
          child: ShimmerList(
            itemCount: 8,
            duration: duration,
          ),
        ),
      ],
    );
  }
}

/// Shimmer for library screen
class ShimmerLibrary extends StatelessWidget {
  final Duration duration;

  const ShimmerLibrary({
    super.key,
    this.duration = const Duration(milliseconds: 1500),
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Tab bar placeholder
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Expanded(
                child: ShimmerContainer(
                  height: 40,
                  borderRadius: BorderRadius.circular(20),
                  duration: duration,
                ),
              ),
            ],
          ),
        ),
        // Content grid
        Expanded(
          child: ShimmerGrid(
            crossAxisCount: 3,
            itemCount: 9,
            duration: duration,
          ),
        ),
      ],
    );
  }
}
