
import 'package:dio/dio.dart';

class HttpService {
  static Future<List> getNews() async {
    const url =
        "https://newsapi.org/v2/top-headlines?country=us&apiKey=demo"; // thay demo bằng key của bạn

    try {
      final dio = Dio();
      final res = await dio.get(url);
      if (res.statusCode == 200) {
        return res.data["articles"];
      }
    } catch (_) {}

    return [];
  }
}
