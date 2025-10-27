import 'dart:async';
import 'package:get/get.dart';

class BmiController extends GetxController {
  var height = 0.0.obs;
  var weight = 0.0.obs;
  var bmi = 0.0.obs;
  var result = "".obs;
  var showCredit = false.obs;
  var showSuccess = false.obs;

  @override
  void onInit() {///This funtion is written for showing the credit text and bmi calculator text alternately after every 2 seconds.
    super.onInit();
    Timer.periodic(const Duration(seconds: 2), (timer) {
      showCredit.value = !showCredit.value;
    });
  }

  void calculateBMI() {
    if (height.value > 0 && weight.value > 0) {
      double heightInMeters = height.value / 100; // convert cm → m
      bmi.value = weight.value / (heightInMeters * heightInMeters);

      if (bmi.value < 18.5) {
        result.value = "Underweight 😕";
      } else if (bmi.value < 24.9) {
        result.value = "Normal 😊";
      } else if (bmi.value < 29.9) {
        result.value = "Overweight 😐";
      } else {
        result.value = "Obese 😟";
      }

      showSuccess.value = true;
      Future.delayed(const Duration(seconds: 3), () {
        showSuccess.value = false;
      });
    } else {
      result.value = "Enter valid height and weight!";
    }
  }
}
