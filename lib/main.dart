import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_deck/flutter_deck.dart';
import 'package:flutter_deck_howest_template/howest_style.dart';
import 'package:flutter_deck_howest_template/slides/slide_000.dart';
import 'package:flutter_deck_howest_template/slides/slide_001.dart';
import 'package:flutter_deck_howest_template/slides/slide_002.dart';
import 'package:flutter_deck_howest_template/templates/howest_content_slide.dart';
import 'package:flutter_deck_howest_template/templates/howest_subtitle_slide.dart';
import 'package:flutter_deck_howest_template/templates/howest_title_slide.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return FlutterDeckApp(
      configuration: FlutterDeckConfiguration(
        background: const FlutterDeckBackgroundConfiguration(
          light: FlutterDeckBackground.gradient(
            LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.centerRight,
              stops: [0.2, 0.2],
              colors: [HowestStyle.backgroundColor, HowestStyle.primaryColor],
            ),
          ),
        ),
        controls: const FlutterDeckControlsConfiguration(
          presenterToolbarVisible: true,
          shortcuts: FlutterDeckShortcutsConfiguration(
            enabled: true,
            nextSlide: SingleActivator(LogicalKeyboardKey.arrowRight),
            previousSlide: SingleActivator(LogicalKeyboardKey.arrowLeft),
            toggleMarker: SingleActivator(
              LogicalKeyboardKey.keyM,
              control: true,
              meta: true,
            ),
            toggleNavigationDrawer: SingleActivator(
              LogicalKeyboardKey.period,
              control: true,
              meta: true,
            ),
          ),
        ),
        footer: const FlutterDeckFooterConfiguration(showSlideNumbers: false),
        header: const FlutterDeckHeaderConfiguration(showHeader: false),
        marker: const FlutterDeckMarkerConfiguration(
          color: Colors.white,
          strokeWidth: 8.0,
        ),
        slideSize: FlutterDeckSlideSize.fromAspectRatio(
          aspectRatio: const FlutterDeckAspectRatio.ratio16x10(),
        ),
        transition: const FlutterDeckTransition.fade(),
      ),
      slides: [
        /// your slides go here
        HowestTitleSlide(slideContent: const Slide000(), route: '/slide000'),
        HowestSubtitleSlide(slideContent: const Slide001(), route: '/slide001'),
        HowestContentSlide(
          title: "Meet Flutter",
          titleIconPath: "assets/images/logo_flutter.webp",
          slideContent: const Slide002(),
          pageNumber: "3",
          route: '/slide002',
        ),
      ],
    );
  }
}
