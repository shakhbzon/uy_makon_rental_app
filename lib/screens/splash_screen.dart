import 'package:flutter/material.dart';
import 'main_navigation.dart';
import '../utils/theme.dart';

class SplashScreen extends StatefulWidget {
    const SplashScreen({super.key});

    @override
    State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
    late AnimationController _controller;
    late Animation<double> _fadeAnimation;
    late Animation<double> _scaleAnimation;

    @override
    void initState() {
          super.initState();
          _controller = AnimationController(
                  vsync: this,
                  duration: const Duration(milliseconds: 1500),
                );

          _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
                  CurvedAnimation(parent: _controller, curve: Curves.easeIn),
                );

          _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
                  CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
                );

          _controller.forward();

          _navigateToHome();
    }

    _navigateToHome() async {
          await Future.delayed(const Duration(seconds: 3));
          if (mounted) {
                  Navigator.pushReplacement(
                            context,
                            PageRouteBuilder(
                                        pageBuilder: (context, animation, secondaryAnimation) => const MainNavigation(),
                                        transitionsBuilder: (context, animation, secondaryAnimation, child) {
                                                      return FadeTransition(opacity: animation, child: child);
                                        },
                                        transitionDuration: const Duration(milliseconds: 800),
                                      ),
                          );
          }
    }

    @override
    void dispose() {
          _controller.dispose();
          super.dispose();
    }

    @override
    Widget build(BuildContext context) {
          return Scaffold(
                  backgroundColor: Colors.white,
                  body: Center(
                            child: AnimatedBuilder(
                                        animation: _controller,
                                        builder: (context, child) {
                                                      return FadeTransition(
                                                                      opacity: _fadeAnimation,
                                                                      child: Transform.scale(
                                                                                        scale: _scaleAnimation,
                                                                                        child: Column(
                                                                                                            mainAxisAlignment: MainAxisAlignment.center,
                                                                                                            children: [
                                                                                                                                  Container(
                                                                                                                                                          width: 180,
                                                                                                                                                          height: 180,
                                                                                                                                                          decoration: BoxDecoration(
                                                                                                                                                                                    boxShadow: [
                                                                                                                                                                                                                BoxShadow(
                                                                                                                                                                                                                                              color: AppTheme.primaryColor.withOpacity(0.1),
                                                                                                                                                                                                                                              blurRadius: 30,
                                                                                                                                                                                                                                              spreadRadius: 10,
                                                                                                                                                                                                                                            ),
                                                                                                                                                                                                              ],
                                                                                                                                                                                  ),
                                                                                                                                                          child: Image.asset('assets/images/logo.png'),
                                                                                                                                                        ),
                                                                                                                                  const SizedBox(height: 30),
                                                                                                                                  const Text(
                                                                                                                                                          "UY-MAKON",
                                                                                                                                                          style: TextStyle(
                                                                                                                                                                                    fontSize: 28,
                                                                                                                                                                                    fontWeight: FontWeight.bold,
                                                                                                                                                                                    color: AppTheme.primaryColor,
                                                                                                                                                                                    letterSpacing: 2,
                                                                                                                                                                                  ),
                                                                                                                                                        ),
                                                                                                                                  const SizedBox(height: 10),
                                                                                                                                  const Text(
                                                                                                                                                          "Siz kutgan shinamlik",
                                                                                                                                                          style: TextStyle(
                                                                                                                                                                                    fontSize: 14,
                                                                                                                                                                                    color: Colors.grey,
                                                                                                                                                                                    letterSpacing: 1.2,
                                                                                                                                                                                  ),
                                                                                                                                                        ),
                                                                                                                                  const SizedBox(height: 50),
                                                                                                                                  const SizedBox(
                                                                                                                                                          width: 40,
                                                                                                                                                          height: 40,
                                                                                                                                                          child: CircularProgressIndicator(
                                                                                                                                                                                    strokeWidth: 3,
                                                                                                                                                                                    valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
                                                                                                                                                                                  ),
                                                                                                                                                        ),
                                                                                                                                ],
                                                                                                          ),
                                                                                      ),
                                                                    );
                                        },
                                      ),
                          ),
                );
    }
}
