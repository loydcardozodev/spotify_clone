import 'package:flutter/material.dart';
import 'package:spotify_clone/ui/signup/signupoptions.dart';

class Phonenumber extends StatelessWidget {
  const Phonenumber({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(
              context,
              MaterialPageRoute(builder: (context) => Signupoptions()),
            );
          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        backgroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Text(
              'Enter phone number',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 30,
              ),
            ),

            TextField(
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey[900],
                suffixIcon: Icon(Icons.arrow_forward_ios, color: Colors.white),
                border: OutlineInputBorder(),
              ),
            ),

            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 50,
                    width: 20,
                    decoration: BoxDecoration(color: Colors.grey[900]),
                  ),
                ),

                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.grey[900],
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 5),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "We'll send you a code to confirm your phone number.",
                style: TextStyle(color: Colors.white),
              ),
            ),

            SizedBox(height: 10),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'We may occasionally send you service-based messages.',
                style: TextStyle(color: Colors.white),
              ),
            ),

            SizedBox(height: 40),

            Container(
              height: 50,
              width: 100,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(25)),
              ),
              child: Center(
                child: Text(
                  'Next',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
