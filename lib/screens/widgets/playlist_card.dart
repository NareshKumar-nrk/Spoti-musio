import 'package:Bloomee/model/playlist_onl_model.dart';
import 'package:Bloomee/model/source_engines.dart';
import 'package:Bloomee/screens/screen/common_views/playlist_view.dart';
import 'package:Bloomee/theme_data/default.dart';
import 'package:Bloomee/utils/imgurl_formator.dart';
import 'package:Bloomee/utils/load_Image.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:responsive_framework/responsive_framework.dart';

class PlaylistCard extends StatefulWidget {
  final PlaylistOnlModel playlist;
  final SourceEngine sourceEngine;

  PlaylistCard({
    super.key,
    required this.playlist,
    required this.sourceEngine,
  });

  @override
  State<PlaylistCard> createState() => _PlaylistCardState();
}

class _PlaylistCardState extends State<PlaylistCard>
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
    return LayoutBuilder(builder: (context, constraints) {
      return Padding(
        padding: const EdgeInsets.only(top: 10, left: 4, right: 4),
        child: SizedBox(
          width: ResponsiveBreakpoints.of(context).isMobile
              ? constraints.maxWidth * 0.45
              : 220,
          child: MouseRegion(
            onEnter: (_) => _onHover(true),
            onExit: (_) => _onHover(false),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => OnlPlaylistView(
                            playlist: widget.playlist,
                            sourceEngine: widget.sourceEngine,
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
        ),
      );
    });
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
      shadowColor: Colors.transparent,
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
      tag: widget.playlist.sourceId,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(Default_Theme.imageRadius),
        child: Stack(
          children: [
            AspectRatio(
              aspectRatio: 1,
              child: LoadImageCached(
                imageUrl: formatImgURL(
                    widget.playlist.imageURL, ImageQuality.medium),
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
      child: Text(
        widget.playlist.name,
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
    );
  }
}
