import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controllers/amiibo_controller.dart';
import 'services/api_service.dart';
import 'services/local_storage_service.dart';
import 'theme/coquette_theme.dart';
import 'views/main_screen.dart';

void main() {
  runApp(const AmiiboApp());
}

class AmiiboApp extends StatelessWidget {
  const AmiiboApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AmiiboController(
            apiService: ApiService(),
            localStorageService: LocalStorageService(),
          ),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Nintendo Amiibo App',
        theme: CoquetteTheme.themeData,
        home: const MainScreen(),
      ),
    );
  }
}
