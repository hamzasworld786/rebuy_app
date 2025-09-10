// import 'package:flutter/material.dart';
// import 'package:stacked/stacked.dart';
// import 'mylisting_viewmodel.dart';

// class mylistingView extends StackedView<mylistingViewModel> {
//   const mylistingView({super.key});

//   @override
//   Widget builder(
//     BuildContext context,
//     mylistingViewModel viewModel,
//     Widget? child,
//   ) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Stack(
//         children: [
//           // 1️⃣ Back Button
//           Positioned(
//             top: 64,
//             left: 35,
//             child: GestureDetector(
//               onTap: viewModel.onBackPressed,
//               child: Container(
//                 width: 46,
//                 height: 46,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(12),
//                   border: Border.all(color: Colors.black, width: 1),
//                 ),
//                 child: const Center(
//                   child: Icon(
//                     Icons.arrow_back_ios,
//                     size: 14,
//                     color: Colors.black,
//                   ),
//                 ),
//               ),
//             ),
//           ),

//           // 2️⃣ Hamburger menu
//           Positioned(
//             top: 64,
//             right: 35,
//             child: GestureDetector(
//               onTap: viewModel.onHamburgerPressed,
//               child: Container(
//                 width: 46,
//                 height: 46,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(12),
//                   border: Border.all(color: Colors.black, width: 1),
//                 ),
//                 child: const Center(
//                   child: Icon(Icons.menu, size: 24, color: Colors.black),
//                 ),
//               ),
//             ),
//           ),

//           // 3️⃣ Title
//           Positioned(
//             top: 67,
//             left: 102,
//             child: const Text(
//               'My Listing',
//               style: TextStyle(
//                 fontFamily: 'Fira Sans',
//                 fontWeight: FontWeight.w700,
//                 fontSize: 32,
//               ),
//             ),
//           ),

//           // 4️⃣ Listing Cards
//           Positioned(
//             top: 130,
//             left: 0,
//             right: 0,
//             bottom: 120,
//             child: ListView.builder(
//               padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
//               itemCount: 5,
//               itemBuilder: (context, index) {
//                 return const Padding(
//                   padding: EdgeInsets.symmetric(vertical: 8.0),
//                   child: MyListingCard(
//                     image: "assets/batman4.png",
//                     title: "Wildcraft RangerTent",
//                     price: "₹ 8,999",
//                     date: "20 Dec 2020",
//                   ),
//                 );
//               },
//             ),
//           ),

//           // 5️⃣ Pagination
//           Positioned(
//             bottom: 90,
//             left: 0,
//             right: 0,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 // Prev <
//                 GestureDetector(
//                   onTap: viewModel.goToPreviousPage,
//                   child: Container(
//                     width: 21,
//                     height: 21,
//                     decoration: BoxDecoration(
//                       border: Border.all(color: Colors.black, width: 1),
//                       borderRadius: BorderRadius.circular(3),
//                     ),
//                     child: const Center(
//                       child: Icon(
//                         Icons.arrow_left,
//                         size: 16,
//                         color: Colors.black,
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 // Page 1
//                 GestureDetector(
//                   onTap: viewModel.goToPage1,
//                   child: Container(
//                     width: 23,
//                     height: 23,
//                     decoration: BoxDecoration(
//                       border: Border.all(color: Colors.black, width: 1),
//                       borderRadius: BorderRadius.circular(3),
//                     ),
//                     child: const Center(
//                       child: Text(
//                         '1',
//                         style: TextStyle(
//                           fontFamily: 'Fira Sans',
//                           fontWeight: FontWeight.w400,
//                           fontSize: 14,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 // Page 2
//                 GestureDetector(
//                   onTap: viewModel.goToPage2,
//                   child: Container(
//                     width: 21,
//                     height: 21,
//                     decoration: BoxDecoration(
//                       border: Border.all(color: Colors.black, width: 1),
//                       borderRadius: BorderRadius.circular(3),
//                     ),
//                     child: const Center(
//                       child: Text(
//                         '2',
//                         style: TextStyle(
//                           fontFamily: 'Fira Sans',
//                           fontWeight: FontWeight.w400,
//                           fontSize: 14,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 // Next >
//                 GestureDetector(
//                   onTap: viewModel.goToNextPage,
//                   child: Container(
//                     width: 21,
//                     height: 21,
//                     decoration: BoxDecoration(
//                       border: Border.all(color: Colors.black, width: 1),
//                       borderRadius: BorderRadius.circular(3),
//                     ),
//                     child: const Center(
//                       child: Icon(
//                         Icons.arrow_right,
//                         size: 16,
//                         color: Colors.black,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           // 6️⃣ Bottom Nav
//           SafeArea(
//             child: Align(
//               alignment: Alignment.bottomCenter,
//               child: Container(
//                 margin: const EdgeInsets.symmetric(
//                   horizontal: 15,
//                   vertical: 10,
//                 ),
//                 height: 54,
//                 decoration: BoxDecoration(
//                   color: Colors.black,
//                   borderRadius: BorderRadius.circular(30),
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceAround,
//                   children: const [
//                     Icon(Icons.home, color: Colors.white),
//                     Icon(Icons.explore, color: Colors.white),
//                     CircleAvatar(
//                       backgroundColor: Colors.white,
//                       child: Icon(Icons.camera_alt, color: Colors.black),
//                     ),
//                     Icon(Icons.favorite, color: Colors.white),
//                     Icon(Icons.message, color: Colors.white),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   mylistingViewModel viewModelBuilder(BuildContext context) =>
//       mylistingViewModel();
// }

