import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/item_controller.dart';
import '../routes/app_routes.dart';

class ListPage extends GetView<ItemController> {

  const ListPage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("List Item"),
      ),

      body: ListView.builder(

        itemCount:
        controller.items.length,

        itemBuilder: (context, index) {

          final item =
          controller.items[index];

          return ListTile(

            title: Text(item.nama),

            subtitle:
            Text(item.deskripsi),

            onTap: () {

              /// Mengirim data ke halaman detail
              Get.toNamed(
                AppRoutes.detail,

                arguments: {
                  "nama": item.nama,
                  "deskripsi": item.deskripsi,
                },
              );
            },
          );
        },
      ),
    );
  }
}