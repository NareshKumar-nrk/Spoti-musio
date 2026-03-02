import 'package:Bloomee/blocs/add_to_playlist/cubit/add_to_playlist_cubit.dart';
import 'package:Bloomee/blocs/downloader/cubit/downloader_cubit.dart';
import 'package:Bloomee/blocs/mediaPlayer/bloomee_player_cubit.dart';
import 'package:Bloomee/model/songModel.dart';
import 'package:Bloomee/routes_and_consts/global_str_consts.dart';
import 'package:Bloomee/screens/widgets/snackbar.dart';
import 'package:Bloomee/screens/widgets/song_tile.dart';
import 'package:Bloomee/services/db/GlobalDB.dart';
import 'package:Bloomee/services/db/bloomee_db_service.dart';
import 'package:Bloomee/services/db/cubit/bloomee_db_cubit.dart';
import 'package:Bloomee/theme_data/default.dart';
import 'package:Bloomee/services/import_export_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

void showMoreBottomSheet(
  BuildContext context,
  MediaItemModel song, {
  bool showDelete = false,
  bool showSinglePlay = false,
  bool showAddToQueue = true,
  bool showPlayNext = true,
  VoidCallback? onDelete,
}) {
  bool? isDownloaded;
  BloomeeDBService.getDownloadDB(song).then((value) {
    if (value != null) {
      isDownloaded = true;
    } else {
      isDownloaded = false;
    }
  });
  showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      enableDrag: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.6),
      transitionAnimationController: AnimationController(
        duration: const Duration(milliseconds: 350),
        vsync: Navigator.of(context),
      ),
      builder: (context) {
        return _ModernBottomSheet(
          song: song,
          showDelete: showDelete,
          showSinglePlay: showSinglePlay,
          showAddToQueue: showAddToQueue,
          showPlayNext: showPlayNext,
          onDelete: onDelete,
          isDownloaded: isDownloaded,
        );
      });
}

class _ModernBottomSheet extends StatefulWidget {
  final MediaItemModel song;
  final bool showDelete;
  final bool showSinglePlay;
  final bool showAddToQueue;
  final bool showPlayNext;
  final VoidCallback? onDelete;
  final bool? isDownloaded;

  const _ModernBottomSheet({
    required this.song,
    required this.showDelete,
    required this.showSinglePlay,
    required this.showAddToQueue,
    required this.showPlayNext,
    this.onDelete,
    this.isDownloaded,
  });

  @override
  State<_ModernBottomSheet> createState() => _ModernBottomSheetState();
}

