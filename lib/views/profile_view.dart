import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/house_controller.dart';
import '../routes/app_routes.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  void _handleLogout() async {
    final auth = Get.find<AuthController>();
    await auth.logout();
    Get.offAllNamed(AppRoutes.login);
    Future.delayed(const Duration(milliseconds: 300), () {
      Get.snackbar(
        'Success!',
        'Logged out Successfully',
        backgroundColor: const Color(0xFF2E7D32),
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(8),
        borderRadius: 4,
        duration: const Duration(seconds: 2),
        animationDuration: const Duration(milliseconds: 150),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();
    final houseCtrl = Get.find<HouseController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: const Color(0xFF1A237E),
        foregroundColor: Colors.white,
        elevation: 2,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Obx(() {
        final username = auth.username.value;
        final firstChar = username.isNotEmpty ? username[0].toUpperCase() : '?';
        final selectedHouse = houseCtrl.selectedHouse.value;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 16),
              // Avatar huruf pertama username
              CircleAvatar(
                radius: 48,
                backgroundColor: const Color(0xFF1A237E),
                child: Text(
                  firstChar,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Username
              Text(
                username,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              // House dipilih
              if (selectedHouse.isNotEmpty)
                Text(
                  selectedHouse,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A237E),
                  ),
                )
              else
                Text(
                  'Belum memilih house',
                  style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                ),
              const SizedBox(height: 32),
              // Kesan & Pesan card - gaya sama seperti detail karakter
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    children: [
                      _buildRow(
                          'Kesan',
                          'Praktikum TPM sangat menarik dan menantang. '
                              'Banyak ilmu baru didapat terutama dalam '
                              'pengembangan aplikasi mobile menggunakan Flutter.'),
                      const Divider(height: 1, indent: 16, endIndent: 16),
                      _buildRow(
                          'Pesan',
                          'Semoga materi praktikum ke depannya semakin '
                              'berkembang mengikuti teknologi terbaru. '
                              'Terima kasih untuk para asisten yang sudah '
                              'membimbing dengan sabar.'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              // Tombol Logout
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _handleLogout,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[400],
                    foregroundColor: Colors.black87,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  child: const Text('Logout'),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 60,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Color(0xFF1A237E),
                fontSize: 13,
              ),
            ),
          ),
          const Text(': '),
          Expanded(
            child: Text(value, style: const TextStyle(fontSize: 13)),
          ),
        ],
      ),
    );
  }
}
