import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import 'app_routing.gr.dart';
final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey =
GlobalKey<ScaffoldMessengerState>();
@AutoRouterConfig(replaceInRouteName: 'View,Route')
class AppRouter extends RootStackRouter {
  AppRouter._internal();
 static final  _instance = AppRouter._internal();
 static AppRouter get instance => _instance;
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: HomeRoute.page,path: '/' ,initial: true)
  ];
}
