
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../profile/screen/profile_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool isSchool = false;
  bool isRegister = false;
  bool passwordVisible = false;
  bool confirmPasswordVisible = false;

  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void changeRole(bool school) {
    setState(() {
      isSchool = school;

      // Student registration is not allowed.
      if (!isSchool) {
        isRegister = false;
      }
    });
  }

  void changeAuthMode(bool register) {
    if (!isSchool && register) return;

    setState(() {
      isRegister = register;
    });
  }

  void handleSubmit() {
    if (!_formKey.currentState!.validate()) return;

    if (!isSchool) {
      // STUDENT LOGIN
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ProfileScreen(),
        ),
      );
    } else if (isRegister) {
      // SCHOOL REGISTRATION
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'School registration form submitted. Connect your API to create the account.',
          ),
        ),
      );
    } else {
      // SCHOOL LOGIN
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const _SchoolDashboardScreen(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth > 900;

        return Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: isDesktop ? 60 : 20,
              vertical: 35,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 1200,
              ),
              child: isDesktop
                  ? Row(
                crossAxisAlignment:
                CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: buildLeftSection(context),
                  ),
                  const SizedBox(width: 60),
                  Expanded(
                    child: buildAuthSection(context),
                  ),
                ],
              )
                  : Column(
                children: [
                  buildLeftSection(context),
                  const SizedBox(height: 30),
                  buildAuthSection(context),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ================= LEFT SECTION =================

  Widget buildLeftSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (MediaQuery.of(context).size.width > 900)
          Container(
            height: 300,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              image: const DecorationImage(
                fit: BoxFit.contain,
                image: AssetImage(
                  'assets/image/shoolboy.jpg',
                ),
              ),
            ),
          ),

        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 10,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFF07E3F),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Text(
            isSchool
                ? 'School Portal'
                : 'Student Portal',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        const SizedBox(height: 25),

        Text(
          isSchool
              ? 'Welcome to School Portal'
              : 'Start Your Scholarship Journey',
          style: GoogleFonts.poppins(
            fontSize: 42,
            fontWeight: FontWeight.bold,
            height: 1.2,
            color: Colors.black,
          ),
        ),

        const SizedBox(height: 18),

        Text(
          isSchool
              ? 'Manage your school account and access the Navo Study platform.'
              : 'Login and continue your scholarship journey with Navo Study platform.',
          style: GoogleFonts.poppins(
            fontSize: 15,
            height: 1.8,
            color: Colors.black54,
          ),
        ),

      ],
    );
  }

  // ================= AUTH SECTION =================

  Widget buildAuthSection(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: Colors.black12,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Select Account Type',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 18),

          // STUDENT / SCHOOL TABS

          Row(
            children: [
              Expanded(
                child: roleButton(
                  title: 'Student',
                  icon: Icons.school_outlined,
                  selected: !isSchool,
                  onTap: () => changeRole(false),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: roleButton(
                  title: 'School',
                  icon: Icons.apartment_outlined,
                  selected: isSchool,
                  onTap: () => changeRole(true),
                ),
              ),
            ],
          ),

          const SizedBox(height: 30),

          Text(
            isRegister ? 'Create School Account' : 'Sign In',
            style: GoogleFonts.poppins(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            isSchool
                ? isRegister
                ? 'Register your school on Navo Study'
                : 'Login to your school account'
                : 'Login to continue your scholarship journey',
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: Colors.black54,
            ),
          ),

          const SizedBox(height: 28),

          Form(
            key: _formKey,
            child: Column(
              children: [
                // SCHOOL NAME
                if (isSchool && isRegister) ...[
                  buildField(
                    controller: nameController,
                    hint: 'School Name',
                    icon: Icons.apartment,
                  ),
                  const SizedBox(height: 18),
                ],

                // SCHOOL CONTACT PERSON NAME
                if (isSchool && isRegister) ...[
                  buildField(
                    controller: phoneController,
                    hint: 'Contact Person / Phone Number',
                    icon: Icons.phone_outlined,
                    isPhone: true,
                  ),
                  const SizedBox(height: 18),
                ],

                // EMAIL
                buildField(
                  controller: emailController,
                  hint: 'Email Address',
                  icon: Icons.email_outlined,
                  isEmail: true,
                ),

                const SizedBox(height: 18),

                // PHONE FOR SCHOOL REGISTRATION
                // Already collected in the contact field above.

                // PASSWORD
                buildField(
                  controller: passwordController,
                  hint: 'Password',
                  icon: Icons.lock_outline,
                  isPassword: true,
                ),

                // CONFIRM PASSWORD
                if (isSchool && isRegister) ...[
                  const SizedBox(height: 18),

                  buildField(
                    controller: confirmPasswordController,
                    hint: 'Confirm Password',
                    icon: Icons.lock_outline,
                    isConfirmPassword: true,
                  ),
                ],
              ],
            ),
          ),

          const SizedBox(height: 25),

          // SUBMIT BUTTON

          SizedBox(
            width: double.infinity,
            height: 58,
            child: ElevatedButton(
              onPressed: handleSubmit,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF3B66F5),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                isRegister ? 'Create School Account' : 'Sign In',
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),

          const SizedBox(height: 22),

          // SCHOOL REGISTER / LOGIN SWITCH

          if (isSchool)
            Center(
              child: Wrap(
                alignment: WrapAlignment.center,
                children: [
                  Text(
                    isRegister
                        ? 'Already have an account? '
                        : "Don't have a school account? ",
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: Colors.black54,
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      changeAuthMode(!isRegister);
                    },
                    child: Text(
                      isRegister ? 'Sign In' : 'Register Now',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        color: const Color(0xFF3B66F5),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

          // STUDENT HAS LOGIN ONLY

          if (!isSchool)
            Center(
              child: Text(
                'Student Registration is managed by your school.',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: Colors.black54,
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ================= ROLE BUTTON =================

  Widget roleButton({
    required String title,
    required IconData icon,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 17,
        ),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFF3B66F5).withOpacity(0.08)
              : Colors.grey.shade50,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: selected
                ? const Color(0xFF3B66F5)
                : Colors.black12,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: selected
                  ? const Color(0xFF3B66F5)
                  : Colors.black54,
              size: 28,
            ),

            const SizedBox(height: 7),

            Text(
              title,
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                color: selected
                    ? const Color(0xFF3B66F5)
                    : Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= INPUT FIELD =================

  Widget buildField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool isPassword = false,
    bool isConfirmPassword = false,
    bool isEmail = false,
    bool isPhone = false,
  }) {
    bool obscure = isPassword || isConfirmPassword;

    return TextFormField(
      controller: controller,
      obscureText: obscure
          ? (isConfirmPassword
          ? !confirmPasswordVisible
          : !passwordVisible)
          : false,
      keyboardType: isEmail
          ? TextInputType.emailAddress
          : isPhone
          ? TextInputType.phone
          : TextInputType.text,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return '$hint is required';
        }

        if (isEmail &&
            !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                .hasMatch(value.trim())) {
          return 'Enter a valid email address';
        }

        if (isPhone &&
            value.replaceAll(RegExp(r'[^0-9]'), '').length < 10) {
          return 'Enter a valid phone number';
        }

        if (isPassword && value.length < 6) {
          return 'Password must be at least 6 characters';
        }

        if (isConfirmPassword &&
            value != passwordController.text) {
          return 'Passwords do not match';
        }

        return null;
      },
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.poppins(
          fontSize: 13,
          color: Colors.black45,
        ),
        prefixIcon: Icon(
          icon,
          color: Colors.black54,
        ),
        suffixIcon: obscure
            ? IconButton(
          onPressed: () {
            setState(() {
              if (isConfirmPassword) {
                confirmPasswordVisible =
                !confirmPasswordVisible;
              } else {
                passwordVisible = !passwordVisible;
              }
            });
          },
          icon: Icon(
            (isConfirmPassword
                ? confirmPasswordVisible
                : passwordVisible)
                ? Icons.visibility_off
                : Icons.visibility,
          ),
        )
            : null,
        filled: true,
        fillColor: Colors.grey.shade100,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 20,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: Color(0xFF3B66F5),
          ),
        ),
      ),
    );
  }
}

// ================= SCHOOL DASHBOARD =================
// Replace this temporary screen with your actual
// School Dashboard screen when it is ready.

class _SchoolDashboardScreen extends StatelessWidget {
  const _SchoolDashboardScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('School Dashboard'),
        backgroundColor: const Color(0xFF3B66F5),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Text(
          'Welcome to School Dashboard',
          style: GoogleFonts.poppins(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
