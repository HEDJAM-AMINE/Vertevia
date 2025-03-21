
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
  final TextEditingController _codeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        children: [
          /// الخلفية مع تأثير التظليل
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

          /// حقل إدخال الكود
          Positioned(
            top: screenHeight * 0.60, // إنزاله للأسفل أكثر
            left: screenWidth * 0.05,
            right: screenWidth * 0.05,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.white.withOpacity(0.9),
              ),
              child: TextField(
                controller: _codeController,
                obscureText: _isObscured,
                style: GoogleFonts.lora(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                ),
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                  prefixIcon: SizedBox(
                    width: 50, // جعل أيقونة الإدخال ثابتة الحجم
                    child: Icon(
                      Icons.vpn_key_rounded,
                      color: Color(0xFF0D986A),
                      size: 24, // حجم ثابت
                    ),
                  ),
                  hintText: 'Enter Access Code',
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

          /// زر تسجيل الدخول
          Positioned(
            top: screenHeight * 0.72, // إنزاله للأسفل أكثر بحيث يكون منفصلاً
            left: screenWidth * 0.05,
            right: screenWidth * 0.05,
            child: InkWell(
              onTap: () {
                if (_codeController.text.isNotEmpty) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SensorDashboard()),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Please enter a valid access code',
                        style: GoogleFonts.lora(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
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
                }
              },
              borderRadius: BorderRadius.circular(15),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  gradient: LinearGradient(
                    colors: [Color(0xFF0D986A), Color(0xFF0D986A)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Center(
                  child: Text(
                    'Continue',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: screenWidth * 0.05,
                      fontWeight: FontWeight.w600,
                      shadows: [
                        Shadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 10,
                          offset: Offset(2, 2),
                        ),
                      ],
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
