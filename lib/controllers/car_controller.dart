import 'package:car_inventry/models/car_make_model.dart';
import 'package:car_inventry/models/car_model.dart';
import 'package:car_inventry/repositories/car_repo.dart';
import 'package:get/get.dart';

class CarController extends GetxController implements GetxService {
  final CarRepo carRepo;
  CarController({required this.carRepo});
  int _selelectedId = 0;
  int get selectedId => _selelectedId;

  List<dynamic> _cars = [];
  List<dynamic> get cars => _cars;

  List<dynamic> _carMakes = [];
  List<dynamic> get carMakes => _carMakes;

  List<dynamic> _carMakesList = [];
  List<dynamic> get carMakesList => _carMakesList;

  CarModel? _fliteredCar;
  CarModel? get fliteredCar => _fliteredCar;

  String? _query;
  String? get query => _query;

  Future<void> getCar() async {
    Response response = await carRepo.getCars();
    if (response.statusCode == 200) {
      _cars =
          ((response.body) as List)
              .map((data) => CarModel.fromJson(data))
              .toList();
      print("got cars");
      print(cars);
      update();
    } else {
      print("did not cars");
    }
  }

  Future<void> getMake() async {
    Response response = await carRepo.getMake();
    if (response.statusCode == 200) {
      _carMakes =
          (response.body as List)
              .map((data) => CarMakeModel.fromJson(data))
              .toList();
      print("got car makes");
      print(_carMakes[0].companyName);
    } else {
      print('did not get car make');
    }
  }


  void getCarMakeListData(id) {
    CarMakeModel? carMake;
    _carMakes.forEach((e) {
      if (e.id == id) {
        carMake = e;
      }
    });

    _carMakesList = [];
    _cars.forEach((e) {
      if (e.carMake == carMake!.companyName) {
        _carMakesList.add(e);
        print("${e.carModel}");
      }
    });
  }

  void setCarMakeId(int id) async {
    if (id == 0) {
      _selelectedId = id;
      print(_selelectedId);
      update();
    } else {
      _selelectedId = id;
      getCarMakeListData(id);
      update();
    }
  }

  void searchCar(String searchText) {
    for (var car in _cars) {
      print("i am in for loop");
      print(car.carModel);
      if (car.carModel.toLowerCase() == searchText.toLowerCase()) {
        _fliteredCar = car;
        break;
      } else {
        _fliteredCar = null;
        _query = searchText;
      }
    }
    update();
  }
}
