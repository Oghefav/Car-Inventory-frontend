import 'package:car_inventry/controllers/car_controller.dart';
import 'package:car_inventry/pages/homepage.dart';
import 'package:car_inventry/utilities/demesions.dart';
import 'package:car_inventry/widget/big_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/instance_manager.dart';

class NotAvailableContentPage extends StatelessWidget {
  const NotAvailableContentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(221, 47, 46, 46),
        title: BigText(text: "AutoView"),
        titleTextStyle: TextStyle(color:const Color.fromARGB(255, 234, 244, 244),),
        centerTitle: true,
        leading: GestureDetector(
          onTap: () {
            Get.to(Homepage());
          },
          child: Icon(Icons.arrow_back),
        ),
      ),
      body: Column(
        children: [
          SizedBox(height: Demensions.height30,),
          Center(child: Text("${Get.find<CarController>().query} is not availabe", style: TextStyle(fontSize: Demensions.fontSize30),))
        ],
      ),
    );
  }
}
