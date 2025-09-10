// import 'package:flutter/material.dart';

// // Dummy LikedCard widget (replace with your actual implementation)
// class LikedCard extends StatelessWidget {
//   final String image;
//   final String title;
//   final String subtitle;
//   final String price;

//   const LikedCard(
//     this.image,
//     this.title,
//     this.subtitle,
//     this.price, {
//     super.key,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 160,
//       margin: const EdgeInsets.symmetric(horizontal: 8),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12),
//         color: Colors.grey[300],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Image.asset(image, height: 120, width: 160, fit: BoxFit.cover),
//           const SizedBox(height: 8),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8),
//             child: Text(
//               title,
//               style: const TextStyle(fontWeight: FontWeight.w600),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8),
//             child: Text(subtitle, style: const TextStyle(fontSize: 12)),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8),
//             child: Text(
//               price,
//               style: const TextStyle(fontWeight: FontWeight.w600),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class productdetailsView extends StatelessWidget {
//   const productdetailsView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Stack(
//         children: [
//           // 1️⃣ ReBuy title
//           Positioned(
//             top: 64,
//             left: 274,
//             child: Text(
//               'ReBuy',
//               textAlign: TextAlign.center,
//               style: const TextStyle(
//                 fontFamily: 'Dosis',
//                 fontWeight: FontWeight.w800,
//                 fontSize: 32,
//                 color: Color(0xFF3C3C3C),
//               ),
//             ),
//           ),

//           // 2️⃣ Back button inside triangle
//           Positioned(
//             top: 64,
//             left: 35,
//             child: GestureDetector(
//               onTap: () => Navigator.pop(context),
//               child: Container(
//                 width: 46,
//                 height: 46,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(12),
//                   border: Border.all(color: const Color(0xFF555555), width: 1),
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

