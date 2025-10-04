import 'package:flutter/material.dart';
import 'package:service_client/run_service_user_app.dart';

void main() async {
  // WidgetsFlutterBinding.ensureInitialized();
  // await _init();

  // getIt<Dio>()
  //   ..options = BaseOptions(
  //     baseUrl: ServerAddress().baseUrl,
  //     connectTimeout: const Duration(milliseconds: 7000),
  //     receiveTimeout: const Duration(milliseconds: 6000),
  //     sendTimeout: const Duration(milliseconds: 6000),
  //   )
  //   ..interceptors.add(getIt<DioInterceptor>());
  runApp(ServiceUserApp());
}

// _init() async {
//   initDependencies();
// }
