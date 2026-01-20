import 'package:flutter/material.dart';

void main() {
  runApp(const RupyaSafeApp());
}

class RupyaSafeApp extends StatelessWidget {
  const RupyaSafeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RupyaSafe',
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
      ),
      home: const SplashScreen(),
    );
  }
}

// Splash Screen
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const Dashboard()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.account_balance_wallet, size: 80, color: Colors.white),
            SizedBox(height: 16),
            Text(
              "RupyaSafe",
              style: TextStyle(
                  fontSize: 28,
                  color: Colors.white,
                  fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              "Smart Money. Safe Future.",
              style: TextStyle(color: Colors.white70),
            )
          ],
        ),
      ),
    );
  }
}

// Dashboard
class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("RupyaSafe Dashboard"),
        leading: const Padding(
          padding: EdgeInsets.all(6.0),
          child: Icon(Icons.account_balance_wallet, color: Colors.white),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.notifications),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle("Financial Services"),
            _grid([
              _categoryItem(context, 'Loan', Icons.account_balance),
              _categoryItem(context, 'Car Insurance', Icons.directions_car),
              _categoryItem(context, 'Mutual Fund', Icons.show_chart),
              _categoryItem(context, 'Stocks', Icons.trending_up),
            ]),
            const SizedBox(height: 24),
            _sectionTitle("Payments"),
            _grid([
              _categoryItem(context, 'QR UPI Pay', Icons.qr_code),
              _categoryItem(context, 'Mobile Recharge', Icons.phone_android),
              _categoryItem(context, 'Card Payment', Icons.credit_card),
            ]),
            const SizedBox(height: 24),
            _sectionTitle("Quick Actions"),
            _grid([
              _categoryItem(context, 'Tap & Pay', Icons.touch_app),
              _categoryItem(context, 'Rewards', Icons.card_giftcard),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    );
  }

  Widget _grid(List<Widget> items) {
    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      children: items,
    );
  }

  Widget _categoryItem(BuildContext context, String title, IconData iconData) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(iconData, size: 40, color: Colors.green),
            const SizedBox(height: 8),
            Text(title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
