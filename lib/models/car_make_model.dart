import 'package:car_inventry/models/car_model.dart';

class CarMakeModel {
  int? id;
  String? companyName;
  String? companyLogo;

  CarMakeModel({companyName, companyLogo, id}) {
    companyName = this.companyName;
    companyLogo = this.companyLogo;
    id = this.id;
  }

  CarMakeModel.fromJson(Map<String, dynamic> json) {
    companyName = json['company_name'];
    companyLogo = json['logo'];
    id = json['id'];
  }
}

class CarMakeListModel {
  int? id;
  String? companyName;
  String? logo;
  List<CarModel>? cars;

  CarMakeListModel({this.id, this.companyName, this.logo, this.cars});

  CarMakeListModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyName = json['company_name'];
    logo = json['logo'];
    if (json['car'] != null) {
      cars = [];
      json['car'].forEach((v) {
        cars!.add(CarModel.fromJson(v));
      });
    }
  }

  // Map<String, dynamic> toJson() {
  //   final Map<String, dynamic> data = new Map<String, dynamic>();
  //   data['id'] = this.id;
  //   data['company_name'] = this.companyName;
  //   data['logo'] = this.logo;
  //   if (this.car != null) {
  //     data['car'] = this.car.map((v) => v.toJson()).toList();
  //   }
  //   return data;
  // }
}
