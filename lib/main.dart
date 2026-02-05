import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:seafeast_demo/all_orders.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'login.dart'; // LandingScreen, CustomerLoginScreen, AdminLoginScreen
import 'signup_screen.dart'; // SignUpScreen
import 'homepage.dart'; // HomePage
import 'profile_settings.dart'; // ProfileSettingsScreen
import 'menu.dart'; // MenuScreen
import 'cart.dart'; // CartScreen

import 'checkout.dart'; // ✅ CheckoutScreen
import 'cart_provider.dart'; // ✅ CartProvider (state)

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://trgfcuxdvnuanssmmjrk.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InRyZ2ZjdXhkdm51YW5zc21tanJrIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzAxOTc2NDYsImV4cCI6MjA4NTc3MzY0Nn0.LrjOkTaloRCfVzGiQcE7a_Txp30yOLTKK50cRJWglhw',
  );

  runApp(const App());
}

const _aqua = Color(0xFFBDEDF0);
const _deepBlue = Color(0xFF146C72);

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: MaterialApp(
        title: 'SeaFeast',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: _deepBlue,
          scaffoldBackgroundColor: _aqua,
          textTheme: Theme.of(
            context,
          ).textTheme.apply(bodyColor: _deepBlue, displayColor: _deepBlue),
          filledButtonTheme: FilledButtonThemeData(
            style: FilledButton.styleFrom(
              backgroundColor: _deepBlue,
              foregroundColor: Colors.white,
              minimumSize: const Size.fromHeight(44),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          outlinedButtonTheme: OutlinedButtonThemeData(
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(44),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),

        home: const LandingScreen(),
        routes: {
          '/login/customer': (_) => const CustomerLoginScreen(),
          '/login/admin': (_) => const AdminLoginScreen(),
          '/signup': (_) => const SignUpScreen(),
          '/home': (_) => const HomePage(),

          // app pages
          '/menu': (_) => const MenuScreen(),
          '/cart': (_) => const CartScreen(),
          '/checkout': (_) => const CheckoutScreen(), // ✅ new
          '/profile': (_) => const ProfileSettingsScreen(),
          '/orders': (_) => const OrdersScreen(),
        },
      ),
    );
  }
}
