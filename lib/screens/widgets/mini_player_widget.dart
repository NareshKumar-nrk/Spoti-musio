import 'dart:ui';

import 'package:Bloomee/blocs/add_to_playlist/cubit/add_to_playlist_cubit.dart';
import 'package:Bloomee/blocs/mediaPlayer/bloomee_player_cubit.dart';
import 'package:Bloomee/blocs/mini_player/mini_player_bloc.dart';
import 'package:Bloomee/blocs/player_overlay/player_overlay_cubit.dart';
import 'package:Bloomee/model/songModel.dart';
import 'package:Bloomee/routes_and_consts/global_str_consts.dart';
import 'package:Bloomee/theme_data/default.dart';
import 'package:Bloomee/utils/imgurl_formator.dart';
import 'package:Bloomee/utils/load_Image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:responsive_framework/responsive_framework.dart';

class MiniPlayerWidget extends StatelessWidget {
  const MiniPlayerWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MiniPlayerBloc, MiniPlayerState>(
      builder: (context, state) {
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (child, animation) {
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.0, 1.0),
                end: Offset.zero,
              ).animate(CurvedAnimation(
                parent: animation,
                curve: Curves.easeOutCubic,
              )),
              child: FadeTransition(
                opacity: animation,
                child: child,
              ),
            );
          },
          child: switch (state) {
            MiniPlayerInitial() => const SizedBox(),
            MiniPlayerCompleted() => MiniPlayerCard(
                state: state,
                isCompleted: true,
              ),
            MiniPlayerWorking() => MiniPlayerCard(
                state: state,
                isProcessing: state.isBuffering,
              ),
            MiniPlayerError() => const SizedBox(),
            MiniPlayerProcessing() => MiniPlayerCard(
                state: state,
                isProcessing: true,
              ),
          },
        );
      },
    );
  }
}

class MiniPlayerCard extends StatefulWidget {
  final MiniPlayerState state;
  final bool isCompleted;
  final bool isProcessing;

  const MiniPlayerCard({
    super.key,
    required this.state,
    this.isCompleted = false,
    this.isProcessing = false,
  });

  @override
  State<MiniPlayerCard> createState() => _MiniPlayerCardState();
}

