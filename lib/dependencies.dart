import 'package:car_inventry/controllers/car_controller.dart';
import 'package:car_inventry/data/api_client.dart';
import 'package:car_inventry/repositories/car_repo.dart';
import 'package:car_inventry/utilities/app_constant.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/utils.dart';

Future<void> init() async {
  Get.lazyPut(() => ApiClient(apiBaseUrl: AppConstant.BASE_URL));

  // repositories
  Get.lazyPut(() => CarRepo(apiClient: Get.find()));

  // controllers
  Get.lazyPut(() => CarController(carRepo: Get.find()));


}
