class CarModel {
  int? id;
  String? carModel;
  String? carMake;
  int? yearOfManufacture;
  String? availiabilityStatus;
  String? price;
  String? condition;
  String? engineType;
  int? numberOfDoors;
  String? carImage;
  String? accidentHistory;

  CarModel({
    id,
    carMake,
    carModel,
    yearOfManufacture,
    availiabilityStatus,
    price,
    condition,
    engineType,
    numberOfDoors,
    carImage,
    accidentHistory,
  }) {
    id = this.id;
    carMake = this.carMake;
    carModel = this.carModel;
    yearOfManufacture = this.yearOfManufacture;
    availiabilityStatus = this.availiabilityStatus;
    price = this.price;
    condition = this.condition;
    engineType = this.engineType;
    numberOfDoors = this.numberOfDoors;
    carImage = this.carImage;
    accidentHistory = this.accidentHistory;
  }

  CarModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    carMake = json['car_make'];
    carModel = json['car_model'];
    yearOfManufacture = json['year_of_manufacture'];
    availiabilityStatus = json['availability_status'];
    price = json['price'];
    condition = json['condition'];
    engineType = json['engine_type'];
    numberOfDoors = json['number_of_doors'];
    carImage = json['car_image'];
    accidentHistory = json['accident_history'];
  }
}
