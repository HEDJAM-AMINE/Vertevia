import 'package:flutter/material.dart';

class UserPage extends StatelessWidget {
  final Color creamColor = Color(0xFFFDF6EC); // لون القمح
  final Color greenColor = Colors.green;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: creamColor, 
      appBar: AppBar(
        backgroundColor: creamColor,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Users',
          style: TextStyle(
            color: Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          children: [
            buildOption(Icons.add, 'Add User'),
            buildOption(Icons.delete, 'Remove User'),
            buildOption(Icons.lock, 'Change Password'),
            buildOption(Icons.tune, 'Edit Factor Values'),
            buildOption(Icons.email, 'User Emails'),
          ],
        ),
      ),
    );
  }

  Widget buildOption(IconData icon, String text) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: ListTile(
        leading: Icon(icon, color: greenColor),
        title: Text(
          text,
          style: const TextStyle(fontSize: 16, color: Colors.black),
        ),
        trailing: Icon(Icons.arrow_forward_ios, color: greenColor, size: 16),
        onTap: () {
          // نفّذ أي شيء هنا عند الضغط
        },
      ),
    );
  }
}
