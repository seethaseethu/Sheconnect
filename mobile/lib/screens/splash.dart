import 'package:flutter/material.dart';
import '../theme.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: 1400));
    _controller.forward();
    Future.delayed(Duration(milliseconds: 1600), (){
      Navigator.of(context).pushReplacementNamed('/onboarding');
    });
  }

  @override
  void dispose(){
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        color: SheConnectColors.lavender,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ScaleTransition(
              scale: CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(32)),
                child: Center(child: Text('SheConnect', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: SheConnectColors.primary))),
              ),
            ),
            SizedBox(height: 16),
            Text('Connect. Learn. Grow.', style: TextStyle(color: SheConnectColors.text, fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
