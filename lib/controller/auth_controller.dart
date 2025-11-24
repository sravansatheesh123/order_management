import 'package:get/get.dart';

class AuthController extends GetxController {
  final RxString mobile = ''.obs;
  final RxBool isOtpSent = false.obs;
  final RxBool isLoggedIn = false.obs;

  final String mockOtp = "1234";

  bool isValidMobile(String value) {
    final RegExp regex = RegExp(r'^[6-9]\d{9}$');
    return regex.hasMatch(value);
  }

  bool sendOtp(String number) {
    if (!isValidMobile(number)) {
      Get.snackbar("Invalid", "Enter valid 10 digit number");
      return false;
    }

    mobile.value = number;
    isOtpSent.value = true;
    return true;
  }

  void verifyOtp(String enteredOtp) {
    if (enteredOtp == mockOtp) {
      isLoggedIn.value = true;
      Get.offAllNamed("/orders");
    } else {
      Get.snackbar("Error", "Invalid OTP");
    }
  }

  void logout() {
    isLoggedIn.value = false;
    mobile.value = "";
    isOtpSent.value = false;
    Get.offAllNamed("/login");
  }
}
