import 'package:flutter/material.dart';
import 'transfer_screen.dart';
import 'history_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Background Image (The Temple Artwork)
          Container(
            height: double.infinity,
            width: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  'assets/aba_bg.jpg',
                ), // Make sure this is in your pubspec.yaml
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 2. Dark Gradient Overlay for readability
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.4),
                  Colors.black.withOpacity(0.8),
                ],
              ),
            ),
          ),

          // 3. Main Content
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  const SizedBox(height: 25),
                  _buildBalanceCard(context),
                  const SizedBox(height: 25),
                  _buildMenuGrid(context),
                  const SizedBox(height: 25),
                  const Text(
                    "News & Promotions",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _buildPromoBanner(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Top Section: Profile and Icons
  Widget _buildHeader() {
    return Row(
      children: [
        const CircleAvatar(
          radius: 25,
          backgroundColor: Colors.white24,
          child: Icon(
            Icons.person,
            color: Colors.white,
          ), // Replace with Image if available
        ),
        const SizedBox(width: 12),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "ជំរាបសួរ!",
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
            Text(
              "aba_bank_clone_team_hacking",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const Spacer(),
        _headerIcon(Icons.chat_bubble_outline),
        _headerIcon(Icons.notifications_none),
        _headerIcon(Icons.qr_code_scanner),
      ],
    );
  }

  Widget _headerIcon(IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(left: 15),
      child: Icon(icon, color: Colors.white, size: 26),
    );
  }

  // The Beige Balance Card
  Widget _buildBalanceCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFD2B48C).withOpacity(0.85), // Beige glass effect
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "\$ 1,250.50",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "Savings Account",
                    style: TextStyle(color: Colors.black54),
                  ),
                ],
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.visibility_off_outlined),
              ),
            ],
          ),
          const Divider(color: Colors.black26, height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _balanceAction(Icons.download, "Receive"),
              _balanceAction(Icons.upload, "Send"),
              GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HistoryScreen(),
                  ),
                ),
                child: _balanceAction(Icons.history, "History"),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _balanceAction(IconData icon, String label) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: Colors.black12,
          child: Icon(icon, color: Colors.black87),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  // The 3x2 Grid for main features
  Widget _buildMenuGrid(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      children: [
        _menuItem(context, "Accounts", Icons.account_balance_wallet, null),
        _menuItem(context, "Cards", Icons.credit_card, null),
        _menuItem(
          context,
          "Transfers",
          Icons.swap_horiz,
          const TransferScreen(),
        ),
        _menuItem(context, "Payments", Icons.receipt_long, null),
        _menuItem(context, "ABA Pay", Icons.qr_code, null),
        _menuItem(context, "ABA Places", Icons.location_on, null),
      ],
    );
  }

  Widget _menuItem(
    BuildContext context,
    String title,
    IconData icon,
    Widget? destination,
  ) {
    return InkWell(
      onTap: () {
        if (destination != null) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => destination),
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.5),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.white10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.cyanAccent, size: 32),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPromoBanner() {
    return Container(
      height: 160,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white12,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Center(
        child: Text(
          "Promo Image Slider Here",
          style: TextStyle(color: Colors.white38),
        ),
      ),
    );
  }
}
