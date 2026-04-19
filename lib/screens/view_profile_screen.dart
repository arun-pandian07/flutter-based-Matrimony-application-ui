import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:matrimonyapp_design/widgets/bottom_nav_bar.dart';
import '../services/notification_service.dart';
import 'home_screen.dart';

class ViewProfileScreen extends StatefulWidget {
  const ViewProfileScreen({super.key});

  @override
  State<ViewProfileScreen> createState() => _ViewProfileScreenState();
}

class _ViewProfileScreenState extends State<ViewProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  int _currentNavIndex = 1;

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final ageController = TextEditingController();
  final mobileController = TextEditingController();
  final emailController = TextEditingController();
  final professionController = TextEditingController();
  final educationController = TextEditingController();
  final cityController = TextEditingController();
  final religionController = TextEditingController();
  final bioController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadFromPrefs();
  }

  Future<void> _loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      firstNameController.text = prefs.getString('firstName') ?? '';
      lastNameController.text = prefs.getString('lastName') ?? '';
      emailController.text = prefs.getString('email') ?? '';
      
      ageController.text = prefs.getString('age') ?? '';
      mobileController.text = prefs.getString('mobile') ?? '';
      professionController.text = prefs.getString('profession') ?? '';
      educationController.text = prefs.getString('education') ?? '';
      cityController.text = prefs.getString('city') ?? '';
      religionController.text = prefs.getString('religion') ?? '';
      bioController.text = prefs.getString('bio') ?? '';
    });
  }

  void _onNavTap(int index) {
    setState(() => _currentNavIndex = index);

    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      appBar: AppBar(
        title: const Text('My Profile'),
        backgroundColor: const Color(0xFFFF6B00),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionHeader('Personal Information'),
                _buildReadOnlyField('First Name', firstNameController),
                _buildReadOnlyField('Last Name', lastNameController),
                _buildReadOnlyField('Email', emailController),
                const SizedBox(height: 20),
                
                _buildSectionHeader('Additional Information'),
                _buildEmptyField('Age', ageController, 'Enter your age'),
                _buildEmptyField('Mobile Number', mobileController, 'Enter your mobile number'),
                _buildEmptyField('Profession', professionController, 'Enter your profession'),
                _buildEmptyField('Education', educationController, 'Enter your education'),
                _buildEmptyField('City', cityController, 'Enter your city'),
                _buildEmptyField('Religion', religionController, 'Enter your religion'),
                _buildEmptyField('Bio', bioController, 'Tell us about yourself', maxLines: 3),
                
                const SizedBox(height: 30),
                
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.orange.shade200),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.orange.shade700, size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Personal information cannot be edited here. Use Update Profile from menu to edit all fields.',
                          style: TextStyle(
                            color: Colors.orange.shade700,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentNavIndex,
        onTap: _onNavTap,
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Color(0xFFFF6B00),
        ),
      ),
    );
  }

  Widget _buildReadOnlyField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        enabled: false,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.grey.shade100,
          labelStyle: const TextStyle(color: Color(0xFFFF6B00)),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFFF9BBF), width: 1.0),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFFF9BBF), width: 1.0),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFFF69B4), width: 1.5),
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        ),
      ),
    );
  }

  Widget _buildEmptyField(String label, TextEditingController controller, String hint, {int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        enabled: false,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          hintText: controller.text.isEmpty ? hint : null,
          filled: true,
          fillColor: controller.text.isEmpty ? Colors.grey.shade50 : Colors.white,
          labelStyle: const TextStyle(color: Color(0xFFFF6B00)),
          hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: controller.text.isEmpty ? Colors.grey.shade300 : const Color(0xFFFF9BBF), 
              width: 1.0
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: controller.text.isEmpty ? Colors.grey.shade300 : const Color(0xFFFF9BBF), 
              width: 1.0
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFFF69B4), width: 1.5),
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        ),
      ),
    );
  }
}