//           // 3️⃣ Slideshow image
//           Positioned(
//             top: 151,
//             left: 27,
//             child: SizedBox(
//               width: 360,
//               height: 260,
//               child: Stack(
//                 alignment: Alignment.bottomCenter,
//                 children: [
//                   Container(
//                     width: 360,
//                     height: 260,
//                     decoration: BoxDecoration(
//                       color: Colors.grey[300],
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: const Center(child: Text('Product Image')),
//                   ),
//                   Positioned(
//                     bottom: 8,
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: List.generate(3, (index) {
//                         return Container(
//                           width: 8,
//                           height: 8,
//                           margin: const EdgeInsets.symmetric(horizontal: 4),
//                           decoration: BoxDecoration(
//                             color: index == 0 ? Colors.black : Colors.grey,
//                             shape: BoxShape.circle,
//                           ),
//                         );
//                       }),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),

//           // 4️⃣ Title of the slideshow
//           Positioned(
//             top: 426,
//             left: 27,
//             child: SizedBox(
//               width: 234,
//               height: 58,
//               child: const Text(
//                 'Shure SM7B Microphone',
//                 style: TextStyle(
//                   fontFamily: 'Fira Sans',
//                   fontWeight: FontWeight.w600,
//                   fontSize: 24,
//                   color: Colors.black,
//                 ),
//               ),
//             ),
//           ),

//           // 5️⃣ Message button
//           Positioned(
//             top: 430,
//             left: 333,
//             child: GestureDetector(
//               onTap: () => print('Message tapped'),
//               child: Container(
//                 width: 54,
//                 height: 54,
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.black, width: 2),
//                   borderRadius: BorderRadius.circular(12),
//                   color: Colors.white,
//                 ),
//                 child: const Center(
//                   child: Icon(
//                     Icons.message_outlined,
//                     size: 22,
//                     color: Colors.black,
//                   ),
//                 ),
//               ),
//             ),
//           ),

//           // 6️⃣ Price
//           Positioned(
//             top: 491,
//             left: 27,
//             child: SizedBox(
//               width: 89,
//               height: 29,
//               child: const Text(
//                 '\$499',
//                 style: TextStyle(
//                   fontFamily: 'Fira Sans',
//                   fontWeight: FontWeight.w600,
//                   fontSize: 24,
//                   color: Colors.black,
//                 ),
//               ),
//             ),
//           ),

//           // 7️⃣ Description with "more..."
//           Positioned(
//             top: 529,
//             left: 27,
//             child: SizedBox(
//               width: 347,
//               height: 46,
//               child: RichText(
//                 text: const TextSpan(
//                   children: [
//                     TextSpan(
//                       text:
//                           'Description: The Shure SM7B reigns as king of studio recording for good reason: vocal recording and reproduction is clear and crisp, especially when recording in a more...',
//                       style: TextStyle(
//                         fontFamily: 'Fira Sans',
//                         fontWeight: FontWeight.w400,
//                         fontSize: 14,
//                         color: Colors.black,
//                       ),
//                     ),
//                     TextSpan(
//                       text: ' more...',
//                       style: TextStyle(
//                         fontFamily: 'Fira Sans',
//                         fontWeight: FontWeight.w700,
//                         fontSize: 14,
//                         color: Color(0xFF666666),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),

//           // 8️⃣ Make and Year
//           Positioned(
//             top: 595,
//             left: 27,
//             child: RichText(
//               text: const TextSpan(
//                 children: [
//                   TextSpan(
//                     text: 'Make: ',
//                     style: TextStyle(
//                       fontFamily: 'Fira Sans',
//                       fontWeight: FontWeight.w400,
//                       fontSize: 16,
//                       color: Colors.black,
//                     ),
//                   ),
//                   TextSpan(
//                     text: 'Shure',
//                     style: TextStyle(
//                       fontFamily: 'Fira Sans',
//                       fontWeight: FontWeight.w500,
//                       fontSize: 16,
//                       color: Colors.black,
//                     ),
//                   ),
//                   TextSpan(
//                     text: ' | Year: 2020',
//                     style: TextStyle(
//                       fontFamily: 'Fira Sans',
//                       fontWeight: FontWeight.w400,
//                       fontSize: 16,
//                       color: Colors.black,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),

//           // 9️⃣ Product info (Original packing / Within Warranty)
//           Positioned(
//             top: 631,
//             left: 170,
//             child: Container(
//               width: 3,
//               height: 3,
//               decoration: const BoxDecoration(
//                 color: Colors.red,
//                 shape: BoxShape.circle,
//               ),
//             ),
//           ),
//           Positioned(
//             top: 622,
//             left: 180,
//             child: const Text(
//               'Original packing',
//               style: TextStyle(
//                 fontFamily: 'Fira Sans',
//                 fontWeight: FontWeight.w400,
//                 fontSize: 16,
//                 color: Colors.black,
//               ),
//             ),
//           ),
//           Positioned(
//             top: 622,
//             left: 27,
//             child: Row(
//               children: const [
//                 Icon(Icons.check_circle, color: Colors.green, size: 16),
//                 SizedBox(width: 4),
//                 Text(
//                   'Within Warranty',
//                   style: TextStyle(
//                     fontFamily: 'Fira Sans',
//                     fontWeight: FontWeight.w400,
//                     fontSize: 16,
//                     color: Colors.black,
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           // 10️⃣ Google Search button
//           Positioned(
//             top: 660,
//             left: 27,
//             child: GestureDetector(
//               onTap: () => print('Google Search tapped'),
//               child: Container(
//                 width: 176,
//                 height: 40,
//                 decoration: BoxDecoration(
//                   color: Colors.grey[200],
//                   borderRadius: BorderRadius.circular(8),
//                   border: Border.all(color: Colors.black, width: 1),
//                 ),
//                 alignment: Alignment.center,
//                 child: const Text(
//                   '(G) Google Search',
//                   style: TextStyle(
//                     fontFamily: 'Fira Sans',
//                     fontWeight: FontWeight.w500,
//                     fontSize: 16,
//                   ),
//                 ),
//               ),
//             ),
//           ),

//           // 11️⃣ Similar Products subheading
//           Positioned(
//             top: 741,
//             left: 27,
//             child: const SizedBox(
//               width: 355,
//               height: 22,
//               child: Text(
//                 'Similar Products',
//                 style: TextStyle(
//                   fontFamily: 'Fira Sans',
//                   fontWeight: FontWeight.w700,
//                   fontSize: 18,
//                   color: Colors.black,
//                 ),
//               ),
//             ),
//           ),

//           // 12️⃣ Similar Products horizontal scroll
//           Positioned(
//             top: 770,
//             left: 0,
//             right: 0,
//             child: SizedBox(
//               height: 246,
//               child: ListView(
//                 scrollDirection: Axis.horizontal,
//                 padding: const EdgeInsets.symmetric(horizontal: 16),
//                 children: const [
//                   LikedCard(
//                     "assets/batman4.png",
//                     "Recent Batman",
//                     "2020 | DC Toys",
//                     "₹ 499",
//                   ),
//                   LikedCard(
//                     "assets/batman5.png",
//                     "Recent Batman",
//                     "2019 | Mattel",
//                     "₹ 599",
//                   ),
//                   LikedCard(
//                     "assets/batman6.png",
//                     "Recent Batman",
//                     "2021 | FunSkool",
//                     "₹ 699",
//                   ),
//                 ],
//               ),
//             ),
//           ),

//           // 13️⃣ Fixed Bottom Buttons
//           Positioned(
//             bottom: 0,
//             left: 0,
//             right: 0,
//             child: Row(
//               children: [
//                 // Save Item
//                 GestureDetector(
//                   onTap: () => print('Save Item tapped'),
//                   child: Container(
//                     width: 207,
//                     height: 79,
//                     color: Colors.grey[300],
//                     alignment: Alignment.center,
//                     child: const Text(
//                       'Save Item',
//                       style: TextStyle(
//                         fontFamily: 'Fira Sans',
//                         fontWeight: FontWeight.w600,
//                         fontSize: 18,
//                         color: Colors.black,
//                       ),
//                     ),
//                   ),
//                 ),
//                 // Buy Now
//                 GestureDetector(
//                   onTap: () => print('Buy Now tapped'),
//                   child: Container(
//                     width: 207,
//                     height: 79,
//                     color: Colors.redAccent,
//                     alignment: Alignment.center,
//                     child: const Text(
//                       'Buy Now',
//                       style: TextStyle(
//                         fontFamily: 'Fira Sans',
//                         fontWeight: FontWeight.w600,
//                         fontSize: 18,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'productdetails_viewmodel.dart';

class productdetailsView extends StackedView<ProductdetailsViewmodel> {
  const productdetailsView({super.key});

  @override
  Widget builder(
    BuildContext context,
    ProductdetailsViewmodel viewModel,
    Widget? child,
  ) {
    final PageController _pageController = PageController();
    int _currentPage = 0;

    final List<String> images = [
      "assets/batman4.png",
      "assets/batman5.png",
      "assets/batman6.png",
    ];

    // Dummy LikedCard widget (inside same file)
    Widget likedCard(
      String image,
      String title,
      String subtitle,
      String price,
    ) {
      return Container(
        width: 160,
        margin: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.grey[300],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(image, height: 120, width: 160, fit: BoxFit.cover),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(subtitle, style: const TextStyle(fontSize: 12)),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                price,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Back Button
          Positioned(
            top: 64,
            left: 27,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFF555555), width: 1),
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

          // ReBuy Title
          Positioned(
            top: 64,
            left: 274,
            child: const Text(
              'ReBuy',
              style: TextStyle(
                fontFamily: 'Dosis',
                fontWeight: FontWeight.w800,
                fontSize: 32,
                color: Color(0xFF3C3C3C),
              ),
            ),
          ),

          // Swipeable Image Slider
          Positioned(
            top: 151,
            left: 27,
            child: SizedBox(
              width: 360,
              height: 260,
              child: StatefulBuilder(
                builder: (context, setStateSB) {
                  return Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      PageView.builder(
                        controller: _pageController,
                        itemCount: images.length,
                        onPageChanged: (index) {
                          setStateSB(() => _currentPage = index);
                        },
                        itemBuilder: (context, index) {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              images[index],
                              fit: BoxFit.cover,
                            ),
                          );
                        },
                      ),
                      Positioned(
                        bottom: 8,
                        child: Row(
                          children: List.generate(images.length, (index) {
                            return Container(
                              width: 8,
                              height: 8,
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: _currentPage == index
                                    ? Colors.black
                                    : Colors.grey,
                              ),
                            );
                          }),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),

          // Product Title
          Positioned(
            top: 426,
            left: 27,
            child: const SizedBox(
              width: 234,
              height: 58,
              child: Text(
                'Shure SM7B Microphone',
                style: TextStyle(
                  fontFamily: 'Fira Sans',
                  fontWeight: FontWeight.w600,
                  fontSize: 24,
                  color: Colors.black,
                ),
              ),
            ),
          ),

          // Message Button
          Positioned(
            top: 430,
            left: 333,
            child: GestureDetector(
              onTap: () => print('Message tapped'),
              child: Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: Colors.redAccent,
                  border: Border.all(color: Colors.redAccent),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Icon(Icons.message, color: Colors.white, size: 22),
                ),
              ),
            ),
          ),

          // Price
          Positioned(
            top: 491,
            left: 27,
            child: const SizedBox(
              width: 89,
              height: 29,
              child: Text(
                '\$499',
                style: TextStyle(
                  fontFamily: 'Fira Sans',
                  fontWeight: FontWeight.w600,
                  fontSize: 24,
                  color: Colors.black,
                ),
              ),
            ),
          ),

          // Description
          Positioned(
            top: 529,
            left: 27,
            child: SizedBox(
              width: 347,
              height: 46,
              child: RichText(
                text: const TextSpan(
                  children: [
                    TextSpan(
                      text:
                          'Description: The Shure SM7B reigns as king of studio recording for good reason: vocal recording and reproduction is clear and crisp, especially when recording in a more...',
                      style: TextStyle(
                        fontFamily: 'Fira Sans',
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: Colors.black,
                      ),
                    ),
                    TextSpan(
                      text: ' more...',
                      style: TextStyle(
                        fontFamily: 'Fira Sans',
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        color: Color(0xFF666666),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Make & Year
          Positioned(
            top: 595,
            left: 27,
            child: RichText(
              text: const TextSpan(
                children: [
                  TextSpan(
                    text: 'Make: ',
                    style: TextStyle(
                      fontFamily: 'Fira Sans',
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
                  TextSpan(
                    text: 'Shure',
                    style: TextStyle(
                      fontFamily: 'Fira Sans',
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
                  TextSpan(
                    text: ' | Year: 2020',
                    style: TextStyle(
                      fontFamily: 'Fira Sans',
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Google Search Button
          Positioned(
            top: 660,
            left: 27,
            child: GestureDetector(
              onTap: () => print('Google Search tapped'),
              child: Container(
                width: 176,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.black),
                ),
                alignment: Alignment.center,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset('assets/Google.png', height: 24),
                    const SizedBox(width: 8),
                    const Text(
                      "Google Search",
                      style: TextStyle(
                        fontFamily: 'Fira Sans',
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Similar Products title
          Positioned(
            top: 741,
            left: 27,
            child: const Text(
              'Similar Products',
              style: TextStyle(
                fontFamily: 'Fira Sans',
                fontWeight: FontWeight.w700,
                fontSize: 18,
                color: Colors.black,
              ),
            ),
          ),

          // Similar Products Horizontal List
          Positioned(
            top: 770,
            left: 0,
            right: 0,
            child: SizedBox(
              height: 246,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  likedCard(
                    "assets/batman4.png",
                    "Recent Batman",
                    "2020 | DC Toys",
                    "₹ 499",
                  ),
                  likedCard(
                    "assets/batman5.png",
                    "Recent Batman",
                    "2019 | Mattel",
                    "₹ 599",
                  ),
                  likedCard(
                    "assets/batman6.png",
                    "Recent Batman",
                    "2021 | FunSkool",
                    "₹ 699",
                  ),
                ],
              ),
            ),
          ),

          // Bottom buttons
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: viewModel.onSaveItemPressed,
                    child: Container(
                      height: 79,
                      color: Colors.grey[300],
                      alignment: Alignment.center,
                      child: const Text(
                        'Save Item',
                        style: TextStyle(
                          fontFamily: 'Fira Sans',
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: viewModel.onBuyNowPressed,
                    child: Container(
                      height: 79,
                      color: Colors.redAccent,
                      alignment: Alignment.center,
                      child: const Text(
                        'Buy Now',
                        style: TextStyle(
                          fontFamily: 'Fira Sans',
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  ProductdetailsViewmodel viewModelBuilder(BuildContext context) =>
      ProductdetailsViewmodel();
}
