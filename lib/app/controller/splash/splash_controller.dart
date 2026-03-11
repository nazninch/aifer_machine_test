import 'package:aifer_machinetask/app/view/dashboard/dashboard_view.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {

  @override
  void onInit() {
    super.onInit();
    navigateToDashboard();
  }

  void navigateToDashboard() {
    Future.delayed(const Duration(seconds: 3), () {
      Get.off(() => DashboardView());
    });
  }

}