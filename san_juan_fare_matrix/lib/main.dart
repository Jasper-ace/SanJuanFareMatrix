import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'config/theme.dart';
import 'config/router.dart';
import 'providers/auth_provider.dart';
import 'providers/fare_provider.dart';

void main() {
  // Set default system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(AppTheme.mainAppSystemUiStyle);
  runApp(const SanJuanFareMatrixApp());
}

class SanJuanFareMatrixApp extends StatelessWidget {
  const SanJuanFareMatrixApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => FareProvider()),
      ],
      child: MaterialApp.router(
        title: 'San Juan Fare Matrix',
        theme: AppTheme.lightTheme,
        routerConfig: AppRouter.createRouter(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
