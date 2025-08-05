import 'package:get/get.dart';

class ApiClient extends GetConnect implements GetxService {
  final String apiBaseUrl;
  ApiClient({required this.apiBaseUrl}) {
    baseUrl = apiBaseUrl;
    timeout = Duration(seconds: 30);
  }

  Future<Response> getdata(String url) async {
    try {
      Response response = await get(url);
      return response;
    } catch (e) {
      return Response(statusCode: 1, statusText: e.toString());
    }
  }
}
