import 'package:flutter/material.dart';
import 'package:himanesh_medical_center/components/custom_topbar.dart';
import 'package:himanesh_medical_center/core/constants/img_const.dart';
import 'package:line_icons/line_icons.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),
      appBar: const CustomAppBar(
        title: "Profile",
        isBack: false,
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF7FB2CD), Color(0xFF3B9FD5)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.all(20),
            child: const Row(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: AssetImage(appLogo),
                ),
                SizedBox(width: 18),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "John Doe",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "john.doe@gmail.com",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Icon(Icons.medical_information_outlined,
                              color: Colors.white, size: 16),
                          SizedBox(width: 6),
                          Text(
                            "Health ID: HMC123456",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          _buildSectionTitle("Quick Access"),
          const SizedBox(height: 8),
          _buildPremiumTile(
            icon: LineIcons.flask,
            iconColor: Colors.deepPurpleAccent,
            title: "My Lab Tests",
            subtitle: "View booked and completed lab tests",
            onTap: () {},
          ),
          _buildPremiumTile(
            icon: LineIcons.calendarCheck,
            iconColor: Colors.indigoAccent,
            title: "Appointments",
            subtitle: "Upcoming health checkups",
            onTap: () {},
          ),
          _buildPremiumTile(
            icon: LineIcons.file,
            iconColor: Colors.teal,
            title: "Test Reports",
            subtitle: "Download and share reports",
            onTap: () {},
          ),

          const SizedBox(height: 28),

          // ⚙️ Account Settings
          _buildSectionTitle("Account Settings"),
          const SizedBox(height: 8),
          _buildPremiumTile(
            icon: LineIcons.userEdit,
            iconColor: Colors.blueAccent,
            title: "Edit Profile",
            subtitle: "Update personal details",
            onTap: () {},
          ),
          _buildPremiumTile(
            icon: LineIcons.mapMarker,
            iconColor: Colors.cyan,
            title: "Manage Addresses",
            subtitle: "Edit saved locations",
            onTap: () {},
          ),
          _buildPremiumTile(
            icon: LineIcons.creditCard,
            iconColor: Colors.greenAccent.shade700,
            title: "Payment Methods",
            subtitle: "Manage payment options",
            onTap: () {},
          ),

          const SizedBox(height: 28),

          // 💬 Support
          _buildSectionTitle("Support"),
          const SizedBox(height: 8),
          _buildPremiumTile(
            icon: LineIcons.headset,
            iconColor: Colors.orangeAccent,
            title: "Help & Support",
            subtitle: "Get assistance from our care team",
            onTap: () {},
          ),
          _buildPremiumTile(
            icon: LineIcons.infoCircle,
            iconColor: Colors.pinkAccent,
            title: "About Himanesh Medical Center",
            subtitle: "Know more about us",
            onTap: () {},
          ),

          const SizedBox(height: 30),

          // 🔓 Logout
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 10),
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.logout_rounded, color: Colors.white),
              label: const Text(
                "Logout",
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 16),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE63946),
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                elevation: 5,
              ),
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  // 🩶 Section Title
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 6),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w700,
          color: Color(0xFF102A43),
        ),
      ),
    );
  }

  // 💠 Premium ListTile Widget
  Widget _buildPremiumTile({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.08),
              blurRadius: 6,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [iconColor.withOpacity(0.8), iconColor],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              padding: const EdgeInsets.all(12),
              child: Icon(icon, color: Colors.white, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                      color: Color(0xFF102A43),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded,
                size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
