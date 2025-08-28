import 'dart:ffi';
import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:news_app_sample/presentations/state/home_scrn_state.dart';
import 'package:news_app_sample/repository/api/home_scrn/service/homescrn_service.dart';

final homeScrnStateNotifierProvider = StateNotifierProvider(
  (ref) => HomeScrnState(),
);

class HomeScrnController extends StateNotifier<HomeScrnState> {
  HomeScrnController() : super(HomeScrnState());
  Future<Void> fetchTopHeadlines() async {
    state = state.copyWith(isLoading: true);
    try {
      final response = await HomescrnService().fetchTopHeadlines();
      if (response != null) {
        state = state.copyWith(
          isLoading: false,
          newsList: response.articles ?? [],
        );
      }
    } catch (e) {
      log(e.toString());
    }
    state = state.copyWith(isLoading: false);
  }
}
