import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news/feature/home/data/model/articales_model.dart';
import 'package:news/network/result_friebase.dart';

class HomeApi {
  static Future<ResultApi<ArticlesModel>> getDataHome() async {
    //https://newsapi.org/v2/everything?q=bitcoin&apiKey=0376d3f147ab446aa5785ac4fd2721d8
    Uri url = Uri.https('newsapi.org', 'v2/everything', {
      "q": "bitcoin",
      "apiKey": "0376d3f147ab446aa5785ac4fd2721d8", // صح
    });

    try {
      var response = await http.get(url);
      String responseBody = response.body;
      var json = jsonDecode(responseBody);
      var data = ArticlesModel.fromJson(json);
      return SuccessApi<ArticlesModel>(data);
    } catch (e) {
      return ErroApi<ArticlesModel>(e.toString());
    }
  }
}
