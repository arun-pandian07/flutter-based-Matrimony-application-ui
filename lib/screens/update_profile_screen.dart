import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:matrimonyapp_design/widgets/bottom_nav_bar.dart';
import '../services/notification_service.dart';
import 'home_screen.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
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
      ageController.text = prefs.getString('age') ?? '';
      mobileController.text = prefs.getString('mobile') ?? '';
      emailController.text = prefs.getString('email') ?? '';
      professionController.text = prefs.getString('profession') ?? '';
      educationController.text = prefs.getString('education') ?? '';
      cityController.text = prefs.getString('city') ?? '';
      religionController.text = prefs.getString('religion') ?? '';
      bioController.text = prefs.getString('bio') ?? '';
    });
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    ageController.dispose();
    mobileController.dispose();
    emailController.dispose();
    professionController.dispose();
    educationController.dispose();
    cityController.dispose();
    religionController.dispose();
    bioController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    if (ageController.text.isNotEmpty) {
      try {
        int age = int.parse(ageController.text);
        if (age < 18 || age > 45) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Inconvenient age - must be between 18 and 45'),
              backgroundColor: Colors.red,
            ),
          );
          return;
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please enter a valid age'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('firstName', firstNameController.text);
    await prefs.setString('lastName', lastNameController.text);
    await prefs.setString('age', ageController.text);
    await prefs.setString('mobile', mobileController.text);
    await prefs.setString('email', emailController.text);
    await prefs.setString('profession', professionController.text);
    await prefs.setString('education', educationController.text);
    await prefs.setString('city', cityController.text);
    await prefs.setString('religion', religionController.text);
    await prefs.setString('bio', bioController.text);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Profile saved')));
  }

  void _onNavTap(int index) {
    setState(() {
      _currentNavIndex = index;
    });
    if (index == 0) {
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  InputDecoration _fieldDecoration({required String label, IconData? icon}) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: const Color(0x14FFFFFF),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: Color(0x66FF9BBF),
          width: 2.0,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: Color(0xFFFF69B4), // full pink
          width: 2.5,
        ),
      ),
      contentPadding: const EdgeInsets.symmetric(
        vertical: 12,
        horizontal: 14,
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;
    final containerWidth = isDesktop
        ? 700.0
        : MediaQuery.of(context).size.width * 0.95;

    return Scaffold(
      // appBar: AppBar(
      //   toolbarHeight: 100,
      //   automaticallyImplyLeading: true,
      //   backgroundColor: Colors.blue,
      //   title: Align(
      //     alignment: Alignment.topLeft,
      //     child: Text("Profile"),
      //   ),
      // ),
      body: Container(
        color: Colors.pink.shade50,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: Colors.black.withOpacity(0)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 30),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back_outlined,
                          size: 25,
                          color: Colors.black,
                        ),
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => HomeScreen()),
                        ),
                      ),
                      Text(
                        "Profile",
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 24,
                          //fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Center(child: Icon(Icons.account_circle_outlined, size: 90)),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                      width: double.infinity,
                      child: Container(
                        width: containerWidth,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: Colors.pink.shade300,
                            width: 0.5,
                          ),
                        ),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: TextFormField(
                                      controller: firstNameController,
                                      validator: (v) => v == null || v.isEmpty
                                          ? 'Required'
                                          : null,
                                      decoration: _fieldDecoration(
                                        label: 'First Name',
                                        icon: Icons.person,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: TextFormField(
                                      controller: lastNameController,
                                      validator: (v) => v == null || v.isEmpty
                                          ? 'Required'
                                          : null,
                                      decoration: _fieldDecoration(
                                        label: 'Last Name',
                                        icon: Icons.person_outline,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: TextFormField(
                                      controller: ageController,
                                      keyboardType: TextInputType.number,
                                      decoration: _fieldDecoration(
                                        label: 'Age',
                                        icon: Icons.cake,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: TextFormField(
                                      controller: mobileController,
                                      keyboardType: TextInputType.phone,
                                      decoration: _fieldDecoration(
                                        label: 'Mobile',
                                        icon: Icons.phone,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                controller: emailController,
                                keyboardType: TextInputType.emailAddress,
                                validator: (v) =>
                                    v == null || v.isEmpty ? 'Required' : null,
                                decoration: _fieldDecoration(
                                  label: 'Email',
                                  icon: Icons.email,
                                ),
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                controller: professionController,
                                decoration: _fieldDecoration(
                                  label: 'Profession',
                                  icon: Icons.work,
                                ),
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                controller: educationController,
                                decoration: _fieldDecoration(
                                  label: 'Education',
                                  icon: Icons.school,
                                ),
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                controller: cityController,
                                decoration: _fieldDecoration(
                                  label: 'City',
                                  icon: Icons.location_city,
                                ),
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                controller: religionController,
                                decoration: _fieldDecoration(
                                  label: 'Religion',
                                  icon: Icons.account_balance,
                                ),
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                controller: bioController,
                                maxLines: 4,
                                decoration: _fieldDecoration(
                                  label: 'Bio',
                                  icon: Icons.notes,
                                ),
                              ),
                              const SizedBox(height: 20),
                              SizedBox(
                                width: double.infinity,
                                height: 48,
                                child: GestureDetector(
                                  onTap: () async {
                                    await _save();
                                    await NotificationService.showNotification(
                                      title: "Profile Updated",
                                      body: "Your profile was saved successfully",
                                    );
                                  },
                                  child: Container(
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: Colors.pink.shade50,
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: Colors.pink.withOpacity(0.4),
                                        width: 1,
                                      ),
                                    ),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      "SAVE",
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentNavIndex,
        onTap: _onNavTap,
      ),
    );
  }
}
