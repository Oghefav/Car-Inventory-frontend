import 'package:car_inventry/controllers/car_controller.dart';
import 'package:car_inventry/models/car_model.dart';
import 'package:car_inventry/pages/homepage.dart';
import 'package:car_inventry/utilities/demesions.dart';
import 'package:car_inventry/widget/big_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CarInfoPage extends StatelessWidget {
  final CarModel car;
  const CarInfoPage({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () => Get.to(Homepage()),
          child: Icon(Icons.arrow_back)
          ),
        title: Text(
          "Car Specifications",
          style: TextStyle(fontStyle: FontStyle.italic),
        ),
      ),
      body: GetBuilder<CarController>(
        builder: (carController) {
          print(car);
          return Column(
            children: [
              Image(image: NetworkImage(car.carImage!)),
              SizedBox(height: Demensions.height30),

              Padding(
                padding: EdgeInsets.only(left: Demensions.width40/2, right: Demensions.width40/2),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        BigText(text: "Brand", size: Demensions.fontSize16),
                        Text(car.carMake!),
                      ],
                    ),
                    SizedBox(height: Demensions.height40/2),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        BigText(text: "year of manufacture", size: Demensions.fontSize16),
                        Text(car.yearOfManufacture.toString()),
                      ],
                    ),
                    SizedBox(height: Demensions.height40/2),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        BigText(text: "Availability Status", size: Demensions.fontSize16),
                        Text(car.availiabilityStatus.toString().replaceAll('_',' ').split('  ').map((word)=> word[0].toUpperCase() + word.substring(1).toLowerCase()).join() )
                      ],
                    ),
                    SizedBox(height: Demensions.height40/2),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [BigText(text: "Price", size: Demensions.fontSize16), Text("${car.price}")],
                    ),
                    SizedBox(height: Demensions.height40/2),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        BigText(text: "Condition", size: Demensions.fontSize16),
                        Text(car.condition.toString().replaceAll('_',' ').split(' ').map((word)=>word[0].toUpperCase() + word.substring(1).toLowerCase()).join())
                      ],
                    ),
                    SizedBox(height: Demensions.height40/2),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        BigText(text: "Engine Type", size: Demensions.fontSize16),
                        Text(car.engineType.toString().capitalizeFirst!),
                      ],
                    ),
                    SizedBox(height: Demensions.height40/2),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        BigText(text: "Accident History", size: Demensions.fontSize16),
                        Text(car.accidentHistory.toString().capitalizeFirst!),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
