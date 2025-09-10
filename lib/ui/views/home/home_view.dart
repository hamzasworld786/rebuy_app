import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'home_viewmodel.dart';

class homeView extends StackedView<homeViewModel> {
  const homeView({super.key});

  @override
  Widget builder(BuildContext context, homeViewModel viewModel, Widget? child) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top Section
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // User Pic with circular border + Menu button
                        Stack(
                          children: [
                            Container(
                              width: 86,
                              height: 86,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: const Color(0xFF3C3C3C),
                                  width: 2,
                                ),
                              ),
                              child: ClipOval(
                                child: Image.asset(
                                  "assets/userg.png",
                                  width: 86,
                                  height: 86,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Positioned(
                              right: 0,
                              bottom: 0,
                              child: GestureDetector(
                                onTap: viewModel.onMenuPressed,
                                child: Container(
                                  width: 30,
                                  height: 30,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white,
                                  ),
                                  child: const Icon(
                                    Icons.menu,
                                    size: 20,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              "Hey Alice",
                              style: TextStyle(
                                fontFamily: "FiraSans",
                                fontWeight: FontWeight.w700,
                                fontSize: 22,
                              ),
                            ),
                            Text(
                              "Welcome back!",
                              style: TextStyle(
                                fontFamily: "FiraSans",
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                                color: Colors.redAccent,
                              ),
                            ),
                          ],
                        ),
                        IconButton(
                          icon: const Icon(Icons.menu, size: 33),
                          onPressed: viewModel.onMenuPressed,
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Search bar
                    Container(
                      height: 57,
                      width: 359,
                      margin: const EdgeInsets.only(top: 15),
                      decoration: BoxDecoration(
                        color: const Color(0xFF828282),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            Icon(Icons.search, color: Colors.white),
                            SizedBox(width: 10),
                            Text(
                              "Search for books, guitar and more...",
                              style: TextStyle(
                                fontFamily: "Dubai",
                                fontWeight: FontWeight.w400,
                                fontSize: 18,
                                color: Colors.white,
                                height: 1.0,
                                letterSpacing: 0,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // New arrivals
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "New arrivals",
                          style: TextStyle(
                            fontFamily: "FiraSans",
                            fontWeight: FontWeight.w700,
                            fontSize: 24,
                          ),
                        ),
                        const Text(
                          "View more",
                          style: TextStyle(
                            fontFamily: "FiraSans",
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    SizedBox(
                      height: 246,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          GestureDetector(
                            onTap: () => viewModel.goToProductDetail(),
                            child: const LikedCard(
                              "assets/batman1.png",
                              "Batman Toy",
                              "2018 | FunSkool",
                              "₹ 899",
                            ),
                          ),
                          GestureDetector(
                            onTap: () => viewModel.goToProductDetail(),
                            child: const LikedCard(
                              "assets/batman2.png",
                              "Batman Toy",
                              "2018 | FunSkool",
                              "₹ 899",
                            ),
                          ),
                          GestureDetector(
                            onTap: () => viewModel.goToProductDetail(),
                            child: const LikedCard(
                              "assets/batman3.png",
                              "Batman Toy",
                              "2018 | FunSkool",
                              "₹ 899",
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Recently viewed
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Recently viewed",
                          style: TextStyle(
                            fontFamily: "FiraSans",
                            fontWeight: FontWeight.w700,
                            fontSize: 24,
                          ),
                        ),
                        const Text(
                          "View more",
                          style: TextStyle(
                            fontFamily: "FiraSans",
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    SizedBox(
                      height: 246,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: const [
                          LikedCard(
                            "assets/batman4.png",
                            "Recent Batman",
                            "2020 | DC Toys",
                            "₹ 499",
                          ),
                          LikedCard(
                            "assets/batman5.png",
                            "Recent Batman",
                            "2019 | Mattel",
                            "₹ 599",
                          ),
                          LikedCard(
                            "assets/batman6.png",
                            "Recent Batman",
                            "2021 | FunSkool",
                            "₹ 699",
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SafeArea(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 10,
                  ),
                  height: 54,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      GestureDetector(
                        onTap: () {
                          // Stay on Home
                        },
                        child: const Icon(Icons.home, color: Colors.white),
                      ),
                      GestureDetector(
                        onTap: viewModel.goToExplore, // ✅ navigate to explore
                        child: const Icon(Icons.explore, color: Colors.white),
                      ),
                      const CircleAvatar(
                        backgroundColor: Colors.white,
                        child: Icon(Icons.camera_alt, color: Colors.black),
                      ),
                      GestureDetector(
                        onTap: viewModel.goToLiked, // ✅ navigate to favorites
                        child: const Icon(Icons.favorite, color: Colors.white),
                      ),
                      GestureDetector(
                        onTap: viewModel.goToMessage, // ✅ navigate to messages
                        child: const Icon(Icons.message, color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  homeViewModel viewModelBuilder(BuildContext context) => homeViewModel();
}

// 🔹 Reusable stateful card widget with toggleable heart
class LikedCard extends StatefulWidget {
  final String img;
  final String title;
  final String subtitle;
  final String price;

  const LikedCard(this.img, this.title, this.subtitle, this.price, {super.key});

  @override
  State<LikedCard> createState() => _LikedCardState();
}

class _LikedCardState extends State<LikedCard> {
  bool isLiked = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 268,
      margin: const EdgeInsets.only(right: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
                child: Image.asset(
                  widget.img,
                  width: 268,
                  height: 174,
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 42, top: 14),
                child: Text(
                  widget.title,
                  style: const TextStyle(
                    fontFamily: "FiraSans",
                    fontWeight: FontWeight.w500,
                    fontSize: 18,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 42, top: 3),
                child: Text(
                  widget.subtitle,
                  style: const TextStyle(
                    fontFamily: "FiraSans",
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    color: Color(0xFFC1839F),
                  ),
                ),
              ),
            ],
          ),

          // Price text
          Positioned(
            right: 15,
            bottom: 22,
            child: Text(
              widget.price,
              style: const TextStyle(
                fontFamily: "FiraSans",
                fontWeight: FontWeight.w700,
                fontSize: 24,
              ),
            ),
          ),

          // Heart button with eclipse
          Positioned(
            top: 140,
            right: 10,
            child: GestureDetector(
              onTap: () {
                setState(() {
                  isLiked = !isLiked;
                });
              },
              child: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.7),
                ),
                child: Icon(
                  isLiked ? Icons.favorite : Icons.favorite_border,
                  color: isLiked ? Colors.red : Colors.black,
                  size: 18,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
