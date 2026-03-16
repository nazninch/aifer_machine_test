import 'package:aifer_machinetask/app/controller/dashboard/dashboard_controller.dart';
import 'package:aifer_machinetask/core/style/app_text_styles.dart';
import 'package:aifer_machinetask/shared/widgets/appbar.dart';
import 'package:aifer_machinetask/shared/widgets/image_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  @override
  void initState() {
    super.initState();

    Future.microtask(
      () => Provider.of<DashboardProvider>(
        context,
        listen: false,
      ).fetchDashboardData(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(title: "Dash Board"),
      body: Padding(
        padding: const EdgeInsets.all(13),
        child: Consumer<DashboardProvider>(
          builder: (context, controller, child) {
            if (controller.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (controller.dashboardList.isEmpty) {
              return const Center(child: Text("List is Empty"));
            }

            return ListView.separated(
              itemCount: controller.dashboardList.length,
              separatorBuilder: (context, index) {
                return const SizedBox(height: 15);
              },
              itemBuilder: (context, index) {
                final data = controller.dashboardList[index];

                return ImageCardWidget(
                  id: int.parse(data.id ?? "0"),
                  dimension: data.height ?? 0,
                  ratio: data.width ?? 0,
                  authorName: data.author ?? "",
                  imageUrl: data.downloadUrl ?? "",
                  onTap: () {
                    controller.downloadImage(data.downloadUrl ?? "");
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}

Widget commonRichText({required String text1, required String text2}) {
  return RichText(
    text: TextSpan(
      children: [
        TextSpan(text: text1, style: appTextStyle_600_14),
        TextSpan(text: text2, style: appTextStyle_400_14),
      ],
    ),
  );
}
