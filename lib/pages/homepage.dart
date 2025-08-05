import 'package:car_inventry/controllers/car_controller.dart';
import 'package:car_inventry/pages/car_info_page.dart';
import 'package:car_inventry/pages/home_page_body.dart';
import 'package:car_inventry/pages/not_available_content_page.dart';
import 'package:car_inventry/utilities/demesions.dart';
import 'package:car_inventry/widget/big_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    var nameController = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(221, 47, 46, 46),
        title: BigText(text: "AutoView", size: 30),
        titleTextStyle: TextStyle(
          color: const Color.fromARGB(255, 234, 244, 244),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      backgroundColor: Colors.white,
      body: GetBuilder<CarController>(
        builder: (carController) {
          return Column(
            children: [
              SizedBox(height: Demensions.height30 / 2),
              // search section
              Container(
                margin: EdgeInsets.only(
                  left: Demensions.width40 / 2,
                  right: Demensions.width40 / 2,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border(
                    bottom: BorderSide(
                      width: Demensions.width2,
                      color: Colors.grey.shade300,
                    ),
                  ),
                ),
                child: TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    prefixIcon: GestureDetector(
                      onTap: () {
                        String search = nameController.text.trim();
                        carController.searchCar(search);
                        if (search.isEmpty) {
                          return;
                        }
                        if (carController.fliteredCar == null) {
                          Get.to(NotAvailableContentPage());
                        } else {
                          Get.to(CarInfoPage(car: carController.fliteredCar!));
                        }
                      },
                      child: Icon(Icons.search, size: 30, color: Colors.black),
                    ),
                    hintText: "Search for cars",
                    border: InputBorder.none,
                  ),
                ),
              ),
              SizedBox(height: Demensions.iconSize30),
              SizedBox(height: Demensions.width40 / 4),
              SizedBox(
                height: Demensions.height30 * 2,

                child: Row(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: carController.carMakes.length + 1,
                        itemBuilder: (context, index) {
                          if (index == 0) {
                            return GestureDetector(
                              onTap: () {
                                carController.setCarMakeId(0);
                              },
                              child: Container(
                                width: Demensions.width10 * 6,
                                margin: EdgeInsets.only(
                                  left: Demensions.width50 / 10,
                                  right: Demensions.width50 / 5,
                                ),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.black,
                                    width: 2,
                                  ),
                                  // color: Colors.amber,
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(Demensions.radius15),
                                  ),
                                ),
                                child: Center(child: Text("All")),
                              ),
                            );
                          } else {
                            final carMake = carController.carMakes[index - 1];
                            return GestureDetector(
                              onTap: () {
                                var carMakeId =
                                    carController.carMakes[index - 1].id;
                                carController.setCarMakeId(carMakeId);
                              },
                              child: Container(
                                width: 60,
                                height: 20,
                                margin: EdgeInsets.only(
                                  right: Demensions.width50 / 5,
                                ),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.black,
                                    width: 2,
                                  ),
                                  borderRadius: BorderRadius.circular(15),
                                  image: DecorationImage(
                                    fit: BoxFit.contain,
                                    alignment: Alignment.center,
                                    image: NetworkImage(carMake.companyLogo),
                                  ),
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: Demensions.height40 / 2),
              // list of cars
              Expanded(child: HomePageBody()),
            ],
          );
        },
      ),
    );
  }
}
