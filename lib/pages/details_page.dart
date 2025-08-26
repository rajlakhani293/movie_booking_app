import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:movie_booking_app/services/database.dart';
import 'package:movie_booking_app/services/shared_pref.dart';
import 'package:random_string/random_string.dart';

class DetailsPage extends StatefulWidget {
  String image, name, genre, description, price;

  DetailsPage({
    super.key,
    required this.image,
    required this.name,
    required this.genre,
    required this.description,
    required this.price,
  });

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  String? id,name;

  getthesharepref()async
  {
    id = await SharedPredferenceHelper().getUserId();
    name = await SharedPredferenceHelper().getUserName();
    setState(() {

    });
  }

  List<String> getFormattedDates() {
    final now = DateTime.now();
    final formatter = DateFormat('EEE d');
    return List.generate(7, (index) {
      final date = now.add(Duration(days: index));
      return formatter.format(date);
    });
  }

  List<String> getTimeSlots() {
    return [
      "08:00 AM",
      "10:30 AM",
      "01:00 PM",
      "03:30 PM",
      "06:00 PM",
      "08:30 PM",
      "11:00 PM",
    ];
  }

  int selectedDateIndex = -1;
  int selectedTimeIndex = -1;
  int quantity = 1;
  int total = 0;
  @override
  void initState() {
    total = int.parse(widget.price);
    getthesharepref();
    super.initState();
  }

  _book() async {
    try {
      if (selectedDateIndex == -1 || selectedTimeIndex == -1) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.red,
            content: Text(
              "Please select both date and time slot.",
              style: TextStyle(fontSize: 16),
            ),
          ),
        );
        return;
      }


      String uniqueid = randomAlphaNumeric(5);
      Map<String, dynamic> userMovieMap = {
        "Movie": widget.name,
        "MovieImage": widget.image,
        "Date": getFormattedDates()[selectedDateIndex],
        "Time": getTimeSlots()[selectedTimeIndex],
        "Quantity": quantity.toString(),
        "Total": total.toString(),
        "QrId": uniqueid,
        "Name":name,
      };

      await DatabaseMethods().addUserBooking(userMovieMap, id!);
      await DatabaseMethods().addQrId(uniqueid);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.green,
          content: Text(
            "Ticket has been Booked Successfully",
            style: TextStyle(fontSize: 20),
          ),
        ),
      );
    } catch (e) {
      print("Booking Error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text(
            "Something went wrong. Try again.",
            style: TextStyle(fontSize: 16),
          ),
        ),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    final dates = getFormattedDates();

    return Scaffold(
      body: SafeArea(
        top: false,
        child: Stack(
          children: [
            Image.asset(
              widget.image,
              height: MediaQuery.of(context).size.height / 2,
              width: MediaQuery.of(context).size.width,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 35),
              child: Material(
                elevation: 3,
                shape: const CircleBorder(),
                child: InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  borderRadius: BorderRadius.circular(60),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(60),
                    ),
                    child: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),
            DraggableScrollableSheet(
              initialChildSize: 0.5,
              minChildSize: 0.5,
              maxChildSize: 0.65,
              builder: (context, scrollController) {
                return Container(
                  padding: EdgeInsets.only(top: 15, left: 20, right: 20),
                  decoration: BoxDecoration(
                    color: Color(0xff1e232c),
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(30),
                      topLeft: Radius.circular(30),
                    ),
                  ),
                  child: SingleChildScrollView(
                    controller: scrollController,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Container(
                            width: 50,
                            height: 5,
                            margin: EdgeInsets.only(bottom: 15),
                            decoration: BoxDecoration(
                              color: Colors.white24,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        Text(
                          widget.name,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          widget.genre,
                          style: TextStyle(
                            color: Color.fromARGB(174, 255, 255, 255),
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          widget.description,
                          style: TextStyle(
                            color: Color.fromARGB(174, 255, 255, 255),
                            fontSize: 17,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Select Date',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 7),
                        Container(
                          height: 45,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: dates.length,
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () {
                                  selectedDateIndex = index;
                                  setState(() {});
                                },
                                child: Container(
                                  width: 100,
                                  margin: EdgeInsets.only(right: 20),
                                  decoration: BoxDecoration(
                                    color: Color(0xffeed51e),
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: selectedDateIndex == index
                                          ? Colors.white
                                          : Colors.black,
                                      width: 3,
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      dates[index],
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Select Time Slot',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 7),
                        Container(
                          height: 45,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: getTimeSlots().length,
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () {
                                  selectedTimeIndex = index;
                                  setState(() {});
                                },
                                child: Container(
                                  width: 100,
                                  margin: const EdgeInsets.only(right: 20),
                                  decoration: BoxDecoration(
                                    color: selectedTimeIndex == index
                                        ? Colors.white
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: Color(0xffeed51e),
                                      width: 3,
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      getTimeSlots()[index],
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w500,
                                        color: selectedTimeIndex == index
                                            ? Colors.black
                                            : Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        SizedBox(height: 30),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),
                              width: 150,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                     if(quantity > 1){
                                       quantity = quantity - 1;
                                       total =
                                           total -
                                               int.parse(widget.price);
                                       setState(() {});
                                     }
                                    },
                                    child: Icon(
                                      Icons.remove,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Text(
                                    quantity.toString(),
                                    style: TextStyle(
                                      color: Color(0xffeed51e),
                                      fontSize: 30,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: (){
                                      quantity = quantity + 1;
                                      total = total+int.parse(widget.price);
                                      setState(() {

                                      });
                                    },
                                    child: Icon(Icons.add, color: Colors.white),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(vertical: 5),
                              decoration: BoxDecoration(
                                color: Color(0xffeed51e),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              width: 180,
                              child: Center(
                                child: GestureDetector(
                                  onTap: ()=> _book(),
                                  child: Column(
                                    children: [
                                      Text(
                                        'Total : ₹' + total.toString(),

                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 20,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      Text(
                                        'Book Now',
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 30),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}


