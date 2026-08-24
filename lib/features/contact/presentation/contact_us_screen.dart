import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/core.dart';

class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();
  String? _selectedCourse;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),
                    _buildHeroBanner(),
                    const SizedBox(height: 20),
                    _buildFormSection(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          const Spacer(),
        ],
      ),
    );
  }

  Widget _buildHeroBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.grey200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Ready to Start Learning',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      "We're here to help! Complete the form below, and we'll respond within 24 hours.",
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 14),
                    // Get in Touch button
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.orange,
                        foregroundColor: AppColors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Get in Touch',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              // Decorative "Contact Us" text
              Padding(
                padding: const EdgeInsets.only(top: 0),
                child: Column(
                  children: [
                    Text(
                      'Contact',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w400,
                        color: AppColors.grey800,
                        height: 1.0,
                        fontFamily: 'Brush Script MT',
                      ),
                    ),
                    Text(
                      'Us',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w400,
                        color: AppColors.grey800,
                        height: 1.0,
                        fontFamily: 'Brush Script MT',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFormSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Send us a Message',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            // Name
            _formField(
              controller: _nameController,
              hint: 'Your Name',
              icon: Icons.person_outline,
              validator: (v) => v == null || v.isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 14),
            // Phone
            _formField(
              controller: _phoneController,
              hint: 'Phone Number',
              icon: Icons.phone_outlined,
              keyboardType: TextInputType.phone,
              validator: (v) => v == null || v.isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 14),
            // Email
            _formField(
              controller: _emailController,
              hint: 'Email Address',
              icon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              validator: (v) => v == null || v.isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 14),
            // Course dropdown
            Container(
              height: 52,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.grey200),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedCourse,
                  isExpanded: true,
                  hint: const Text(
                    'Select Course',
                    style: TextStyle(color: AppColors.grey400, fontSize: 14),
                  ),
                  icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.grey400),
                  items: const [
                    DropdownMenuItem(value: 'basic', child: Text('Basic Computer')),
                    DropdownMenuItem(value: 'office', child: Text('Office Work (IT)')),
                    DropdownMenuItem(value: 'freelancing', child: Text('Freelancing')),
                    DropdownMenuItem(value: 'uiux', child: Text('UX/UI Designing')),
                    DropdownMenuItem(value: 'web', child: Text('Web Development')),
                    DropdownMenuItem(value: 'app', child: Text('App Development')),
                    DropdownMenuItem(value: 'app_no_code', child: Text('App Dev Without Coding')),
                    DropdownMenuItem(value: 'web_no_code', child: Text('Web Dev Without Coding')),
                    DropdownMenuItem(value: 'digital', child: Text('Digital Marketing')),
                    DropdownMenuItem(value: 'graphic', child: Text('Graphic Designing')),
                    DropdownMenuItem(value: 'video', child: Text('Video Editing')),
                    DropdownMenuItem(value: 'seo', child: Text('SEO')),
                    DropdownMenuItem(value: 'cyber', child: Text('Cyber Security')),
                    DropdownMenuItem(value: 'ml', child: Text('Machine Learning')),
                    DropdownMenuItem(value: 'iot', child: Text('Internet of Things (IoT)')),
                    DropdownMenuItem(value: 'programming', child: Text('Programming')),
                    DropdownMenuItem(value: 'ecommerce', child: Text('E-Commerce')),
                    DropdownMenuItem(value: 'trading', child: Text('Trading')),
                    DropdownMenuItem(value: 'taxation', child: Text('Taxation')),
                    DropdownMenuItem(value: 'truck', child: Text('Truck Dispatching')),
                    DropdownMenuItem(value: 'software', child: Text('Software Development')),
                    DropdownMenuItem(value: 'youtube', child: Text('Youtuber Course')),
                    DropdownMenuItem(value: 'architecture', child: Text('Home Architecture')),
                    DropdownMenuItem(value: 'wordpress', child: Text('WordPress Development')),
                    DropdownMenuItem(value: 'ai_tools', child: Text('AI Tools')),
                  ],
                  onChanged: (v) => setState(() => _selectedCourse = v),
                ),
              ),
            ),
            const SizedBox(height: 14),
            // Message
            _formField(
              controller: _messageController,
              hint: 'Your Message',
              icon: Icons.chat_bubble_outline,
              maxLines: 4,
            ),
            const SizedBox(height: 22),
            // Send button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final name = _nameController.text;
                    final phone = _phoneController.text;
                    final email = _emailController.text;
                    final course = _selectedCourse ?? 'Not selected';
                    final message = _messageController.text;
                    final messenger = ScaffoldMessenger.of(context);

                    final Uri emailUri = Uri(
                      scheme: 'mailto',
                      path: 'info.TheComputerCourse@gmail.com',
                      query: 'subject=Contact Form - $name&body=Name: $name%0APhone: $phone%0AEmail: $email%0ACourse: $course%0AMessage: $message',
                    );

                    try {
                      await launchUrl(emailUri);
                    } catch (_) {
                      messenger.showSnackBar(
                        const SnackBar(content: Text('Could not open email app')),
                      );
                    }
                  }
                },
                icon: const Icon(Icons.send, size: 18),
                label: const Text('Send Message'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _formField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: AppColors.grey400, fontSize: 14),
        prefixIcon: Icon(icon, color: AppColors.grey400, size: 20),
        filled: true,
        fillColor: AppColors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.grey200),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.grey200),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
      ),
    );
  }
}
