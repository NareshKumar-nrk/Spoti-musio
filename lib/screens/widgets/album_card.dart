import 'package:Bloomee/model/album_onl_model.dart';
import 'package:Bloomee/screens/screen/common_views/album_view.dart';
import 'package:Bloomee/theme_data/default.dart';
import 'package:Bloomee/utils/imgurl_formator.dart';
import 'package:Bloomee/utils/load_Image.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:responsive_framework/responsive_framework.dart';

class AlbumCard extends StatefulWidget {
  final AlbumModel album;

  AlbumCard({
    super.key,
    required this.album,
  });

  @override
  State<AlbumCard> createState() => _AlbumCardState();
}

class _AlbumCardState extends State<AlbumCard>
    with SingleTickerProviderStateMixin {
  bool _isHovering = false;
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.04).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.only(
          top: 10,
        ),
        child: LayoutBuilder(builder: (context, constraints) {
          return SizedBox(
            width: ResponsiveBreakpoints.of(context).isMobile
                ? constraints.maxWidth * 0.9
                : 220,
            child: MouseRegion(
              onEnter: (_) => _onHover(true),
              onExit: (_) => _onHover(false),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => AlbumView(
                              album: widget.album,
                            )),
                  );
                },
                child: AnimatedBuilder(
                  animation: _scaleAnimation,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: _scaleAnimation.value,
                      child: child,
                    );
                  },
                  child: _buildCard(),
                ),
              ),
            ),
          );
        }));
  }

  void _onHover(bool isHovering) {
    setState(() => _isHovering = isHovering);
    if (isHovering) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  Widget _buildCard() {
    return Card(
      color: Colors.transparent,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildImageContainer(),
          _buildTextContent(),
        ],
      ),
    );
  }

  Widget _buildImageContainer() {
    return Hero(
      tag: widget.album.sourceId,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(Default_Theme.imageRadius),
        child: Stack(
          children: [
            AspectRatio(
              aspectRatio: 1,
              child: LoadImageCached(
                imageUrl: formatImgURL(widget.album.imageURL, ImageQuality.medium),
                fit: BoxFit.cover,
              ),
            ),
            // Gradient overlay on hover
            Positioned.fill(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  gradient: _isHovering ? Default_Theme.heroGradient : null,
                ),
              ),
            ),
            // Play button on hover
            Positioned.fill(
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 200),
                opacity: _isHovering ? 1.0 : 0.0,
                child: Center(
                  child: Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      gradient: Default_Theme.accentGradient,
                      shape: BoxShape.circle,
                      boxShadow: Default_Theme.blueGlowShadow,
                    ),
                    child: const Icon(
                      MingCute.play_2_fill,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextContent() {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Column(
        children: [
          Text(
            widget.album.name,
            maxLines: 2,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            style: Default_Theme.secondoryTextStyleMedium
                .merge(const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Default_Theme.primaryColor1,
              height: 1.3,
            )),
          ),
          const SizedBox(height: 4),
          Text(
            widget.album.artists,
            maxLines: 1,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            style: Default_Theme.secondoryTextStyleMedium
                .merge(const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.normal,
              color: Default_Theme.primaryColor2,
              height: 1.2,
            )),
          ),
        ],
      ),
    );
  }
}
