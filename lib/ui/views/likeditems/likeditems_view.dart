import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'likeditems_viewmodel.dart';

class likeditemsView extends StackedView<likedItemsViewModel> {
  const likeditemsView({super.key});

  @override
  Widget builder(
    BuildContext context,
    likedItemsViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // 1️⃣ Back Button Rectangle
          Positioned(
            top: 64,
            left: 35,
            child: GestureDetector(
              onTap: viewModel.onBackPressed,
              child: Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.black, width: 1),
                ),
                child: const Center(
                  child: Icon(
                    Icons.arrow_back_ios,
                    size: 14,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ),

          // 2️⃣ Hamburger menu on top right
          Positioned(
            top: 64,
            right: 35,
            child: GestureDetector(
              onTap: viewModel.onHamburgerPressed,
              child: Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.black, width: 1),
                ),
                child: const Center(
                  child: Icon(Icons.menu, size: 24, color: Colors.black),
                ),
              ),
            ),
          ),

          // 3️⃣ Liked Items title
          Positioned(
            top: 67,
            left: 102,
            child: const Text(
              'Liked Items',
              style: TextStyle(
                fontFamily: 'Fira Sans',
                fontWeight: FontWeight.w700,
                fontSize: 32,
              ),
            ),
          ),

          // 4️⃣ Liked Cards List
          Positioned(
            top: 130,
            left: 0,
            right: 0,
            bottom: 120,
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              itemCount: 5,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: LikedItemCard(
                    image: "assets/batman4.png",
                    title: "Wildcraft RangerTent",
                    date: "20 Dec 2020",
                    price: "₹ 8,999",
                  ),
                );
              },
            ),
          ),

          // 5️⃣ Pagination Centered
          Positioned(
            bottom: 90,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Previous <
                GestureDetector(
                  onTap: viewModel.goToPreviousPage,
                  child: Container(
                    width: 21,
                    height: 21,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black, width: 1),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.arrow_left,
                        size: 16,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // Page 1
                GestureDetector(
                  onTap: viewModel.goToPage1,
                  child: Container(
                    width: 23,
                    height: 23,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black, width: 1),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: const Center(
                      child: Text(
                        '1',
                        style: TextStyle(
                          fontFamily: 'Fira Sans',
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // Page 2
                GestureDetector(
                  onTap: viewModel.goToPage2,
                  child: Container(
                    width: 21,
                    height: 21,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black, width: 1),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: const Center(
                      child: Text(
                        '2',
                        style: TextStyle(
                          fontFamily: 'Fira Sans',
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // Next >
                GestureDetector(
                  onTap: viewModel.goToNextPage,
                  child: Container(
                    width: 21,
                    height: 21,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black, width: 1),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.arrow_right,
                        size: 16,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // 6️⃣ Bottom Nav
          // SafeArea(
          //   child: Align(
          //     alignment: Alignment.bottomCenter,
          //     child: Container(
          //       margin: const EdgeInsets.symmetric(
          //         horizontal: 15,
          //         vertical: 10,
          //       ),
          //       height: 54,
          //       decoration: BoxDecoration(
          //         color: Colors.black,
          //         borderRadius: BorderRadius.circular(30),
          //       ),
          //       child: Row(
          //         mainAxisAlignment: MainAxisAlignment.spaceAround,
          //         children: const [
          //           Icon(Icons.home, color: Colors.white),
          //           Icon(Icons.explore, color: Colors.white),
          //           CircleAvatar(
          //             backgroundColor: Colors.white,
          //             child: Icon(Icons.camera_alt, color: Colors.black),
          //           ),
          //           Icon(Icons.favorite, color: Colors.white),
          //           Icon(Icons.message, color: Colors.white),
          //         ],
          //       ),
          //     ),
          //   ),
          // ),
          // 6️⃣ Bottom Nav
          Align(
            alignment: Alignment.bottomCenter,
            child: SafeArea(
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
                      onTap: viewModel.goToHome,
                      child: const Icon(Icons.home, color: Colors.white),
                    ),
                    GestureDetector(
                      onTap: viewModel.goToExplore,
                      child: const Icon(Icons.explore, color: Colors.white),
                    ),
                    const CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(Icons.camera_alt, color: Colors.black),
                    ),
                    GestureDetector(
                      onTap: viewModel.goToFavorites,
                      child: const Icon(Icons.favorite, color: Colors.white),
                    ),
                    GestureDetector(
                      onTap: viewModel.goToMessages, // ✅ navigate to messages
                      child: const Icon(Icons.message, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  likedItemsViewModel viewModelBuilder(BuildContext context) =>
      likedItemsViewModel();
}

class LikedItemCard extends StatefulWidget {
  final String image;
  final String title;
  final String date;
  final String price;

  const LikedItemCard({
    required this.image,
    required this.title,
    required this.date,
    required this.price,
    super.key,
  });

  @override
  State<LikedItemCard> createState() => _LikedItemCardState();
}

class _LikedItemCardState extends State<LikedItemCard> {
  bool isLiked = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 114,
      decoration: BoxDecoration(
        color: const Color(0x24087E8B), // ✅ Correct transparent teal background
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        children: [
          // 🖼️ Image
          Positioned(
            left: 12,
            top: 12,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                widget.image,
                width: 90,
                height: 90,
                fit: BoxFit.cover,
              ),
            ),
          ),
          // 📌 Title
          Positioned(
            left: 124,
            top: 12,
            child: Text(
              widget.title,
              style: const TextStyle(
                fontFamily: 'Fira Sans',
                fontWeight: FontWeight.w500,
                fontSize: 18,
              ),
            ),
          ),
          // 📅 Date
          Positioned(
            left: 124,
            top: 46,
            child: Text(
              widget.date,
              style: const TextStyle(
                fontFamily: 'Fira Sans',
                fontWeight: FontWeight.w400,
                fontSize: 18,
              ),
            ),
          ),
          // 💰 Price
          Positioned(
            left: 124,
            top: 72,
            child: Text(
              widget.price,
              style: const TextStyle(
                fontFamily: 'Fira Sans',
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            ),
          ),
          // ❤️ Heart toggle with circle
          Positioned(
            left: 309,
            top: 74,
            child: GestureDetector(
              onTap: () {
                setState(() {
                  isLiked = !isLiked;
                });
              },
              child: Container(
                width: 30,
                height: 30,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white, // Circle background
                ),
                child: Icon(
                  isLiked ? Icons.favorite : Icons.favorite_border,
                  color: isLiked ? const Color(0xFFFF5858) : Colors.black,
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