// class MyListingCard extends StatefulWidget {
//   final String image;
//   final String title;
//   final String price;
//   final String date;

//   const MyListingCard({
//     required this.image,
//     required this.title,
//     required this.price,
//     required this.date,
//     super.key,
//   });

//   @override
//   State<MyListingCard> createState() => _MyListingCardState();
// }

// class _MyListingCardState extends State<MyListingCard> {
//   bool isVisible = true; // for eye toggle
//   bool isSelected = false; // for card tap

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         // ✅ Card tap → green with tick
//         setState(() {
//           isSelected = true;
//           isVisible = true;
//         });
//       },
//       child: Container(
//         height: 114,
//         decoration: BoxDecoration(
//           color: isSelected
//               ? Colors.green
//               : (isVisible ? const Color(0x24087E8B) : Colors.grey[300]),
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Stack(
//           children: [
//             // 🖼️ Image
//             Positioned(
//               left: 12,
//               top: 12,
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(12),
//                 child: Image.asset(
//                   widget.image,
//                   width: 90,
//                   height: 90,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//             // 📌 Title
//             Positioned(
//               left: 124,
//               top: 12,
//               child: Text(
//                 widget.title,
//                 style: const TextStyle(
//                   fontFamily: 'Fira Sans',
//                   fontWeight: FontWeight.w500,
//                   fontSize: 18,
//                   color: Colors.black,
//                 ),
//               ),
//             ),
//             // 👀 Views text
//             Positioned(
//               left: 114,
//               top: 45,
//               child: const Text(
//                 "Views: 1k",
//                 style: TextStyle(
//                   fontFamily: 'Fira Sans',
//                   fontWeight: FontWeight.w400,
//                   fontSize: 14,
//                 ),
//               ),
//             ),
//             // 💵 Price + Date
//             Positioned(
//               left: 124,
//               top: 72,
//               child: Row(
//                 children: [
//                   Text(
//                     widget.price,
//                     style: const TextStyle(
//                       fontFamily: 'Fira Sans',
//                       fontWeight: FontWeight.w600,
//                       fontSize: 18,
//                     ),
//                   ),
//                   const SizedBox(width: 20),
//                   Text(
//                     widget.date,
//                     style: const TextStyle(
//                       fontFamily: 'Fira Sans',
//                       fontWeight: FontWeight.w400,
//                       fontSize: 18,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             // 📩 Message pill
//             Positioned(
//               left: 206,
//               top: 50,
//               child: Container(
//                 width: 45,
//                 height: 18,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(12),
//                   border: Border.all(color: Colors.black12, width: 1),
//                 ),
//                 child: const Icon(Icons.message, size: 14, color: Colors.black),
//               ),
//             ),
//             // ✅ Tick (when card selected) OR 👁️ Eye (default/grey mode)
//             if (isSelected)
//               Positioned(
//                 right: 12,
//                 bottom: 12,
//                 child: Container(
//                   width: 30,
//                   height: 30,
//                   decoration: const BoxDecoration(
//                     shape: BoxShape.circle,
//                     color: Colors.green,
//                   ),
//                   child: const Icon(Icons.check, color: Colors.white, size: 18),
//                 ),
//               )
//             else
//               Positioned(
//                 right: 12,
//                 bottom: 12,
//                 child: GestureDetector(
//                   onTap: () {
//                     // ✅ Eye tap → grey mode
//                     setState(() {
//                       isSelected = false;
//                       isVisible = !isVisible;
//                     });
//                   },
//                   child: Container(
//                     width: 30,
//                     height: 30,
//                     decoration: const BoxDecoration(
//                       shape: BoxShape.circle,
//                       color: Colors.white,
//                     ),
//                     child: Icon(
//                       isVisible ? Icons.remove_red_eye : Icons.visibility_off,
//                       color: Colors.black,
//                       size: 18,
//                     ),
//                   ),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'mylisting_viewmodel.dart';

class mylistingView extends StackedView<mylistingViewModel> {
  const mylistingView({super.key});

  @override
  Widget builder(
    BuildContext context,
    mylistingViewModel viewModel,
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
            left: 102,
            child: const Text(
              'My Listing',
              style: TextStyle(
                fontFamily: 'Fira Sans',
                fontWeight: FontWeight.w700,
                fontSize: 32,
              ),
            ),
          ),

          // 📋 Listing Cards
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
                  child: MyListingCard(
                    image: "assets/batman4.png",
                    title: "Wildcraft RangerTent",
                    price: "₹ 8,999",
                    date: "20 Dec 2020",
                  ),
                );
              },
            ),
          ),

          // 🔢 Pagination
          Positioned(
            bottom: 90,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Prev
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
                // Next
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
  mylistingViewModel viewModelBuilder(BuildContext context) =>
      mylistingViewModel();
}

