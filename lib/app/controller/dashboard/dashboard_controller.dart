import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:aifer_machinetask/app/model/dashboard/dashboard_response.dart';
import 'package:url_launcher/url_launcher.dart';

class DashboardController extends GetxController {

  RxList<DashBoardResponse> dashboardList = <DashBoardResponse>[].obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchDashboardData();
  }

  Future<void> fetchDashboardData() async {
    try {
      isLoading.value = true;

      final response =
          await http.get(Uri.parse('https://picsum.photos/v2/list'));

      if (response.statusCode == 200) {
        List data = jsonDecode(response.body);

        dashboardList.value =
            data.map((e) => DashBoardResponse.fromJson(e)).toList();
      }

    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

Future<void> downloadImage(String url) async {
  final Uri uri = Uri.parse(url);

  if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
    throw Exception('Could not launch $url');
  }
}

}