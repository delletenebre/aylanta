import 'package:flutter/material.dart';

class AppTheme {
  static final successColor = Colors.green.shade100;
  static final onSuccessColor = Colors.green.shade900;

  /// тип прокрутки содержимого
  static const scrollPhysics = BouncingScrollPhysics(
    parent: AlwaysScrollableScrollPhysics(),
  );

  /// стиль [FilledButton] для кнопок удаления
  static ButtonStyle dangerButtonStyleOf(BuildContext context) {
    final theme = Theme.of(context);

    return FilledButton.styleFrom(
      foregroundColor: theme.colorScheme.onError,
      backgroundColor: theme.colorScheme.error,
    );
  }

  /// главный цвет в соответствии с Material You
  static const seedColor = Color(0xff0070ff);

  /// тёмная тема оформления
  static final dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    fontFamily: 'Golos UI',

    //colorSchemeSeed: seedColor,
    colorScheme: ColorScheme.fromSeed(
      brightness: Brightness.dark,
      seedColor: seedColor,
      primaryContainer: Color(0xffffffff),
    ).copyWith(primary: seedColor),

    /// Define FadeUpwardsPageTransitionsBuilder as the default transition on
    /// iOS also. But again this will break the swipe back gesture on iOS
    /// убирает ненужную тень в macOS между станицами
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.iOS: FadeUpwardsPageTransitionsBuilder(),
        TargetPlatform.macOS: FadeUpwardsPageTransitionsBuilder(),
        TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
      },
    ),

    // filledButtonTheme: FilledButtonThemeData(
    //   style: ButtonStyle(
    //     shape: WidgetStateProperty.all(
    //       RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
    //     ),
    //   ),
    // ),
    // outlinedButtonTheme: OutlinedButtonThemeData(
    //   style: ButtonStyle(
    //     shape: WidgetStateProperty.all(
    //       RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
    //     ),
    //   ),
    // ),
  );
}

class TvUi {
  // static const navigationBarSize = Size.fromHeight(32.0 + TvUi.vPadding * 2);

  // static const columnWidth = 52.0;
  // static const columnSpacing = 20.0;

  // static const pagePadding = EdgeInsets.symmetric(
  //   horizontal: hPadding,
  //   vertical: vPadding,
  // );
  static const hPadding = 58.0;
  static const vPadding = 24.0;

  // static const horizontalCardSize = Size(150.0, 90.0);
  // static const verticalCardSize = Size(124.0, 186.0);

  // static const backdropImageSize = Size(758.0, 428.0);

  // static const cardListBottomSpacing = 86.0;
  // static const cardListTitleHeight = 44.0;
  // static final cardListHeight =
  //     cardListTitleHeight + horizontalCardSize.height + cardListBottomSpacing;

  // static const featuredSize = Size(700.0, 316.0);
  // // static const featuredSize = Size(484.0, 316.0);
  // // static const featuredWidth = 484.0;
  // // static const featuredHeight = 316.0;

  // static double verticalListHeight = horizontalCardSize.height + 44.0 + 24.0;
  // static double verticalListHeightPad = verticalListHeight + 12.0;
}
