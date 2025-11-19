import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/splash_screen.dart';
import 'providers/cart_provider.dart';
import 'providers/product_provider.dart';
import 'providers/user_provider.dart';
import 'utils/colors.dart';

void main() {
  runApp(const DoodhApp());
}

class DoodhApp extends StatelessWidget {
  const DoodhApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      child: MaterialApp(
        title: 'Doodh - Fresh Milk Delivery',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          primaryColor: AppColors.primaryColor,
          scaffoldBackgroundColor: AppColors.backgroundColor,
          colorScheme: ColorScheme.dark(
            primary: AppColors.primaryColor,
            secondary: AppColors.accentColor,
            surface: AppColors.surfaceColor,
            background: AppColors.backgroundColor,
            tertiary: AppColors.yellowAccent,
            onPrimary: Colors.black,
            onSecondary: Colors.black,
          ),
          appBarTheme: AppBarTheme(
            backgroundColor: AppColors.backgroundColor,
            elevation: 0,
            foregroundColor: Colors.white,
            iconTheme: IconThemeData(color: AppColors.primaryColor),
          ),
          bottomNavigationBarTheme: BottomNavigationBarThemeData(
            backgroundColor: AppColors.surfaceColor,
            selectedItemColor: AppColors.primaryColor,
            unselectedItemColor: Colors.grey,
            type: BottomNavigationBarType.fixed,
          ),
          cardTheme: CardThemeData(
            color: AppColors.surfaceColor,
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryColor,
              foregroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          floatingActionButtonTheme: FloatingActionButtonThemeData(
            backgroundColor: AppColors.primaryColor,
            foregroundColor: Colors.black,
          ),
          progressIndicatorTheme: ProgressIndicatorThemeData(
            color: AppColors.primaryColor,
          ),
          switchTheme: SwitchThemeData(
            thumbColor: MaterialStateProperty.resolveWith((states) {
              if (states.contains(MaterialState.selected)) {
                return AppColors.primaryColor;
              }
              return Colors.grey;
            }),
            trackColor: MaterialStateProperty.resolveWith((states) {
              if (states.contains(MaterialState.selected)) {
                return AppColors.accentColor;
              }
              return Colors.grey.withOpacity(0.3);
            }),
          ),
          checkboxTheme: CheckboxThemeData(
            fillColor: MaterialStateProperty.resolveWith((states) {
              if (states.contains(MaterialState.selected)) {
                return AppColors.primaryColor;
              }
              return Colors.transparent;
            }),
            checkColor: MaterialStateProperty.all(Colors.black),
          ),
        ),
        home: const SplashScreen(),
      ),
    );
  }
}