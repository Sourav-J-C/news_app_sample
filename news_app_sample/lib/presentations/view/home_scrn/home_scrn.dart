import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart';
import 'package:news_app_sample/presentations/controller/home_scrn_controller.dart';

class HomeScrn extends ConsumerStatefulWidget {
  const HomeScrn({super.key});

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(homeScrnStateNotifierProvider.notifier).fetchTopHeadLines();
    });
    super.initState();
  }

  ConsumerState<ConsumerStatefulWidget> createState() => _SplashScrnState();
}

class _SplashScrnState extends ConsumerState<HomeScrn> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: 
      Column(
        children: [
          CarouselSlider.builder(
            itemCount: 15,
            itemBuilder: (context, index, realIndex) => Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(color: Colors.amber),
            ),
            options: CarouselOptions(
              height: 300,
              aspectRatio: 16 / 9,
              viewportFraction: 0.8,
              initialPage: 0,
              enableInfiniteScroll: true,
              reverse: false,
              autoPlay: true,
              autoPlayInterval: Duration(seconds: 3),
              autoPlayAnimationDuration: Duration(milliseconds: 800),
              autoPlayCurve: Curves.fastOutSlowIn,
              enlargeCenterPage: true,
              enlargeFactor: 0.3,
              scrollDirection: Axis.horizontal,
            ),
          )
        ],
      ),
    );
  }
}
