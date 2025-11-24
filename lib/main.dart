import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller/auth_controller.dart';
import 'controller/order_controller.dart';
import 'screen/login_screen.dart';
import 'screen/order_form_page.dart';
import 'screen/order_list_page.dart';
import 'screen/otp.dart';
import 'screen/splash.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  Get.put(AuthController(), permanent: true);
  Get.put(OrderController(), permanent: true);

  runApp(const OrderApp());
}

class OrderApp extends StatelessWidget {
  const OrderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/splash',
      getPages: [
        GetPage(name: '/splash', page: () => const Splash()),
        GetPage(name: '/login', page: () => LoginScreen()),
        GetPage(name: '/otp', page: () => const OtpScreen()),
        GetPage(name: '/orders', page: () => const OrderListPage()),
        GetPage(name: '/order-form', page: () => const OrderFormPage()),
      ],
    );
  }
}
