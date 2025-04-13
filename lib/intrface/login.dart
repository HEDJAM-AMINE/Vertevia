import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'reel_temp.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isObscured = true;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isValidEmail(String email) {
    final RegExp emailRegex = RegExp(
      r'^[a-z-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-z-]{2,}$',
    );
    return emailRegex.hasMatch(email);
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('images/223.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          /// حقل إدخال البريد الإلكتروني
          Positioned(
            top: screenHeight * 0.40,
            left: screenWidth * 0.05,
            right: screenWidth * 0.05,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.white.withOpacity(0.9),
              ),
              child: TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                style: GoogleFonts.lora(fontSize: 18, color: Colors.black),
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                  prefixIcon: Icon(Icons.email, color: Color(0xFF0D986A)),
                  hintText: 'Enter Email',
                  hintStyle: GoogleFonts.lora(color: Colors.grey[700]),
                ),
              ),
            ),
          ),

          /// حقل إدخال كلمة المرور
          Positioned(
            top: screenHeight * 0.50,
            left: screenWidth * 0.05,
            right: screenWidth * 0.05,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.white.withOpacity(0.9),
              ),
              child: TextField(
                controller: _passwordController,
                obscureText: _isObscured,
                style: GoogleFonts.lora(fontSize: 18, color: Colors.black),
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                  prefixIcon: Icon(Icons.lock, color: Color(0xFF0D986A)),
                  hintText: 'Enter Password',
                  hintStyle: GoogleFonts.lora(color: Colors.grey[700]),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isObscured
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: Color(0xFF0D986A),
                    ),
                    onPressed: () => setState(() => _isObscured = !_isObscured),
                  ),
                ),
              ),
            ),
          ),

          /// زر تسجيل الدخول بالبريد الإلكتروني
          Positioned(
            top: screenHeight * 0.62,
            left: screenWidth * 0.05,
            right: screenWidth * 0.05,
            child: InkWell(
              onTap: () {
                String email = _emailController.text.trim();
                String password = _passwordController.text;

                if (email.isEmpty || password.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Please enter a valid email and password',
                        style: GoogleFonts.lora(color: Colors.white),
                      ),
                      backgroundColor: Color(0xFF0D986A).withOpacity(0.9),
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      margin: EdgeInsets.all(20),
                      duration: Duration(seconds: 2),
                    ),
                  );
                } else if (!_isValidEmail(email)) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Invalid email format. Use: example123@gmail.com',
                        style: GoogleFonts.lora(color: Colors.white),
                      ),
                      backgroundColor: Colors.red.withOpacity(0.9),
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      margin: EdgeInsets.all(20),
                      duration: Duration(seconds: 2),
                    ),
                  );
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SensorDashboard()),
                  );
                }
              },
              borderRadius: BorderRadius.circular(15),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Color(0xFF0D986A),
                ),
                child: Center(
                  child: Text(
                    'Login',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: screenWidth * 0.05,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


