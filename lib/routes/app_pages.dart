import 'package:get/get.dart';

import '../bindings/item_binding.dart';
import '../views/detail_page.dart';
import '../views/home_page.dart';
import '../views/list_page.dart';
import '../views/setting_page.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.home, page: () => HomePage(),
    ),
    
    GetPage(name: AppRoutes.list, page: () => ListPage(),
      binding: ItemBinding(),
      transition: Transition.rightToLeft,
    ),
    
    GetPage(name: AppRoutes.detail, page: () => DetailPage(),
      transition: Transition.fadeIn,
    ),

    GetPage(name: AppRoutes.setting, page: () => SettingPage(),
    ),
  ];
}