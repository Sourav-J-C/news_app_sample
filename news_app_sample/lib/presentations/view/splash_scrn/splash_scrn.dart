import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SplashScrn extends ConsumerStatefulWidget {
  const SplashScrn({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SplashScrnState();
}

class _SplashScrnState extends ConsumerState<SplashScrn> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 3));
    super.initState();
  }

  Widget build(BuildContext context) {
    return Scaffold();
  }
}
