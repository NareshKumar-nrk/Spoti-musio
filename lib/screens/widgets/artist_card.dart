import 'package:Bloomee/model/artist_onl_model.dart';
import 'package:Bloomee/screens/screen/common_views/artist_view.dart';
import 'package:Bloomee/theme_data/default.dart';
import 'package:Bloomee/utils/imgurl_formator.dart';
import 'package:Bloomee/utils/load_Image.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';

class ArtistCard extends StatefulWidget {
  final ArtistModel artist;

  ArtistCard({
    super.key,
    required this.artist,
  });

  @override
  State<ArtistCard> createState() => _ArtistCardState();
}

class _ArtistCardState extends State<ArtistCard>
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
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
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
      padding: const EdgeInsets.only(top: 10),
      child: SizedBox(
        width: 180,
        child: MouseRegion(
          onEnter: (_) => _onHover(true),
          onExit: (_) => _onHover(false),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => ArtistView(
                          artist: widget.artist,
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
      shadowColor: Colors.transparent,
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
      tag: widget.artist.sourceId,
      child: ClipOval(
        child: SizedBox.square(
          dimension: 160,
          child: Stack(
            children: [
              LoadImageCached(
                  imageUrl: formatImgURL(widget.artist.imageUrl, ImageQuality.medium)),
              // Gradient overlay on hover
              Positioned.fill(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  decoration: BoxDecoration(
                    gradient: _isHovering
                        ? Default_Theme.heroGradient
                        : null,
                    shape: BoxShape.circle,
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
      ),
    );
  }

  Widget _buildTextContent() {
    return SizedBox(
      width: 160,
      child: Padding(
        padding: const EdgeInsets.only(top: 10),
        child: Text(
          widget.artist.name,
          maxLines: 3,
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
      ),
    );
  }
}
