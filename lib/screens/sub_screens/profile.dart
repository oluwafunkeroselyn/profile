import 'package:flutter/material.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Main App')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // Navigate to HomeScreen with dummy identifier
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const MainApp(),
              ),
            );
          },
          child: const Text('Go to Menu'),
        ),
      ),
    );
  }
}

class ProfileScreen extends StatefulWidget {
  final String name;
  final String email;
  final String username;
  final String phoneNumber;

  const ProfileScreen({
    super.key,
    required this.name,
    required this.email,
    required this.username,
    required this.phoneNumber,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController usernameController;
  late TextEditingController phoneNumberController;
  late TextEditingController bioController;

  final TextEditingController twitterController = TextEditingController();
  final TextEditingController linkedinController = TextEditingController();
  final TextEditingController facebookController = TextEditingController();
  final TextEditingController appleIdController = TextEditingController();

  bool _isEditing = true;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(text: widget.name);
    emailController = TextEditingController(text: widget.email);
    usernameController = TextEditingController(text: widget.username);
    phoneNumberController = TextEditingController(text: widget.phoneNumber);
    bioController =
        TextEditingController(text: 'Passionate Flutter Developer & UI Enthusiast.');

    // Mock social values
    twitterController.text = '@flutterdev';
    linkedinController.text = 'linkedin.com/in/flutterdev';
    facebookController.text = 'facebook.com/flutterdev';
    appleIdController.text = 'john.doe@apple.com';
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    usernameController.dispose();
    phoneNumberController.dispose();
    bioController.dispose();
    twitterController.dispose();
    linkedinController.dispose();
    facebookController.dispose();
    appleIdController.dispose();
    super.dispose();
  }

  void _saveProfile() {
    setState(() {
      _isEditing = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile saved')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 230, 253, 236),
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: Colors.green,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const MainApp()),
          ),
        ),
        actions: [
          if (_isEditing)
            IconButton(
              icon: const Icon(Icons.save),
              onPressed: _saveProfile,
            )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                const CircleAvatar(
                  radius: 100,
                  backgroundImage: AssetImage('assets/images/personal.png'),
                  backgroundColor: Colors.greenAccent,
                ),
                GestureDetector(
                  onTap: () {
                    // Add your camera action here
                  },
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      border: Border.all(color: Colors.black, width: 2),
                    ),
                    child: const Icon(
                      Icons.camera_alt,
                      size: 20,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            _buildField('Name', nameController),
            _buildField('Username', usernameController),
            _buildField('Email', emailController),
            _buildField('Phone Number', phoneNumberController),
            _buildField('Bio', bioController, maxLines: 3),
            const Divider(),
            const SizedBox(height: 20),
            _buildField('Twitter Handle', twitterController),
            _buildField('LinkedIn URL', linkedinController),
            _buildField('Facebook URL', facebookController),
            _buildField('Apple ID', appleIdController),
          ],
        ),
      ),
    );
  }

  Widget _buildField(String label, TextEditingController controller, {int maxLines = 1}) {
    if (_isEditing) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: TextField(
          controller: controller,
          maxLines: maxLines,
          decoration: InputDecoration(
            labelText: label,
            border: const OutlineInputBorder(),
          ),
        ),
      );
    } else {
      return Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(controller.text, style: const TextStyle(fontSize: 16)),
          ],
        ),
      );
    }
  }
}
