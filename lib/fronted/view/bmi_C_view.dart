import 'package:bmi_calculator/backend/models/bmi_c_logic.dart';
import 'package:bmi_calculator/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BmiView extends StatelessWidget {
  final BmiController controller = Get.put(BmiController());

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    double h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.background,
      resizeToAvoidBottomInset: true, /// ✅ Avoid overflow when keyboard opens
      body: GestureDetector(
        /// ✅ Tap anywhere to close keyboard this is must for every app
        onTap: () => FocusScope.of(context).unfocus(),
        child: Container(
          width: w,
          height: h,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.black, Color(0xFF1C1C1C)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: w * 0.08, vertical: h * 0.1),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // 🟣 Animated Title
                Obx(() => AnimatedSwitcher(
                  duration: const Duration(seconds: 1),
                  transitionBuilder: (child, animation) =>
                      FadeTransition(opacity: animation, child: child),
                  child: Text(
                    controller.showCredit.value
                        ? "Made by Mr Ibree 💻"
                        : "BMI Calculator",
                    key: ValueKey(controller.showCredit.value),
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                )),
                const SizedBox(height: 10),
                const Text(
                  "Calculate your Body Mass Index",
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
                const SizedBox(height: 40),

                // 🟢 Input Fields
                _buildInputField("Height (cm)", controller.height),
                const SizedBox(height: 20),
                _buildInputField("Weight (kg)", controller.weight),

                const SizedBox(height: 40),

                // 🟢 Button
                ElevatedButton(
                  onPressed: controller.calculateBMI,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(
                        horizontal: w * 0.25, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 5,
                  ),
                  child: const Text(
                    "Calculate BMI",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                // 🟣 BMI Result
                Obx(() => AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  child: Text(
                    controller.bmi.value == 0
                        ? "Null BMI   "
                        : "Your BMI: ${controller.bmi.value.toStringAsFixed(1)}",
                    key: ValueKey(controller.bmi.value),
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                )),
                const SizedBox(height: 10),
                Obx(() => Text(
                  controller.result.value,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                  ),
                )),

                const SizedBox(height: 30),

                // 🟢 Success Animation (after calculation)
                Obx(() => controller.showSuccess.value
                    ? Image.asset(
                  'assets/success.png',
                  width: 120,
                  height: 120,
                )
                    : const SizedBox()),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputField(String label, RxDouble variable) {
    return TextField(
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white),
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
      style: const TextStyle(color: Colors.white),
      onChanged: (val) {
        variable.value = double.tryParse(val) ?? 0.0;
      },
    );
  }
}
