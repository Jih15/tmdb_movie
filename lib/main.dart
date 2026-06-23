import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:tmdb_movie/app/data/services/auth_service.dart';
import 'package:tmdb_movie/app/data/services/storage_service.dart';
import 'package:tmdb_movie/app/data/services/tmdb_service.dart';

import 'app/routes/app_pages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Get.putAsync(() => StorageService().init());
  await Get.putAsync(() => AuthService().init());
  await Get.putAsync(() => TmdbService().init()); 

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "Application",
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      theme: ThemeData(fontFamily: 'PlusJakartaSans'),
    );
  }
}
