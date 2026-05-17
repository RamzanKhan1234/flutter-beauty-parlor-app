import 'package:flutter/material.dart';
import 'package:beauty_palor_app/features/admin/screens/appointments/admin_appointments_screen.dart';
import 'package:beauty_palor_app/features/admin/screens/categories/admin_categories_screen.dart';
import 'package:beauty_palor_app/features/admin/screens/services/admin_services_screen.dart';
import 'package:beauty_palor_app/features/admin/screens/slots/admin_slots_screen.dart';

import '../../../auth/controllers/auth_controller.dart';
import '../../../auth/screens/login_screen.dart';
import '../../../auth/screens/change_password_screen.dart';

class AdminHomeScreen extends StatelessWidget {
  const AdminHomeScreen({super.key});

  Future<void> logout(BuildContext context) async {
    await AuthController.logout();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F6FB),

      /// 🌟 PREMIUM APPBAR
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Admin Dashboard",
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 0.8),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xff8360c3), Color(0xff2ebf91)],
            ),
          ),
        ),
        actions: [
          IconButton(
            tooltip: "Logout",
            icon: const Icon(Icons.logout),
            onPressed: () => _confirmLogout(context),
          ),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          /// DASHBOARD HEADER
          const Text(
            "Manage your application",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          const Text(
            "Quick access to all admin controls",
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 24),

          /// DASHBOARD GRID
          GridView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1.05,
            ),
            children: [
              _dashboardCard(
                context,
                title: "Appointments",
                icon: Icons.event,
                gradient: const [Color(0xff667eea), Color(0xff764ba2)],
                page: const AdminAppointmentsScreen(),
              ),
              _dashboardCard(
                context,
                title: "Categories",
                icon: Icons.category,
                gradient: const [Color(0xfff7971e), Color(0xffffd200)],
                page: const AdminCategoriesScreen(),
              ),
              _dashboardCard(
                context,
                title: "Services",
                icon: Icons.miscellaneous_services,
                gradient: const [Color(0xff43cea2), Color(0xff185a9d)],
                page: const AdminServicesScreen(),
              ),
              _dashboardCard(
                context,
                title: "Slots",
                icon: Icons.schedule,
                gradient: const [Color(0xff8360c3), Color(0xff2ebf91)],
                page: const AdminSlotsScreen(),
              ),
              _dashboardCard(
                context,
                title: "Change Password",
                icon: Icons.lock_outline,
                gradient: const [Color(0xffee0979), Color(0xffff6a00)],
                page: const ChangePasswordScreen(),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// 🔐 LOGOUT CONFIRMATION
  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          "Logout",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: const Text("Are you sure you want to logout?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            onPressed: () {
              Navigator.pop(context);
              logout(context);
            },
            child: const Text("Logout"),
          ),
        ],
      ),
    );
  }

  /// 💎 DASHBOARD CARD
  Widget _dashboardCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required List<Color> gradient,
    required Widget page,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: gradient,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.15),
              blurRadius: 20,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(.25),
                ),
                child: Icon(icon, color: Colors.white),
              ),
              const Spacer(),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