class _ModernBottomSheetState extends State<_ModernBottomSheet>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 350),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Container(
          margin: const EdgeInsets.only(top: 20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Default_Theme.surfaceColor,
                Default_Theme.surfaceColor.withValues(alpha: 0.95),
                Default_Theme.themeColor,
              ],
              stops: const [0.0, 0.3, 1.0],
            ),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(28),
              topRight: Radius.circular(28),
            ),
            border: Border.all(
              color: Default_Theme.accentColor1.withValues(alpha: 0.15),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Default_Theme.accentColor1.withValues(alpha: 0.1),
                blurRadius: 30,
                offset: const Offset(0, -10),
              ),
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.5),
                blurRadius: 20,
                offset: const Offset(0, -5),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Blue gradient handle bar
              _buildHandleBar(),
              // Song info card
              _buildSongInfoCard(),
              const SizedBox(height: 8),
              // Divider with blue accent
              _buildDivider(),
              // Action buttons
              _buildActionButtons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHandleBar() {
    return Padding(
      padding: const EdgeInsets.only(top: 14, bottom: 10),
      child: Container(
        width: 50,
        height: 5,
        decoration: BoxDecoration(
          gradient: Default_Theme.accentGradient,
          borderRadius: BorderRadius.circular(3),
          boxShadow: [
            BoxShadow(
              color: Default_Theme.accentColor1.withValues(alpha: 0.4),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSongInfoCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: SongCardWidget(
        song: widget.song,
        showOptions: false,
        showCopyBtn: true,
        showInfoBtn: true,
      ),
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 1,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.transparent,
              Default_Theme.accentColor1.withValues(alpha: 0.3),
              Colors.transparent,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        children: [
          if (widget.showSinglePlay) _buildActionTile(
              icon: MingCute.play_circle_fill,
              title: 'Play with Mix',
              onTap: () {
                Navigator.pop(context);
                context
                    .read<BloomeePlayerCubit>()
                    .bloomeePlayer
                    .updateQueue([widget.song], doPlay: true);
                SnackbarService.showMessage("Playing ${widget.song.title}",
                    duration: const Duration(seconds: 2));
              },
            ),
          if (widget.showPlayNext) _buildActionTile(
              icon: MingCute.square_arrow_right_line,
              title: 'Play Next',
              onTap: () {
                Navigator.pop(context);
                context
                    .read<BloomeePlayerCubit>()
                    .bloomeePlayer
                    .addPlayNextItem(widget.song);
                SnackbarService.showMessage("Added to Next in Queue",
                    duration: const Duration(seconds: 2));
              },
            ),
          if (widget.showAddToQueue) _buildActionTile(
              icon: MingCute.playlist_2_line,
              title: 'Add to Queue',
              onTap: () {
                Navigator.pop(context);
                context
                    .read<BloomeePlayerCubit>()
                    .bloomeePlayer
                    .addQueueItem(widget.song);
                SnackbarService.showMessage("Added to Queue",
                    duration: const Duration(seconds: 2));
              },
            ),
          _buildActionTile(
            icon: MingCute.heart_fill,
            title: 'Add to Favorites',
            onTap: () {
              Navigator.pop(context);
              context.read<BloomeeDBCubit>().addMediaItemToPlaylist(
                  widget.song, MediaPlaylistDB(playlistName: "Liked"));
            },
          ),
          _buildActionTile(
            icon: MingCute.add_circle_fill,
            title: 'Add to Playlist',
            onTap: () {
              Navigator.pop(context);
              context.read<AddToPlaylistCubit>().setMediaItemModel(widget.song);
              context.pushNamed(GlobalStrConsts.addToPlaylistScreen);
            },
          ),
          _buildActionTile(
            icon: Icons.share,
            title: 'Share',
            onTap: () async {
              Navigator.pop(context);
              SnackbarService.showMessage(
                  "Preparing ${widget.song.title} for share.");
              final tmpPath = await ImportExportService.exportMediaItem(
                  MediaItem2MediaItemDB(widget.song));
              if (tmpPath != null) {
                Share.shareXFiles([XFile(tmpPath)]);
              }
            },
          ),
          _buildActionTile(
            icon: widget.isDownloaded == true
                ? Icons.offline_pin_rounded
                : MingCute.download_2_fill,
            title: widget.isDownloaded == true
                ? 'Available Offline'
                : 'Download',
            onTap: () {
              Navigator.pop(context);
              if (widget.isDownloaded != true) {
                context.read<DownloaderCubit>().downloadSong(widget.song);
              }
            },
          ),
          _buildActionTile(
            icon: MingCute.external_link_line,
            title: 'Open original link',
            onTap: () {
              Navigator.pop(context);
              launchUrl(Uri.parse(widget.song.extras?['perma_url']));
            },
          ),
          if (widget.showDelete)
            _buildActionTile(
              icon: MingCute.delete_2_fill,
              title: 'Delete',
              isDestructive: true,
              onTap: () {
                Navigator.pop(context);
                if (widget.onDelete != null) widget.onDelete!();
              },
            ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildActionTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: isDestructive
            ? Default_Theme.errorColor.withValues(alpha: 0.1)
            : Default_Theme.surfaceElevated.withValues(alpha: 0.5),
        border: Border.all(
          color: isDestructive
              ? Default_Theme.errorColor.withValues(alpha: 0.3)
              : Default_Theme.accentColor1.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isDestructive
                ? Default_Theme.errorColor.withValues(alpha: 0.2)
                : Default_Theme.accentColor1.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: isDestructive
                ? Default_Theme.errorColor
                : Default_Theme.accentColor1,
            size: 26,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isDestructive
                ? Default_Theme.errorColor
                : Default_Theme.primaryColor1,
            fontFamily: "Unageo",
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
        ),
        onTap: onTap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }
}
