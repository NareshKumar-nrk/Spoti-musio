import 'package:Bloomee/screens/widgets/global_footer.dart';
import 'package:Bloomee/utils/list_animations.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:Bloomee/routes_and_consts/global_str_consts.dart';
import 'package:Bloomee/screens/screen/common_views/add_to_playlist_screen.dart';
import 'package:Bloomee/screens/screen/player_screen.dart';
import 'package:Bloomee/screens/screen/explore_screen.dart';
import 'package:Bloomee/screens/screen/library_screen.dart';
import 'package:Bloomee/screens/screen/library_views/import_media_view.dart';
import 'package:Bloomee/screens/screen/library_views/playlist_screen.dart';
import 'package:Bloomee/screens/screen/offline_screen.dart';
import 'package:Bloomee/screens/screen/search_screen.dart';
import 'package:Bloomee/screens/screen/chart/chart_view.dart';

class GlobalRoutes {
  static final globalRouterKey = GlobalKey<NavigatorState>();

  static final globalRouter = GoRouter(
    initialLocation: '/Explore',
    navigatorKey: globalRouterKey,
    routes: [
      GoRoute(
        name: GlobalStrConsts.playerScreen,
        path: "/MusicPlayer",
        parentNavigatorKey: globalRouterKey,
        pageBuilder: (context, state) {
          return CustomTransitionPage(
            child: const AudioPlayerView(),
            transitionDuration: const Duration(milliseconds: 300),
            reverseTransitionDuration: const Duration(milliseconds: 300),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              return SlidePageTransition(
                animation: animation,
                axis: Axis.vertical,
                distance: 50.0,
                child: child,
              );
            },
          );
        },
      ),
      GoRoute(
        path: '/AddToPlaylist',
        parentNavigatorKey: globalRouterKey,
        name: GlobalStrConsts.addToPlaylistScreen,
        pageBuilder: (context, state) {
          return CustomTransitionPage(
            child: const AddToPlaylistScreen(),
            transitionDuration: const Duration(milliseconds: 250),
            reverseTransitionDuration: const Duration(milliseconds: 250),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              return ScaleFadeTransition(
                animation: animation,
                child: child,
              );
            },
          );
        },
      ),
      StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) =>
              GlobalFooter(navigationShell: navigationShell),
          branches: [
            // StatefulShellBranch(routes: [
            //   GoRoute(
            //     name: GlobalStrConsts.testScreen,
            //     path: '/Test',
            //     builder: (context, state) => TestView(),
            //   ),
            // ]),
            StatefulShellBranch(routes: [
              GoRoute(
                  name: GlobalStrConsts.exploreScreen,
                  path: '/Explore',
                  pageBuilder: (context, state) {
                    return CustomTransitionPage(
                      child: const ExploreScreen(),
                      transitionDuration: const Duration(milliseconds: 250),
                      reverseTransitionDuration:
                          const Duration(milliseconds: 250),
                      transitionsBuilder:
                          (context, animation, secondaryAnimation, child) {
                        return SharedAxisTransition(
                          animation: animation,
                          axis: Axis.horizontal,
                          child: child,
                        );
                      },
                    );
                  },
                  routes: [
                    GoRoute(
                        name: GlobalStrConsts.ChartScreen,
                        path: 'ChartScreen:chartName',
                        pageBuilder: (context, state) {
                          return CustomTransitionPage(
                            child: ChartScreen(
                                chartName:
                                    state.pathParameters['chartName'] ??
                                        "none"),
                            transitionDuration:
                                const Duration(milliseconds: 250),
                            reverseTransitionDuration:
                                const Duration(milliseconds: 250),
                            transitionsBuilder: (context, animation,
                                secondaryAnimation, child) {
                              return SlidePageTransition(
                                animation: animation,
                                axis: Axis.horizontal,
                                child: child,
                              );
                            },
                          );
                        }),
                  ])
            ]),
            StatefulShellBranch(routes: [
              GoRoute(
                  name: GlobalStrConsts.libraryScreen,
                  path: '/Library',
                  pageBuilder: (context, state) {
                    return CustomTransitionPage(
                      child: const LibraryScreen(),
                      transitionDuration: const Duration(milliseconds: 250),
                      reverseTransitionDuration:
                          const Duration(milliseconds: 250),
                      transitionsBuilder:
                          (context, animation, secondaryAnimation, child) {
                        return SharedAxisTransition(
                          animation: animation,
                          axis: Axis.horizontal,
                          child: child,
                        );
                      },
                    );
                  },
                  routes: [
                    GoRoute(
                      path: GlobalStrConsts.ImportMediaFromPlatforms,
                      name: GlobalStrConsts.ImportMediaFromPlatforms,
                      pageBuilder: (context, state) {
                        return CustomTransitionPage(
                          child: const ImportMediaFromPlatformsView(),
                          transitionDuration:
                              const Duration(milliseconds: 250),
                          reverseTransitionDuration:
                              const Duration(milliseconds: 250),
                          transitionsBuilder: (context, animation,
                              secondaryAnimation, child) {
                            return ScaleFadeTransition(
                              animation: animation,
                              child: child,
                            );
                          },
                        );
                      },
                    ),
                    GoRoute(
                      name: GlobalStrConsts.playlistView,
                      path: GlobalStrConsts.playlistView,
                      pageBuilder: (context, state) {
                        return CustomTransitionPage(
                          child: const PlaylistView(),
                          transitionDuration:
                              const Duration(milliseconds: 250),
                          reverseTransitionDuration:
                              const Duration(milliseconds: 250),
                          transitionsBuilder: (context, animation,
                              secondaryAnimation, child) {
                            return SlidePageTransition(
                              animation: animation,
                              axis: Axis.horizontal,
                              child: child,
                            );
                          },
                        );
                      },
                    ),
                  ]),
            ]),
            StatefulShellBranch(routes: [
              GoRoute(
                name: GlobalStrConsts.searchScreen,
                path: '/Search',
                pageBuilder: (context, state) {
                  Widget child;
                  if (state.uri.queryParameters['query'] != null) {
                    child = SearchScreen(
                      searchQuery:
                          state.uri.queryParameters['query']!.toString(),
                    );
                  } else {
                    child = const SearchScreen();
                  }
                  return CustomTransitionPage(
                    child: child,
                    transitionDuration: const Duration(milliseconds: 250),
                    reverseTransitionDuration: const Duration(milliseconds: 250),
                    transitionsBuilder:
                        (context, animation, secondaryAnimation, child) {
                      return SharedAxisTransition(
                        animation: animation,
                        axis: Axis.horizontal,
                        child: child,
                      );
                    },
                  );
                },
              ),
            ]),
            StatefulShellBranch(routes: [
              GoRoute(
                name: GlobalStrConsts.offlineScreen,
                path: '/Offline',
                pageBuilder: (context, state) {
                  return CustomTransitionPage(
                    child: const OfflineScreen(),
                    transitionDuration: const Duration(milliseconds: 250),
                    reverseTransitionDuration: const Duration(milliseconds: 250),
                    transitionsBuilder:
                        (context, animation, secondaryAnimation, child) {
                      return SharedAxisTransition(
                        animation: animation,
                        axis: Axis.horizontal,
                        child: child,
                      );
                    },
                  );
                },
              ),
            ]),
          ])
    ],
  );
}
