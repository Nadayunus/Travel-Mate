import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:travel_app_demo/controller/prof.dart';
import 'package:travel_app_demo/view/login.dart';
import 'package:travel_app_demo/widgets/image_upload.dart';

class ProfileScreen extends StatefulWidget {
  @override
  State<ProfileScreen> createState() => ProfileScreenState();
}
class ProfileScreenState extends State<ProfileScreen> {
  bool isDarkMode = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProfileController>(context, listen: false).loadUserData();
    });
  }
  void showImagePicker(BuildContext context, ProfileController controller) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Update Profile Picture',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            ImageUploadCard(
              imageFile: null,
              onImageChanged: (File? imageFile) {
                Navigator.pop(context);
                if (imageFile != null) {
                  controller.uploadProfileImage(imageFile);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
  Widget DefaultIcon(bool isDarkMode) {
    return Icon(
      Icons.person,
      size: 40,
      color: isDarkMode ? Colors.white70 : Colors.grey,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileController>(
      builder: (context, controller, child) {
        return Scaffold(
          backgroundColor: isDarkMode ? Color(0xFF0F0F0F) : Color(0xFFFAFAFA),
          body: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isDarkMode
                          ? [Color(0xFF667eea), Color(0xFF764ba2)]
                          : [Color.fromARGB(255, 53, 105, 151), Color.fromARGB(255, 86, 180, 182)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                  ),
                  child: SafeArea(
                    child: Stack(
                      children: [
                        Positioned(
                          top: 16,
                          right: 16,
                          child: Row(
                            children: [
                              IconButton(
                                icon: Icon(Icons.dark_mode_outlined, color: Colors.white),
                                onPressed: () {
                                  setState(() {
                                    isDarkMode = !isDarkMode;
                                  });
                                },
                              ),
                              IconButton(
                                icon: Icon(Icons.settings_outlined, color: Colors.white),
                                onPressed: () {},
                              ),
                            ],
                          ),
                        ),
                        Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              GestureDetector(
                                onTap: () => showImagePicker(context, controller),
                                child: Stack(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(3),
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [Colors.white, Colors.white54],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Container(
                                        width: 80,
                                        height: 80,
                                        decoration: BoxDecoration(
                                          color: isDarkMode ? Color(0xFF1E1E1E) : Colors.white,
                                          shape: BoxShape.circle,
                                        ),
                                        child: controller.isUploading
                                            ? Center(
                                                child: CircularProgressIndicator(
                                                  strokeWidth: 2,
                                                  valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                                                ),
                                              )
                                            : controller.profileImageUrl != null
                                                ? ClipOval(
                                                    child: Image.network(
                                                      controller.profileImageUrl!,
                                                      fit: BoxFit.cover,
                                                      errorBuilder: (context, error, stackTrace) =>
                                                          DefaultIcon(isDarkMode),
                                                    ),
                                                  )
                                                : DefaultIcon(isDarkMode),
                                      ),
                                    ),
                                    if (!controller.isUploading)
                                      Positioned(
                                        bottom: 0,
                                        right: 0,
                                        child: Container(
                                          width: 24,
                                          height: 24,
                                          decoration: BoxDecoration(
                                            color: Colors.blue,
                                            shape: BoxShape.circle,
                                            border: Border.all(color: Colors.white, width: 2),
                                          ),
                                          child: Icon(Icons.edit, color: Colors.white, size: 12),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 16),
                              Text(
                                controller.currentUser?.name ?? 'Loading...',
                                style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                              ),
                              SizedBox(height: 4),
                              Text(
                                controller.currentUser?.email ?? 'Loading...',
                                style: TextStyle(color: Colors.white70, fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                  const SizedBox(height: 18),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'ACCOUNT SETTINGS',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: isDarkMode
                                ? Colors.white70
                                : Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 12),
                        buildModernOption(
                          icon: Icons.notifications_active_outlined,
                          title: 'Notifications',
                          subtitle: 'Control your notification preferences',
                          gradient: const [
                            Color.fromARGB(255, 245, 120, 136),
                            Color.fromARGB(255, 255, 180, 182)
                          ],
                        ),
                        const SizedBox(height: 12),
                        buildModernOption(
                          icon: Icons.settings_outlined,
                          title: 'App Settings',
                          subtitle: 'Customize your app experience',
                          gradient: const [
                            Color.fromARGB(255, 71, 128, 179),
                            Color.fromARGB(255, 119, 240, 247)
                          ],
                        ),
                        const SizedBox(height: 12),
                        buildModernOption(
                          icon: Icons.security_outlined,
                          title: 'Privacy & Security',
                          subtitle: 'Manage your privacy settings',
                          gradient: const [
                            Color.fromARGB(255, 37, 193, 164),
                            Color.fromARGB(255, 156, 243, 227)
                          ],
                        ),
                        const SizedBox(height: 12),
                        buildModernOption(
                          icon: Icons.payment_outlined,
                          title: 'Payment Methods',
                          subtitle: 'Add or update payment options',
                          gradient: const [
                            Color.fromARGB(255, 241, 92, 137),
                            Color.fromARGB(255, 252, 194, 211)
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: isDarkMode
                            ? [const Color(0xFF2c3e50), const Color(0xFF3498db)]
                            : [
                                const Color.fromARGB(255, 55, 136, 206),
                                const Color.fromARGB(255, 92, 233, 240)
                              ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blue.withOpacity(0.3),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.help_outline,
                            color: Colors.white, size: 30),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                'Need Help?',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Contact our support team for assistance',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: const Text(
                            'Contact',
                            style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.all(16),
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async {
                        await controller.logout();
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Login()));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isDarkMode
                            ? const Color.fromARGB(255, 53, 138, 175)
                            : const Color.fromARGB(255, 41, 108, 159),
                        foregroundColor: const Color.fromARGB(255, 249, 249, 250),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.logout, size: 20),
                          SizedBox(width: 8),
                          Text(
                            'Logout',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    ); 
  }
   Widget buildModernOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required List<Color> gradient,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        gradient: LinearGradient(
          colors: gradient,
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        boxShadow: [
          BoxShadow(
            color: gradient.first.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 12,
          ),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    );
  }
}
