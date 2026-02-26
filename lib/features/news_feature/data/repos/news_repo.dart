import 'package:dio/dio.dart';
import 'package:p_132/core/services/dio_helper_service.dart';
import 'package:p_132/core/utils/api_constants.dart';
import 'package:p_132/features/news_feature/data/models/news_model.dart';

class NewsRepo {
  static Future<List<NewsModel>?> getTopLines() async {
    try {
      Response response = await DioHelperService.get(
        endPoint: ApiConstants.topHeadLinesPath,
        query: {
          ApiConstants.apiKeyWord: ApiConstants.apiKey,
          ApiConstants.countryQueryParam: 'us'
        },
      );
      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        List articles = response.data['articles'];
        List<NewsModel> items = [];
        for (var element in articles) {
          var item = NewsModel.fromJson(json: element);
          items.add(item);
        }
        return items;
      }
    } catch (e) {
      print(e);
    }
  }

  static Future<List<NewsModel>?> everyThing() async {
    try {
      Response response = await DioHelperService.get(
        endPoint: ApiConstants.everyThingPath,
        query: {ApiConstants.apiKeyWord: ApiConstants.apiKey, 'q': 'bitcoin'},
      );
      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        List articles = response.data['articles'];
        List<NewsModel> items = [];
        for (var element in articles) {
          var item = NewsModel.fromJson(json: element);
          items.add(item);
        }
        return items;
      }
    } catch (e) {
      print(e);
    }
  }
}
