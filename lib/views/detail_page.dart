import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DetailPage extends StatelessWidget {

  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {

    /// Mengambil argument
    final data = Get.arguments;

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Detail Item",
        ),
      ),

      body: Padding(
        padding:
        const EdgeInsets.all(16),

        child: Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            Text(
                "Nama:"
            ),

            Text(
              data["nama"],
            ),

            const SizedBox(
              height: 16,
            ),

            Text(
                "Deskripsi:"
            ),

            Text(
              data["deskripsi"],
            ),
          ],
        ),
      ),
    );
  }
}