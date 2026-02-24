import 'package:flutter/material.dart';
import 'app_button.dart';

class LoginCard extends StatelessWidget {
  final void Function() onLogin;

  LoginCard(this.onLogin);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 32),
      padding: EdgeInsets.fromLTRB(28, 28, 28, 24),
      decoration: BoxDecoration(
        color: Color(0xEBFFFFFF),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Color(0x26000000),
            blurRadius: 20,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Username field
          TextField(
            decoration: InputDecoration(
              labelText: 'Username',
              labelStyle: TextStyle(
                color: Color(0xFF888888),
                fontSize: 14,
              ),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Color(0xFFCCCCCC)),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Color(0xFF9462B2), width: 1.5),
              ),
              contentPadding: EdgeInsets.symmetric(vertical: 8),
            ),
            style: TextStyle(fontSize: 14, color: Color(0xFF333333)),
          ),

          SizedBox(height: 16),

          // Password field
          TextField(
            obscureText: true,
            decoration: InputDecoration(
              labelText: 'Password',
              labelStyle: TextStyle(
                color: Color(0xFF888888),
                fontSize: 14,
              ),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Color(0xFFCCCCCC)),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Color(0xFF9462B2), width: 1.5),
              ),
              contentPadding: EdgeInsets.symmetric(vertical: 8),
            ),
            style: TextStyle(fontSize: 14, color: Color(0xFF333333)),
          ),

          SizedBox(height: 28),

          // Login button
          AppButton('Login', onLogin),

          SizedBox(height: 14),

          // Continue as guest (text only)
          Text(
            'Continue as guest',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF888888),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
