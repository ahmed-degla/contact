import 'package:flutter/material.dart';

import 'core/app_colors/app_colors.dart';
import 'core/routing/app_routing.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: false,scaffoldBackgroundColor: AppColors.darkBlue),
      routerConfig: AppRouter.instance.config(),
        scaffoldMessengerKey :scaffoldMessengerKey
      
    );
  }
}
