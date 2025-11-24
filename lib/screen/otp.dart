import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/auth_controller.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();
    final size = MediaQuery.of(context).size;

    final otpCtrl = TextEditingController();

    return Scaffold(
      backgroundColor: const Color(0xFF05A090),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: size.width * 0.07,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              "Verify OTP",
              style: TextStyle(
                fontSize: size.width * 0.09,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            SizedBox(height: size.height * 0.04),

            TextField(
              controller: otpCtrl,
              maxLength: 4,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                counterText: "",
                filled: true,
                fillColor: Colors.white,
                hintText: "Enter OTP",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            SizedBox(height: size.height * 0.03),

            ElevatedButton(
              onPressed: () {
                auth.verifyOtp(otpCtrl.text.trim());
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF05A090),
                minimumSize: Size(double.infinity, size.height * 0.065),
              ),
              child: const Text("Verify OTP"),
            )
          ],
        ),
      ),
    );
  }
}
