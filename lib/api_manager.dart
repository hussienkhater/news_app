import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news_app/sources_responses.dart';

class ApiManager {
  static Future<SourcesResponse> getSources() async {
    //https://newsapi.org/v2/top-headlines/sources?apiKey=6cc693cf8a234b95b9933577808f2099
    Uri url = Uri.https("newsapi.org", "/v2/top-headlines/sources",
        {"apiKey": "6cc693cf8a234b95b9933577808f2099"});
    http.Response response = await http.get(url);
    var json = jsonDecode(response.body);
    SourcesResponse sourcesResponse = SourcesResponse.fromJson(json);
    return sourcesResponse;
  }
}
