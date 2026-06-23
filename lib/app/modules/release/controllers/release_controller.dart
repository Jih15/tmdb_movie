import 'package:get/get.dart';

class ReleaseController extends GetxController {
  final selectedFilter = 0.obs;
  final filters = ['Semua', 'Film', 'Serial TV'];

  void changeFilter(int index) => selectedFilter.value = index;
}
