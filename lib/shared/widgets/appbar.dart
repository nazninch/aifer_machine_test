import 'package:aifer_machinetask/core/style/app_text_styles.dart';
import 'package:aifer_machinetask/core/style/colors.dart';
import 'package:flutter/material.dart';

class AppbarWidget extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  const AppbarWidget({super.key, required this.title});

  @override
  Size get preferredSize => const Size.fromHeight(50);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      title: Text(title, style: appTextStyle_600_14),
      backgroundColor: whiteClr,
      elevation: 5,
    );
  }
}