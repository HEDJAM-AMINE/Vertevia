import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:ui';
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

          /// تأثير الـ Blur يبدأ قبل المنتصف وينتهي قبل النهاية مع زوايا دائرية
          Positioned(
            top: screenHeight * 0.35,
            left: screenWidth * 0.05,
            right: screenWidth * 0.05,
            bottom: screenHeight * 0.10,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 25),
                child: Container(
                  width: screenWidth * 0.9,
                  padding: EdgeInsets.symmetric(vertical: 40, horizontal: 30),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// نص "Sign In" بحجم كبير في الأعلى
                      Align(
                        alignment: Alignment.topLeft,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            SizedBox(height: 5),
                            Text(
                              'Sign In',
                              style: GoogleFonts.poppins(
                                fontSize: screenWidth * 0.08,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            /* SizedBox(height: 5),
                            Text(
                              'VERTéVIA',
                              style: GoogleFonts.playfairDisplay(
                                fontSize: screenWidth * 0.07,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF0D986A),
                              ),
                            ),*/
                          ],
                        ),
                      ),

                      Spacer(),

                      /// حقل إدخال الكود في منتصف البلور
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: screenWidth * 0.05,
                        ),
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
                              prefixIcon: Icon(
                                Icons.vpn_key_rounded,
                                color: Color(0xFF0D986A),
                              ),
                              hintText: 'Enter Access Code',
                              hintStyle: GoogleFonts.lora(
                                color: Colors.grey[700],
                              ),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _isObscured
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility_outlined,
                                  color: Color(0xFF0D986A),
                                ),
                                onPressed:
                                    () => setState(
                                      () => _isObscured = !_isObscured,
                                    ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 40),

                      /// زر تسجيل الدخول بنفس حجم حقل الإدخال
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: screenWidth * 0.05,
                        ),
                        child: InkWell(
                          onTap: () {
                            if (_codeController.text.isNotEmpty) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => SensorDashboard(),
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Please enter a valid access code',
                                    style: GoogleFonts.lora(),
                                  ),
                                  backgroundColor: Colors.red[700],
                                ),
                              );
                            }
                          },
                          borderRadius: BorderRadius.circular(15),
                          child: Container(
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
                                'Sign In',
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

                      Spacer(),
                    ],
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
