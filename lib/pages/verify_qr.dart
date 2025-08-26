import 'package:flutter/material.dart';

class VerifyQr extends StatefulWidget {
  const VerifyQr({super.key});

  @override
  State<VerifyQr> createState() => _VerifyQrState();
}

class _VerifyQrState extends State<VerifyQr> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        margin: EdgeInsets.only(top: 90),
        child: Column(
          children: [
            Center(
              child: Image.asset(
                'assets/images/qr-code.png',
                height: 400,
                width: 400,
              ),
            ),
            SizedBox(height: 70,),
            Material(
              elevation: 5,
                borderRadius: BorderRadius.circular(10),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 15,vertical: 20),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(10)
                ),
                child: Text(
                  "Scan OR Code",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
