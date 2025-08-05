import 'package:car_inventry/data/api_client.dart';
import 'package:car_inventry/utilities/app_constant.dart';
import 'package:get/get.dart';

class CarRepo {
  final ApiClient apiClient;
  const CarRepo({required this.apiClient});

  Future<Response> getCars() async {
    return await apiClient.getdata(AppConstant.GET_CAR_URL);
  }

  Future<Response> getMake() async {
    return await apiClient.getdata(AppConstant.GET_CAR_MAKE);
  }

  Future<Response> getMakeList() async {
    return await apiClient.getdata(AppConstant.GET_CAR_MAKE_LIST);
  }
}
