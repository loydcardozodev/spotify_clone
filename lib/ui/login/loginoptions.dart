import 'package:flutter/material.dart';
import 'package:spotify_clone/config/assets.dart';

class Loginoptions extends StatelessWidget {
  const Loginoptions({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(Assets.spotifywhite),

              Text(
                'Sign up to start\nlistening',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 40),

              GestureDetector(
                onTap: () {
                  // Navigator.push(
                  //   context,
                  // MaterialPageRoute(builder: (context) => ()),
                  // );
                },
                child: Container(
                  height: 50,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.all(Radius.circular(25)),
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 8, right: 50),
                        child: Icon(
                          Icons.mail_outline_outlined,
                          color: Colors.black,
                        ),
                      ),
                      Center(
                        child: Text(
                          'Continue with email',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 10),

              GestureDetector(
                onTap: () {
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(builder: (context) => ()),
                  // );
                },
                child: Container(
                  height: 50,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(25)),
                    border: Border.all(color: Colors.white),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.phone_android, color: Colors.white),
                      Text(
                        'Continue with phone number',
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 10),

              Container(
                height: 50,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(25)),
                  border: Border.all(color: Colors.white),
                ),
                child: Row(
                  children: [
                    Image.asset(Assets.googlelogo, height: 20, width: 20),
                    Text(
                      'Continue with Google',
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),

              Text(
                'Already have an account?',
                style: TextStyle(color: Colors.white),
              ),

              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Loginoptions()),
                  );
                },
                child: Text(
                  'Log in',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
