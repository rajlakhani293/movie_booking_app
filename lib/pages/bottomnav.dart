import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:movie_booking_app/pages/booking.dart';
import 'package:movie_booking_app/pages/home.dart';
import 'package:movie_booking_app/pages/profile.dart';

class Bottomnav extends StatefulWidget {
  const Bottomnav({super.key});

  @override
  State<Bottomnav> createState() => _BottomnavState();
}

class _BottomnavState extends State<Bottomnav> {
  late List<Widget> pages;

  late Home home;
  late Booking booking;
  late Profile profile;

  int currentTableIndex = 0;
  @override
  void initState() {
    home = Home();
    booking = Booking();
    profile = Profile();
    pages = [home, booking, profile];

    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(top: 10),
        child: CurvedNavigationBar(
          height: 60,
          backgroundColor: Colors.black,
          color: Color.fromARGB(255, 204, 151, 7),
          animationDuration: Duration(milliseconds: 500),
          onTap: (int index) {
            setState(() {
              currentTableIndex = index;
            });
          },
          items: [
            Icon(Icons.home_outlined, color: Colors.white, size: 30),
            Icon(Icons.book_outlined, color: Colors.white, size: 30),
            Icon(Icons.person_outlined, color: Colors.white, size: 30),
          ],
        ),
      ),
      body: pages[currentTableIndex],
    );
  }
}
