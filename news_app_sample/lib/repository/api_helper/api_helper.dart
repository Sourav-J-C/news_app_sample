import 'dart:convert';
import 'dart:math';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:news_app_sample/app_config/app_config.dart';

class ApiHelper {
  static Future<String?> grtData({required String endPoint}) async {
    final url = Uri.parse(AppConfig.baseurl + endPoint);
    final res = await http.get(url);
    if (res.statusCode >= 200 && res.statusCode < 300) {
      log("---------api call success------------${res.statusCode}");
      log("url => $url");
      return res.body;
    } else {
      log("---------api call not success------------ ${res.statusCode}");
      log("url => $url");

      final decodedData = jsonDecode(res.body);
      if (decodedData["status"] == "error") {
        log(decodedData["message"]);
      }

      return null;
    }
  }
}
