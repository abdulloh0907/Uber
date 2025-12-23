import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:nectar/gen/assets.gen.dart';
import 'package:nectar/src/core/colors/app_colors.dart';
import 'package:nectar/src/features/auth/screens/auth_screen.dart';
import 'package:nectar/src/features/home/screens/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final GetStorage box = GetStorage();
  StreamSubscription? _subscription;
  bool _navigated = false;

  @override
  void initState() {
    super.initState();
    _checkInternetAndListen();
  }

  
  void _checkInternetAndListen() async {
    
    final initialResult = await Connectivity().checkConnectivity();
    final hasInternet = !initialResult.contains(ConnectivityResult.none);

    if (hasInternet) {
      _goNext();
    } else {
      _showSnackBar();
    }

    
    _subscription =
        Connectivity().onConnectivityChanged.listen((result) async {
      if (!mounted || _navigated) return;

      final hasInternet = !result.contains(ConnectivityResult.none);

      if (hasInternet) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        _goNext();
      } else {
        _showSnackBar();
      }
    });
  }

  void _showSnackBar() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Internet yo'q"),
        duration: Duration(days: 1), 
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _goNext() async {
    if (_navigated) return;
    _navigated = true;

    
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    final savedPhone = box.read("phone_number");

    if (savedPhone != null && savedPhone.isNotEmpty) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const AuthScreen()),
      );
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkblue,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Assets.images.logo.image(height: 41, width: 117),
            const SizedBox(height: 7),
            Assets.images.logo2.image(height: 39, width: 114),
          ],
        ),
      ),
    );
  }
}
