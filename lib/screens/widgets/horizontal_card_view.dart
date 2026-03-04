import 'dart:io';
import 'package:Bloomee/blocs/mediaPlayer/bloomee_player_cubit.dart';
import 'package:Bloomee/screens/screen/home_views/youtube_views/playlist.dart';
import 'package:Bloomee/screens/widgets/square_card.dart';
import 'package:Bloomee/theme_data/default.dart';
import 'package:Bloomee/utils/external_list_importer.dart';
import 'package:Bloomee/utils/list_animations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:icons_plus/icons_plus.dart';

class HorizontalCardView extends StatefulWidget {
  final Map<String, dynamic> data;

  HorizontalCardView({
    super.key,
    required this.data,
  });

  @override
  State<HorizontalCardView> createState() => _HorizontalCardViewState();
}

class _HorizontalCardViewState extends State<HorizontalCardView> {
  final ScrollController _scrollController = ScrollController();
  bool _showLeftArrow = false;
  bool _showRightArrow = true;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    setState(() {
      _showLeftArrow = _scrollController.offset > 10;
      _showRightArrow = _scrollController.offset <
          _scrollController.position.maxScrollExtent - 10;
    });
  }

  void _scrollToNext() {
    _scrollController.animateTo(
      _scrollController.offset + 200,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _scrollToPrevious() {
    _scrollController.animateTo(
      _scrollController.offset - 200,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 24,
        bottom: 8,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(
              left: 20,
              bottom: 12,
            ),
            child: Row(
              children: [
                Container(
                  width: 4,
                  height: 20,
                  decoration: BoxDecoration(
                    gradient: Default_Theme.accentGradient,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  widget.data["title"].toString(),
                  textAlign: TextAlign.start,
                  style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Default_Theme.primaryColor1)
                      .merge(Default_Theme.secondoryTextStyle),
                ),
              ],
            ),
          ),
          Expanded(
            child: SizedBox(
              height: 220,
              child: Stack(
                children: [
                  // Left fade gradient
                  Positioned(
                    left: 0,
                    top: 0,
                    bottom: 0,
                    width: 50,
                    child: AnimatedOpacity(
                      opacity: _showLeftArrow ? 1.0 : 0.0,
                      duration: const Duration(milliseconds: 200),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              Default_Theme.themeColor,
                              Default_Theme.themeColor.withValues(alpha: 0.8),
                              Default_Theme.themeColor.withValues(alpha: 0.0),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Right fade gradient
                  Positioned(
                    right: 0,
                    top: 0,
                    bottom: 0,
                    width: 50,
                    child: AnimatedOpacity(
                      opacity: _showRightArrow ? 1.0 : 0.0,
                      duration: const Duration(milliseconds: 200),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerRight,
                            end: Alignment.centerLeft,
                            colors: [
                              Default_Theme.themeColor,
                              Default_Theme.themeColor.withValues(alpha: 0.8),
                              Default_Theme.themeColor.withValues(alpha: 0.0),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Navigation buttons
                  if (Platform.isWindows || Platform.isLinux) ...[
                    Positioned(
                      left: 0,
                      top: 0,
                      bottom: 0,
                      child: AnimatedOpacity(
                        opacity: _showLeftArrow ? 1.0 : 0.0,
                        duration: const Duration(milliseconds: 200),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [
                                Default_Theme.surfaceColor,
                                Default_Theme.surfaceColor.withValues(alpha: 0.0),
                              ],
                            ),
                          ),
                          child: IconButton(
                            icon: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Default_Theme.surfaceElevated,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.3),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: const Icon(
                                MingCute.left_line,
                                color: Default_Theme.primaryColor1,
                                size: 24,
                              ),
                            ),
                            onPressed: _scrollToPrevious,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      right: 0,
                      top: 0,
                      bottom: 0,
                      child: AnimatedOpacity(
                        opacity: _showRightArrow ? 1.0 : 0.0,
                        duration: const Duration(milliseconds: 200),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.centerRight,
                              end: Alignment.centerLeft,
                              colors: [
                                Default_Theme.surfaceColor,
                                Default_Theme.surfaceColor.withValues(alpha: 0.0),
                              ],
                            ),
                          ),
                          child: IconButton(
                            icon: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Default_Theme.surfaceElevated,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.3),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: const Icon(
                                MingCute.right_line,
                                color: Default_Theme.primaryColor1,
                                size: 24,
                              ),
                            ),
                            onPressed: _scrollToNext,
                          ),
                        ),
                      ),
                    ),
                  ],
                  // ListView
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: ListView.builder(
                      controller: _scrollController,
                      scrollDirection: Axis.horizontal,
                      itemCount: widget.data['items'].length,
                      itemBuilder: (context, i) {
                        return StaggeredListItem(
                          index: i,
                          slideDistance: 30.0,
                          staggerDuration: const Duration(milliseconds: 40),
                          child: GestureDetector(
                            onTap: () {
                              switch (widget.data["items"][i]['type']) {
                                case "playlist":
                                case "chart":
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => YoutubePlaylist(
                                        imgPath: widget.data["items"][i]["image"],
                                        title: widget.data["items"][i]["title"],
                                        subtitle: widget.data["items"][i]["subtitle"],
                                        type: widget.data["items"][i]["type"],
                                        id: widget.data["items"][i]["id"],
                                      ),
                                    ),
                                  );
                                  break;
                                case "video":
                                  ExternalMediaImporter.ytMediaImporter(
                                          'https://youtu.be/${(widget.data["items"][i]["id"] as String).replaceAll("youtube", "")}')
                                      .then((value) async {
                                    if (value != null) {
                                      await context
                                          .read<BloomeePlayerCubit>()
                                          .bloomeePlayer
                                          .addQueueItem(value);
                                    }
                                  });
                                  break;
                                default:
                              }
                            },
                            child: SquareImgCard(
                              imgPath: widget.data["items"][i]["image"].toString(),
                              title: widget.data["items"][i]["title"].toString(),
                              subtitle: widget.data["items"][i]["subtitle"].toString(),
                              isWide: widget.data["items"][i]['isWide'],
                              tag: (widget.data["items"][i]['type'] == "playlist" ||
                                      widget.data["items"][i]['type'] == "chart")
                                  ? '${widget.data["items"][i]["count"]}'
                                      .replaceAll('songs', 'Tracks')
                                  : widget.data["items"][i]["count"].toString(),
                              isList: (widget.data["items"][i]['type'] == "playlist" ||
                                      widget.data["items"][i]['type'] == "chart")
                                  ? true
                                  : false,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
