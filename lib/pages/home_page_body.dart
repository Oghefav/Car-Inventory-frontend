import 'package:car_inventry/controllers/car_controller.dart';
import 'package:car_inventry/pages/car_info_page.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class HomePageBody extends StatelessWidget {
  const HomePageBody({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CarController>(
      builder: (carController) {
        if (carController.selectedId == 0) {
          return MediaQuery.removePadding(
            context: context,
            removeTop: true,
            child: ListView.builder(
              itemCount: carController.cars.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    Get.to(CarInfoPage(car: carController.cars[index]));
                  },
                  child: Container(
                    child: Column(
                      children: [
                        Image(
                          image: NetworkImage(
                            carController.cars[index].carImage,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        } else {
          return MediaQuery.removePadding(
            context: context,
            removeTop: true,
            child: ListView.builder(
              itemCount: carController.carMakesList.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    Get.to(CarInfoPage(car: carController.carMakesList[index]));
                  },
                  child: Container(
                    child: Column(
                      children: [
                        Image(
                          image: NetworkImage(
                            carController.carMakesList[index].carImage,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        }
      },
    );
  }
}
