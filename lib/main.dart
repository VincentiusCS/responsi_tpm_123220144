import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'routes/app_routes.dart';
import 'services/database_service.dart';
import 'services/api_service.dart';
import 'controllers/auth_controller.dart';
import 'controllers/spell_controller.dart';
import 'controllers/house_controller.dart';
import 'controllers/profile_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize and register DatabaseService
  final databaseService = DatabaseService();
  await databaseService.initDatabase();
  Get.put(databaseService);

  // Register ApiService
  Get.put(ApiService());

  // Register controllers
  Get.put(AuthController());
  Get.lazyPut(() => SpellController());
  Get.lazyPut(() => HouseController());
  Get.lazyPut(() => ProfileController());

  // Determine initial route based on session state
  final session = await databaseService.getSession();
  final isLoggedIn = session != null && session['isLoggedIn'] == 1;
  final initialRoute = isLoggedIn ? AppRoutes.home : AppRoutes.login;

  runApp(MyApp(initialRoute: initialRoute));
}

class MyApp extends StatelessWidget {
  final String initialRoute;

  const MyApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Harry Potter App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: initialRoute,
      getPages: AppRoutes.routes,
    );
  }
}