class _MiniPlayerCardState extends State<MiniPlayerCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    if (widget.state.isPlaying) {
      _pulseController.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(MiniPlayerCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.state.isPlaying && !oldWidget.state.isPlaying) {
      _pulseController.repeat(reverse: true);
    } else if (!widget.state.isPlaying && oldWidget.state.isPlaying) {
      _pulseController.stop();
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.read<PlayerOverlayCubit>().showPlayer();
      },
      onHorizontalDragEnd: (details) {
        if (details.primaryVelocity! < -10) {
          context.read<BloomeePlayerCubit>().bloomeePlayer.skipToNext();
        }
        if (details.primaryVelocity! > 10) {
          context.read<BloomeePlayerCubit>().bloomeePlayer.skipToPrevious();
        }
      },
      onVerticalDragEnd: (details) {
        if (details.primaryVelocity! < -10) {
          context.read<PlayerOverlayCubit>().showPlayer();
        }
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Default_Theme.accentColor1.withValues(alpha: 0.15),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: SizedBox(
            height: 76,
            child: Stack(
              clipBehavior: Clip.hardEdge,
              children: [
                // Blurred album art background
                Positioned.fill(
                  child: ImageFiltered(
                    imageFilter: ImageFilter.blur(
                      sigmaX: 30,
                      sigmaY: 30,
                      tileMode: TileMode.decal,
                    ),
                    child: LoadImageCached(
                      imageUrl: formatImgURL(
                          widget.state.song.artUri.toString(), ImageQuality.low),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // Gradient overlay for better contrast
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Default_Theme.themeColor.withValues(alpha: 0.7),
                          Default_Theme.themeColor.withValues(alpha: 0.5),
                          Default_Theme.themeColor.withValues(alpha: 0.8),
                        ],
                      ),
                    ),
                  ),
                ),
                // Blue accent border glow
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Default_Theme.accentColor1.withValues(alpha: 0.2),
                        width: 1,
                      ),
                    ),
                  ),
                ),
                // Content
                _buildContent(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    return Row(
      children: [
        // Album art with shadow and pulse animation
        _buildAlbumArt(),
        const SizedBox(width: 12),
        // Song info
        Expanded(
          child: _buildSongInfo(),
        ),
        // Control buttons
        _buildControls(),
      ],
    );
  }

  Widget _buildAlbumArt() {
    return AnimatedBuilder(
      animation: _pulseAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: widget.state.isPlaying ? _pulseAnimation.value : 1.0,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Default_Theme.accentColor1.withValues(alpha: 0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: SizedBox(
                width: 58,
                height: 58,
                child: LoadImageCached(
                  imageUrl: formatImgURL(
                      widget.state.song.artUri.toString(), ImageQuality.medium),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSongInfo() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.state.song.title,
          style: Default_Theme.secondoryTextStyle.merge(
              const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Default_Theme.primaryColor1,
                  letterSpacing: 0.3)),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 3),
        Text(
          widget.state.song.artist ?? 'Unknown Artist',
          style: Default_Theme.secondoryTextStyle.merge(
              TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 13,
                  color: Default_Theme.primaryColor2,
                  letterSpacing: 0.2)),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  Widget _buildControls() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (ResponsiveBreakpoints.of(context).isDesktop)
          _buildSkipButton(isPrevious: true),
        if (widget.state.isBuffering || widget.isProcessing)
          _buildLoadingIndicator()
        else if (widget.isCompleted)
          _buildRepeatButton()
        else
          _buildPlayPauseButton(),
        if (ResponsiveBreakpoints.of(context).isDesktop)
          _buildSkipButton(isPrevious: false),
        _buildAddToPlaylistButton(),
      ],
    );
  }

  Widget _buildSkipButton({required bool isPrevious}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: Default_Theme.surfaceElevated.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Default_Theme.accentColor1.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: IconButton(
        padding: const EdgeInsets.all(8),
        icon: Icon(
          isPrevious ? MingCute.skip_backward_fill : MingCute.skip_forward_fill,
          color: Default_Theme.primaryColor1,
          size: 24,
        ),
        onPressed: () {
          if (isPrevious) {
            context.read<BloomeePlayerCubit>().bloomeePlayer.skipToPrevious();
          } else {
            context.read<BloomeePlayerCubit>().bloomeePlayer.skipToNext();
          }
        },
      ),
    );
  }

  Widget _buildPlayPauseButton() {
    return Container(
      decoration: BoxDecoration(
        gradient: Default_Theme.accentGradient,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Default_Theme.accentColor1.withValues(alpha: 0.4),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: IconButton(
        padding: const EdgeInsets.all(10),
        icon: Icon(
          widget.state.isPlaying ? MingCute.pause_2_fill : MingCute.play_2_fill,
          color: Colors.white,
          size: 26,
        ),
        onPressed: () {
          if (widget.state.isPlaying) {
            context.read<BloomeePlayerCubit>().bloomeePlayer.pause();
          } else {
            context.read<BloomeePlayerCubit>().bloomeePlayer.play();
          }
        },
      ),
    );
  }

  Widget _buildRepeatButton() {
    return Container(
      decoration: BoxDecoration(
        gradient: Default_Theme.accentGradient,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Default_Theme.accentColor1.withValues(alpha: 0.4),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: IconButton(
        padding: const EdgeInsets.all(10),
        icon: const Icon(
          FontAwesome.rotate_right_solid,
          color: Colors.white,
          size: 24,
        ),
        onPressed: () {
          context.read<BloomeePlayerCubit>().bloomeePlayer.rewind();
        },
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Default_Theme.surfaceElevated.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(14),
      ),
      child: SizedBox(
        width: 24,
        height: 24,
        child: CircularProgressIndicator(
          strokeWidth: 2.5,
          valueColor: AlwaysStoppedAnimation<Color>(
            Default_Theme.accentColor1,
          ),
        ),
      ),
    );
  }

  Widget _buildAddToPlaylistButton() {
    return Container(
      margin: const EdgeInsets.only(left: 4),
      decoration: BoxDecoration(
        color: Default_Theme.surfaceElevated.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Default_Theme.accentColor1.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: IconButton(
        padding: const EdgeInsets.all(8),
        icon: const Icon(
          FontAwesome.plus_solid,
          color: Default_Theme.primaryColor1,
          size: 22,
        ),
        onPressed: () {
          context.read<AddToPlaylistCubit>().setMediaItemModel(
              mediaItem2MediaItemModel(widget.state.song));
          context.pushNamed(GlobalStrConsts.addToPlaylistScreen);
        },
      ),
    );
  }
}
