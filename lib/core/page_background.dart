import 'package:material_ui/material_ui.dart';

import 'app_theme.dart';

/// What sits behind every page. Dark mode gets a scuffed dark gray, light mode
/// stays plain. The picture's average gray is `AppColors.dark.background`, so
/// change them together.
class PageBackground extends StatelessWidget {
  const PageBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.of(context).background,
        image: dark
            ? const DecorationImage(
                image: AssetImage('images/dark_texture.png'),
                repeat: ImageRepeat.repeat,
                alignment: Alignment.topLeft,
                scale: 2,
              )
            : null,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: PageMargin.of(context)),
        child: child,
      ),
    );
  }
}

/// Extra room at the left and right of every page below it, on top of the
/// page's own margins. HomeScreen sets it, so pages opened over the bottom bar
/// (photos, 3D, signatures) still reach the edges.
class PageMargin extends InheritedWidget {
  const PageMargin({super.key, required this.margin, required super.child});

  final double margin;

  static double of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<PageMargin>()?.margin ?? 0;

  @override
  bool updateShouldNotify(PageMargin old) => old.margin != margin;
}

/// The phone's usual slide between pages, with [PageBackground] behind each
/// one. Pages are see-through without it (see `scaffoldBackgroundColor`), so a
/// route that doesn't use this needs its own [PageBackground].
class BackgroundPageTransitions extends PageTransitionsBuilder {
  const BackgroundPageTransitions(this.usual);

  final PageTransitionsBuilder usual;

  @override
  Duration get transitionDuration => usual.transitionDuration;

  @override
  Duration get reverseTransitionDuration => usual.reverseTransitionDuration;

  @override
  DelegatedTransitionBuilder? get delegatedTransition =>
      usual.delegatedTransition;

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) =>
      usual.buildTransitions<T>(
        route,
        context,
        animation,
        secondaryAnimation,
        PageBackground(child: child),
      );
}
