import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/setting_controller.dart';

class SettingPage extends StatelessWidget {

  SettingPage({super.key});

  final SettingController controller =
  Get.put(SettingController());

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title:
        const Text("Pengaturan"),
      ),

      body: Obx(
            () => SwitchListTile(

          title:
          const Text("Mode Gelap"),

          value:
          controller.isDarkMode.value,

          onChanged: (value) {

            controller.toggleDarkMode(
              value,
            );
          },
        ),
      ),
    );
  }
}