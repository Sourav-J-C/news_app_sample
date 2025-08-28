import 'package:news_app_sample/repository/api/common/models/news_res_model.dart';

class HomeScrnState {
  bool isLoading;
  List<Article> newsList;
  HomeScrnState({this.isLoading = false, this.newsList = const []});

  HomeScrnState copyWith({bool? isLoading, List<Article>? newsList}) {
    return HomeScrnState(
      isLoading: isLoading ?? this.isLoading,
      newsList: newsList ?? this.newsList,
    );
  }
}
