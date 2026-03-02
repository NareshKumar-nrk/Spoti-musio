import 'package:Bloomee/theme_data/default.dart';
import 'package:Bloomee/utils/load_Image.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';

class SquareImgCard extends StatefulWidget {
  final String imgPath;
  final String title;
  final String subtitle;
  final Function? onTap;
  final String? tag;
  final bool isWide;
  final bool isList;

  const SquareImgCard({
    super.key,
    required this.imgPath,
    required this.title,
    required this.subtitle,
    this.onTap,
    this.isWide = false,
    this.tag,
    this.isList = true,
  });

  @override
  State<SquareImgCard> createState() => _SquareImgCardState();
}

class _SquareImgCardState extends State<SquareImgCard>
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
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.03).animate(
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
      padding: const EdgeInsets.all(8.0),
      child: MouseRegion(
        onEnter: (_) => _onHover(true),
        onExit: (_) => _onHover(false),
        child: GestureDetector(
          onTap: widget.onTap as void Function()?,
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
    return SizedBox(
      width: widget.isWide ? 250 : 150,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildImageContainer(),
          const SizedBox(height: 10),
          _buildTextContent(),
        ],
      ),
    );
  }

  Widget _buildImageContainer() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(Default_Theme.imageRadius),
      child: Stack(
        children: [
          // Gradient background behind image
          Container(
            decoration: BoxDecoration(
              gradient: _isHovering
                  ? Default_Theme.cardGradientHover
                  : Default_Theme.cardGradient,
            ),
            child: SizedBox(
              height: widget.isWide ? 250 : 150,
              width: widget.isWide ? 250 : 150,
            ),
          ),
          // Main image
          SizedBox(
            height: widget.isWide ? 250 : 150,
            width: widget.isWide ? 250 : 150,
            child: LoadImageCached(
              imageUrl: widget.imgPath,
              fit: BoxFit.cover,
            ),
          ),
          // Hover overlay with gradient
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
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    gradient: Default_Theme.accentGradient,
                    shape: BoxShape.circle,
                    boxShadow: Default_Theme.blueGlowShadow,
                  ),
                  child: const Icon(
                    MingCute.play_2_fill,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
              ),
            ),
          ),
          // Tag badge
          if (widget.tag != null) _buildTagBadge(),
        ],
      ),
    );
  }

  Widget _buildTagBadge() {
    return Positioned(
      top: 8,
      right: 8,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          gradient: Default_Theme.accentGradient,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Default_Theme.accentColor1.withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              widget.isList ? MingCute.playlist_2_line : MingCute.eye_2_line,
              size: 14,
              color: Colors.white,
            ),
            const SizedBox(width: 4),
            Text(
              "${widget.tag}",
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ).merge(Default_Theme.secondoryTextStyle),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextContent() {
    return Column(
      children: [
        Text(
          widget.title,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Default_Theme.secondoryTextStyle.merge(const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Default_Theme.primaryColor1,
            height: 1.2,
          )),
        ),
        const SizedBox(height: 4),
        Text(
          widget.subtitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: Default_Theme.secondoryTextStyle.merge(const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.normal,
            color: Default_Theme.primaryColor2,
            height: 1.2,
          )),
        ),
      ],
    );
  }
}
