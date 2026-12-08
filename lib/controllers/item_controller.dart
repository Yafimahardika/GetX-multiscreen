import 'package:get/get.dart';
import 'package:multi_screen_dengan_getx/models/items_model.dart';

/// Controller khusus untuk list item
class ItemController extends GetxController {
  final items = <ItemModel>[
    ItemModel(nama: "Flutter", deskripsi: "Framework UI dari Google"),
    ItemModel(nama: "GetX", deskripsi: "State management dan navigasi"),
    ItemModel(nama: "Firebase", deskripsi: "Backend service dari Google"),
  ];
}