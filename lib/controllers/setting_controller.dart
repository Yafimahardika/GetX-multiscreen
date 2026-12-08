import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class SettingController extends GetxController {
  final storage = GetStorage();

  final isDarkMode = false.obs;

  @override
  void onInit() {
    super.onInit();

    isDarkMode.value = storage.read('dark_mode') ?? false;
  }

  void toggleDarkMode(bool value){
    isDarkMode.value = value;

    storage.write('dark_mode', value);
  }
}