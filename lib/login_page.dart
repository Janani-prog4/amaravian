import 'package:flutter/material.dart';
import 'signup_page.dart';
import 'home_page.dart'; // Import the newly created home page

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _rollNoController = TextEditingController();
  final _passwordController = TextEditingController();

  final Color themeRed = Color(0xFFD32F2F);

  // --- ADDED HARDCODED CREDENTIALS ---
  final String correctRollNo = "5400";
  final String correctPassword = "123";

  // --- ADDED LOGIN FUNCTION ---
  void _handleLogin() {
    String inputRollNo = _rollNoController.text.trim();
    String inputPassword = _passwordController.text.trim();

    if (inputRollNo == correctRollNo && inputPassword == correctPassword) {
      // SUCCESS: Go to Home Page and remove login from stack
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePage()),
      );
    } else {
      // FAILURE: Show error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Invalid Roll No or Password! Use 2860 / 123"),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        toolbarHeight: 70,
        title: Padding(
          padding: const EdgeInsets.only(top: 10.0),
          child: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                fontFamily: 'GreatVibes',
                fontStyle: FontStyle.italic,
              ),
              children: [
                TextSpan(text: 'A', style: TextStyle(color: themeRed, fontSize: 26)),
                TextSpan(text: 'maravian ', style: TextStyle(color: Colors.black87)),
                TextSpan(text: 'A', style: TextStyle(color: themeRed, fontSize: 26)),
                TextSpan(text: 'lumni ', style: TextStyle(color: Colors.black87)),
                TextSpan(text: 'A', style: TextStyle(color: themeRed, fontSize: 26)),
                TextSpan(text: 'ssociation', style: TextStyle(color: Colors.black87)),
              ],
            ),
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Image.asset(
                'assets/amaravian_logo_image.png',
                height: 100,
                errorBuilder: (c, e, s) => Icon(Icons.school, size: 80, color: Colors.grey[300]),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xFFF9F9F9),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey[300]!),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: Offset(0, 5),
                        )
                      ],
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: themeRed.withOpacity(0.1),
                            borderRadius: BorderRadius.only(topLeft: Radius.circular(8), topRight: Radius.circular(8)),
                          ),
                          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                          child: Text(
                            "★ ALUMNI LOGIN",
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: themeRed),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(25.0),
                          child: Column(
                            children: [
                              _buildInputField("Roll No", _rollNoController, false),
                              SizedBox(height: 15),
                              _buildInputField("Password", _passwordController, true),
                              SizedBox(height: 25),
                              SizedBox(
                                width: double.infinity,
                                height: 45,
                                child: ElevatedButton(
                                  // --- UPDATED: Calls the handle login function ---
                                  onPressed: _handleLogin,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: themeRed,
                                    foregroundColor: Colors.white,
                                    elevation: 2,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                                  ),
                                  child: Text("SIGN IN", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                                ),
                              ),

                              SizedBox(height: 15),
                              _buildLink("Forgot Password?"),
                              SizedBox(height: 8),
                              _buildLink("Update Email !"),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 25),

                  SizedBox(
                    width: double.infinity,
                    height: 45,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => SignupPage()),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: themeRed, width: 1.5),
                        foregroundColor: themeRed,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.person_add, size: 20),
                          SizedBox(width: 10),
                          Text("NEW USER? SIGN UP HERE!", style: TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 50),
                  Text(
                    "Copyrights 2007. Amaravian Alumni Association.\nAll Rights Reserved.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 10, color: Colors.grey[600], height: 1.5),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField(String label, TextEditingController controller, bool isPassword) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.black54)),
        SizedBox(height: 5),
        SizedBox(
          height: 40,
          child: TextField(
            controller: controller,
            obscureText: isPassword,
            decoration: InputDecoration(
              fillColor: Colors.white,
              filled: true,
              contentPadding: EdgeInsets.symmetric(horizontal: 10),
              enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey[300]!)),
              focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: themeRed, width: 1.5)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLink(String text) {
    return GestureDetector(
      onTap: () {},
      child: Text(
        text,
        style: TextStyle(fontSize: 12, decoration: TextDecoration.underline, color: Colors.blue[900], fontWeight: FontWeight.w500),
      ),
    );
  }
}