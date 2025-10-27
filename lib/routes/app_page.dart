import 'package:bmi_calculator/fronted/view/bmi_C_view.dart';
import 'package:get/get.dart';
import 'app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(name: Routes.BMI, page: () => BmiView()),
  ];
}
