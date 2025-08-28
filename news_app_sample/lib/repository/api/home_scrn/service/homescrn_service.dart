import 'dart:math';

import 'package:news_app_sample/app_config/app_config.dart';
import 'package:news_app_sample/repository/api/common/models/news_res_model.dart';
import 'package:news_app_sample/repository/api_helper/api_helper.dart';

class HomescrnService {
  Future<NewsResModel?> fetchTopHeadlines() async {
    final response = await ApiHelper.grtData(
      endPoint: "/top-headlines?country=us&apiKey=${AppConfig.apiKey}",
    );
    if (response != null) {
      NewsResModel resModel = newsResModelFromJson(response);
      return resModel;
    }
    return null;
  }

  fetchNewsByCategory() {}
}