class MyListingCard extends StatefulWidget {
  final String image;
  final String title;
  final String price;
  final String date;

  const MyListingCard({
    required this.image,
    required this.title,
    required this.price,
    required this.date,
    super.key,
  });

  @override
  State<MyListingCard> createState() => _MyListingCardState();
}

class _MyListingCardState extends State<MyListingCard> {
  bool isVisible = true; // 👁️ eye toggle
  bool isSelected = false; // ✅ card toggle

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // 🔄 Toggle card selection
        setState(() {
          if (isSelected) {
            // go back to default
            isSelected = false;
            isVisible = true;
          } else {
            // turn green with tick
            isSelected = true;
            isVisible = true;
          }
        });
      },
      child: Container(
        height: 114,
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.green
              : (isVisible ? const Color(0x24087E8B) : Colors.grey[300]),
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
                  color: Colors.black,
                ),
              ),
            ),
            // 👀 Views text
            Positioned(
              left: 114,
              top: 45,
              child: const Text(
                "Views: 1k",
                style: TextStyle(
                  fontFamily: 'Fira Sans',
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),
              ),
            ),
            // 💵 Price + Date
            Positioned(
              left: 124,
              top: 72,
              child: Row(
                children: [
                  Text(
                    widget.price,
                    style: const TextStyle(
                      fontFamily: 'Fira Sans',
                      fontWeight: FontWeight.w600,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(width: 20),
                  Text(
                    widget.date,
                    style: const TextStyle(
                      fontFamily: 'Fira Sans',
                      fontWeight: FontWeight.w400,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
            // 📩 Message pill
            Positioned(
              left: 206,
              top: 50,
              child: Container(
                width: 45,
                height: 18,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.black12, width: 1),
                ),
                child: const Icon(Icons.message, size: 14, color: Colors.black),
              ),
            ),
            // ✅ Tick or 👁️ Eye
            if (isSelected)
              Positioned(
                right: 12,
                bottom: 12,
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.green,
                  ),
                  child: const Icon(Icons.check, color: Colors.white, size: 18),
                ),
              )
            else
              Positioned(
                right: 12,
                bottom: 12,
                child: GestureDetector(
                  onTap: () {
                    // 👁️ toggle grey/default
                    setState(() {
                      isSelected = false;
                      isVisible = !isVisible;
                    });
                  },
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    child: Icon(
                      isVisible ? Icons.remove_red_eye : Icons.visibility_off,
                      color: Colors.black,
                      size: 18,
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
