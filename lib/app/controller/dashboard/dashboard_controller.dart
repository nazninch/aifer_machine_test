import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:aifer_machinetask/app/model/dashboard/dashboard_response.dart';
import 'package:url_launcher/url_launcher.dart';

class DashboardProvider extends ChangeNotifier {
  List<DashBoardResponse> dashboardList = [];
  bool isLoading = false;
  DashboardProvider() {
    fetchDashboardData();
  }

  Future<void> fetchDashboardData() async {
    try {
      isLoading = true;
      notifyListeners();

      final response = await http.get(
        Uri.parse('https://picsum.photos/v2/list'),
      );

      if (response.statusCode == 200) {
        List data = jsonDecode(response.body);

        dashboardList= data
            .map((e) => DashBoardResponse.fromJson(e))
            .toList()
            .reversed
            .toList();
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> downloadImage(String url) async {
    final Uri uri = Uri.parse(url);

    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }
}
