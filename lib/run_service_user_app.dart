import 'package:flutter/material.dart';
import 'package:service_client/app/user/user_screen.dart';
import 'package:service_client/core/presentation/theme/app_theme.dart';

class ServiceUserApp extends StatefulWidget {
  const ServiceUserApp({super.key});

  @override
  State<ServiceUserApp> createState() => _ServiceUserAppState();
}

class _ServiceUserAppState extends State<ServiceUserApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.themeData,
      home: UserScreen(),
    );
  }
}
