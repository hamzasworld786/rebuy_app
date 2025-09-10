import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'myorders_viewmodel.dart';

class myordersView extends StackedView<myordersViewModel> {
  const myordersView({super.key});

  @override
  Widget builder(
    BuildContext context,
    myordersViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // 🔙 Back Button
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

          // 🍔 Hamburger Menu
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

          // 📝 Title
          Positioned(
            top: 67,
            left: 130,
            child: const Text(
              'My Orders',
              style: TextStyle(
                fontFamily: 'Fira Sans',
                fontWeight: FontWeight.w700,
                fontSize: 32,
              ),
            ),
          ),

          // 📋 Order Cards
          Positioned(
            top: 130,
            left: 0,
            right: 0,
            bottom: 120,
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              itemCount: 5,
              itemBuilder: (context, index) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.0),
                  child: OrderCard(
                    image: "assets/batman4.png",
                    title: "Wildcraft RangerTent",
                    price: "₹ 8,999",
                    date: "20 Dec 2020",
                  ),
                );
              },
            ),
          ),

          // ⬇ Bottom Nav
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
                  children: const [
                    Icon(Icons.home, color: Colors.white),
                    Icon(Icons.explore, color: Colors.white),
                    CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(Icons.camera_alt, color: Colors.black),
                    ),
                    Icon(Icons.favorite, color: Colors.white),
                    Icon(Icons.message, color: Colors.white),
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
  myordersViewModel viewModelBuilder(BuildContext context) =>
      myordersViewModel();
}

class OrderCard extends StatefulWidget {
  final String image;
  final String title;
  final String price;
  final String date;

  const OrderCard({
    required this.image,
    required this.title,
    required this.price,
    required this.date,
    super.key,
  });

  @override
  State<OrderCard> createState() => _OrderCardState();
}

class _OrderCardState extends State<OrderCard> {
  int? rating; // null means not rated yet

  void _showRatingDialog() {
    showDialog(
      context: context,
      builder: (context) {
        int tempRating = rating ?? 0;

        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            "Rate this item",
            style: TextStyle(fontFamily: "Fira Sans", fontSize: 18),
          ),
          content: StatefulBuilder(
            builder: (context, setStateDialog) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return IconButton(
                    onPressed: () {
                      setStateDialog(() {
                        tempRating = index + 1;
                      });
                    },
                    icon: Icon(
                      index < tempRating ? Icons.star : Icons.star_border,
                      color: Colors.amber,
                    ),
                  );
                }),
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // cancel
              },
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  rating = tempRating;
                });
                Navigator.pop(context);
              },
              child: const Text("Submit"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 114,
      decoration: BoxDecoration(
        color: const Color(0x24087E8B),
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
          // 📅 Date (above price)
          Positioned(
            left: 124,
            top: 42,
            child: Text(
              widget.date,
              style: const TextStyle(
                fontFamily: 'Fira Sans',
                fontWeight: FontWeight.w400,
                fontSize: 16,
              ),
            ),
          ),

          // 💵 Price (below date)
          Positioned(
            left: 124,
            top: 68,
            child: Text(
              widget.price,
              style: const TextStyle(
                fontFamily: 'Fira Sans',
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            ),
          ),

          // ⭐ Rate Now button OR Rated text
          // ⭐ Rate Now button OR Rated text
          // Positioned(
          //   right: 12,
          //   bottom: 12,
          //   child: rating == null
          //       ? GestureDetector(
          //           onTap: () async {
          //             await StackedService.navigatorKey!.currentContext
          //                 ?.read<myordersViewModel>()
          //                 .openRatingDialog(context);
          //             setState(() {
          //               rating = viewModel.selectedRating;
          //             });
          //           },
          //           child: Container(
          //             width: 88,
          //             height: 30,
          //             decoration: BoxDecoration(
          //               color: Colors.black,
          //               borderRadius: BorderRadius.circular(12),
          //             ),
          //             child: const Center(
          //               child: Text(
          //                 "Rate Now",
          //                 style: TextStyle(
          //                   fontFamily: 'Fira Sans',
          //                   fontWeight: FontWeight.w500,
          //                   fontSize: 15,
          //                   color: Colors.white,
          //                 ),
          //               ),
          //             ),
          //           ),
          //         )
          //       : Text(
          //           "You rated $rating ⭐",
          //           style: const TextStyle(
          //             fontFamily: 'Fira Sans',
          //             fontWeight: FontWeight.w300,
          //             fontSize: 14,
          //             color: Colors.black,
          //           ),
          //         ),
          // ),
          // ⭐ Rate Now button OR Rated text
          Positioned(
            right: 12,
            bottom: 12,
            child: rating == null
                ? GestureDetector(
                    onTap: _showRatingDialog, // ✅ use the local function
                    child: Container(
                      width: 88,
                      height: 30,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Center(
                        child: Text(
                          "Rate Now",
                          style: TextStyle(
                            fontFamily: 'Fira Sans',
                            fontWeight: FontWeight.w500,
                            fontSize: 15,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  )
                : Text(
                    "You rated $rating ⭐",
                    style: const TextStyle(
                      fontFamily: 'Fira Sans',
                      fontWeight: FontWeight.w300,
                      fontSize: 14,
                      color: Colors.black,
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
