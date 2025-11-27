import 'package:aylanta/pages/movies_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../app_theme.dart';

import '../models/media_item.dart';
import '../widgets/forms/keyboard_segmented_control.dart';
import 'selections_page.dart';

class FocusedMediaItem {
  final mediaItem = ValueNotifier<MediaItem?>(null);

  void update(MediaItem? mediaItem) {
    this.mediaItem.value = mediaItem;
  }
}

class HomeLayout extends HookConsumerWidget {
  const HomeLayout({super.key});

  @override
  Widget build(context, ref) {
    final pageController = usePageController(initialPage: 1);

    /// [FocusNode] навигационного меню
    final navigationMenuFocusNode = useFocusNode(canRequestFocus: false);
    final navigationMenuFocused = useState(true);

    /// при первом запуске
    // useEffect(() {
    //   WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
    //     /// запрашиваем фокус на навигационном меню
    //     navigationMenuFocusNode.children.firstOrNull?.children.firstOrNull
    //         ?.requestFocus();
    //   });

    //   return;
    // }, const []);

    return Scaffold(
      body: Stack(
        children: [
          FocusTraversalGroup(
            child: Column(
              children: [
                // AnimatedContainer(
                //   duration: kThemeAnimationDuration,
                //   height: navigationMenuFocused.value ? 0.0 : 400.0,
                //   child: FeaturedCard(),
                // ),
                // ValueListenableBuilder<MediaItem?>(
                //   valueListenable: GetIt.I<FocusedMediaItem>().mediaItem,
                //   builder: (context, mediaItem, _) {
                //     return AnimatedContainer(
                //       duration: kThemeAnimationDuration,
                //       height: mediaItem == null
                //           ? TvUi.vPadding * 2 + 40.0
                //           : TvUi.featuredSize.height,
                //       child: FeaturedCard(
                //         mediaItem,
                //         key: ValueKey(mediaItem?.id),
                //       ),
                //     );
                //   },
                // ),
                Expanded(
                  child: PageView(
                    controller: pageController,
                    children: [
                      const MoviesPage(),
                      const MoviesPage(),
                      const SelectionsPage(),
                      const SelectionsPage(),
                      const SelectionsPage(),
                    ],
                  ),
                ),
              ],
            ),
          ),

          /// логотип приложения
          // Positioned(
          //   top: TvUi.vPadding,
          //   left: TvUi.hPadding,
          //   height: 40.0,
          //   child: FlutterLogo(),
          // ),

          /// навигационное меню
          Positioned(
            top: TvUi.vPadding,
            left: TvUi.hPadding,
            right: TvUi.hPadding,
            height: 40.0,
            child: Center(
              /// навигационное меню
              child: KeyboardSegmentedControl<int>(
                backgroundColor: Color(0xb30F0F0F),
                cornerRadius: 40.0,
                thumbRadius: 40.0,
                height: 40.0,
                values: {
                  0: Text('Поиск'),
                  1: Text('Для Вас'),
                  2: Text('Фильмы и Сериалы'),
                  // 3: Text('ТВ'),
                  3: Text('Камеры'),
                  4: Text('Настройки'),
                },
                initialSelectedValue: pageController.initialPage,
                onValueChanged: (index) async {
                  await pageController.animateToPage(
                    index,
                    duration: kThemeAnimationDuration,
                    curve: Curves.ease,
                  );
                },
              ),
            ),
          ),

          // WaterRippleShader(),
        ],
      ),
    );
  }
}
