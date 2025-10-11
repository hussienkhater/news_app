import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news_app/models/news_data_responses.dart';
import 'package:news_app/models/sources_responses.dart';
import 'package:news_app/utils/constants.dart';

class ApiManager {
  static Future<SourcesResponse> getSources() async {
    Uri url = Uri.https(Constant.baseKey, "/v2/top-headlines/sources",
        {"apiKey": Constant.apiKey});
    print("🌐 Fetching Sources: $url");

    http.Response response = await http.get(url);
    print("✅ Sources Status: ${response.statusCode}");

    var json = jsonDecode(response.body);
    print("📦 Sources JSON: $json");

    SourcesResponse sourcesResponse = SourcesResponse.fromJson(json);
    return sourcesResponse;
  }

  static Future<NewsDataResponses> getNewsSources(String sourceID) async {
    Uri url = Uri.https(Constant.baseKey, "/v2/everything", {
      "sources": sourceID,
      "apiKey": Constant.apiKey, //
      "category":""// ✅ لازم تكون هنا
    });
    print("🌐 Fetching News for $sourceID : $url");

    http.Response response = await http.get(url);
    print("✅ News Status: ${response.statusCode}");

    var json = jsonDecode(response.body);
    print("📦 News JSON for $sourceID: $json");

    NewsDataResponses newsDataResponses = NewsDataResponses.fromJson(json);
    return newsDataResponses;
  }
}
