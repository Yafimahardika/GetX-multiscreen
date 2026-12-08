import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../routes/app_routes.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),

      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/bg.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.teal.withValues(alpha: 0.2),
                Colors.teal.withValues(alpha: 1),
              ],
            ),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [

                ElevatedButton.icon(
                  onPressed: () {
                    Get.toNamed(
                      AppRoutes.list,
                    );
                  },
                  icon: const Icon(Icons.list_alt, size: 28,),
                  label: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("LIST ITEM", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),),
                      SizedBox(height: 2),
                      Text("Klik untuk melihat list", style: TextStyle(fontSize: 11, fontWeight: FontWeight.normal),),
                    ],
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                    elevation: 4,
                    textStyle: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold
                    ),
                  ),
                ),

                ElevatedButton.icon(
                  onPressed: () {
                    Get.toNamed(
                      AppRoutes.setting,
                    );
                  },
                  icon: const Icon(Icons.settings, size: 28,),
                  label: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("PENGATURAN", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),),
                      SizedBox(height: 2),
                      Text("Ganti mode tampilan", style: TextStyle(fontSize: 11, fontWeight: FontWeight.normal),),
                    ],
                  ),

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                    elevation: 4,
                    textStyle: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}