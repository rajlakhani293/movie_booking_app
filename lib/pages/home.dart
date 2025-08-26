import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:movie_booking_app/pages/details_page.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final List<String> imageUrls = [
    "assets/images/infinity.jpg",
    "assets/images/1.jpeg",
    "assets/images/2.jpeg",
    "assets/images/3.jpeg",
    "assets/images/4.jpg",
    "assets/images/salman.jpg",
    "assets/images/shahrukhmovies.png",
  ];

  final List<Map<String, String>> movies = [
    {
      "title": "Pushpa 2",
      "genre": "Action",
      "image": "assets/images/pushpa.jpg",
      "description":
          "Pushpa returns to dominate the red sandalwood smuggling world. Action-packed sequel.",
      "price": "250"
    },
    {
      "title": "Bloodshot",
      "genre": "Action/Sci-fi",
      "image": "assets/recommended/5.jpg",
      "description":
          "A soldier brought back to life with nanotechnology, seeking revenge and truth.",
      "price": "260",
    },
    {
      "title": "Bhool Chuk Maaf",
      "genre": "Romance/Comedy",
      "image": "assets/images/Bhool_Chuk_Maaf_film_poster.jpg",
      "description":
          "A light-hearted romantic comedy full of twists and laughter.",
      "price": "280",
    },
  ];

  final List<Map<String, String>> rmovies = [
    {
      "title": "Salaar",
      "genre": "Action/Thriller",
      "image": "assets/recommended/1.jpeg",
      "description":
          "A high-octane action thriller starring Prabhas as a ruthless warrior.",
      "price": "300",
    },
    {
      "title": "Pathaan",
      "genre": "Action/Thriller",
      "image": "assets/recommended/2.jpeg",
      "description":
          "An Indian spy comes out of retirement to protect the nation from threats.",
      "price": "340",
    },
    {
      "title": "Ram-Leela",
      "genre": "Romance/Musical",
      "image": "assets/recommended/3.jpeg",
      "description":
          "A passionate love story set amidst a violent feud between families.",
      "price": "220",
    },
    {
      "title": "G.I. Joe",
      "genre": "Action",
      "image": "assets/recommended/4.jpeg",
      "description":
          "Elite military unit fights to stop the rise of a terrorist organization.",
      "price": "275",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final cardWidth = screenWidth * 0.45;

    return Scaffold(
      body: Container(
        margin: EdgeInsets.only(top: 40, left: 20, right: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Image.asset('assets/images/wave.png', height: 40, width: 40),
                  SizedBox(width: 10),
                  Text(
                    'Hello, Raj',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  Spacer(),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(60),
                    child: Image.asset(
                      'assets/images/boy.jpg',
                      height: 60,
                      width: 60,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Text(
                'Welcome to',
                style: TextStyle(
                  color: Color.fromARGB(186, 255, 255, 255),
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                children: [
                  Text(
                    'Filmy ',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.w500),
                  ),
                  Text(
                    'Fun',
                    style: TextStyle(
                      color: Color(0xffedb41d),
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 15),
              Center(
                child: CarouselSlider(
                  items: imageUrls.map((url) {
                    return Builder(
                      builder: ((context) {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            url,
                            fit: BoxFit.cover,
                            width: screenWidth,
                          ),
                        );
                      }),
                    );
                  }).toList(),
                  options: CarouselOptions(
                    height: 230,
                    autoPlay: true,
                    enlargeCenterPage: true,
                    aspectRatio: 16 / 9,
                    viewportFraction: 1,
                  ),
                ),
              ),
              SizedBox(height: 20),
              Text(
                'Top Trending Movie ',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 18),
              SizedBox(
                height: 250,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: movies.length,
                  separatorBuilder: (context, index) => SizedBox(width: 15),
                  itemBuilder: (context, index) {
                    final movie = movies[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailsPage(
                              image: movie["image"]!,
                              name: movie["title"]!,
                              genre: movie["genre"]!,
                              description: movie["description"]!,
                              price: movie["price"]!,

                            ),
                          ),
                        );
                      },
                      child: Container(
                        width: cardWidth,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Image.asset(
                                movie["image"]!,
                                height: 220,
                                width: cardWidth,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Positioned(
                              bottom: 0,
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 5,
                                ),
                                width: cardWidth,
                                decoration: BoxDecoration(
                                  color: Colors.black54,
                                  borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(20),
                                    bottomRight: Radius.circular(20),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      movie["title"]!,
                                      style: TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    Text(
                                      movie["genre"]!,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white70,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 20),
              Text(
                'Recommended Movie ',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 18),
              SizedBox(
                height: 250,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: rmovies.length,
                  separatorBuilder: (context, index) => SizedBox(width: 15),
                  itemBuilder: (context, index) {
                    final rmovie = rmovies[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailsPage(
                              image: rmovie["image"]!,
                              name: rmovie["title"]!,
                              genre: rmovie["genre"]!,
                              description: rmovie["description"]!,
                              price: rmovie["price"]!,

                            ),
                          ),
                        );
                      },
                      child: Container(
                        width: cardWidth,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Image.asset(
                                rmovie["image"]!,
                                height: 220,
                                width: cardWidth,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Positioned(
                              bottom: 0,
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 5,
                                ),
                                width: cardWidth,
                                decoration: BoxDecoration(
                                  color: Colors.black54,
                                  borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(20),
                                    bottomRight: Radius.circular(20),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      rmovie["title"]!,
                                      style: TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    Text(
                                      rmovie["genre"]!,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white70,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}
