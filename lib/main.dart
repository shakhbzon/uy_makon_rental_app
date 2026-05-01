import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/splash_screen.dart';
import 'utils/theme.dart';
import 'providers/property_provider.dart';
import 'providers/auth_provider.dart';
import 'providers/chat_provider.dart';
import 'providers/navigation_provider.dart';
import 'providers/contract_provider.dart';
import 'providers/notification_provider.dart';

void main() {
    WidgetsFlutterBinding.ensureInitialized();
    runApp(
          MultiProvider(
                  providers: [
                            ChangeNotifierProvider(create: (context) => PropertyProvider()),
                            ChangeNotifierProvider(create: (context) => AuthProvider()),
                            ChangeNotifierProvider(create: (context) => ChatProvider()),
                            ChangeNotifierProvider(create: (context) => NavigationProvider()),
                            ChangeNotifierProvider(create: (context) => ContractProvider()),
                            ChangeNotifierProvider(create: (context) => NotificationProvider()),
                          ],
                  child: const RealEstateApp(),
                ),
        );
}

class RealEstateApp extends StatelessWidget {
    const RealEstateApp({super.key});

    @override
    Widget build(BuildContext context) {
          return MaterialApp(
                  title: 'Uy-Joy Ijarasi',
                  debugShowCheckedModeBanner: false,
                  theme: AppTheme.lightTheme,
                  home: const SplashScreen(),
                );
    }
}
