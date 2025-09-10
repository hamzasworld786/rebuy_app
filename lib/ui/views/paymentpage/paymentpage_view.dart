// import 'package:flutter/material.dart';
// import 'package:stacked/stacked.dart';
// import 'paymentpage_viewmodel.dart';

// class paymentpageView extends StackedView<PaymentpageViewmodel> {
//   const paymentpageView({super.key});

//   @override
//   Widget builder(
//     BuildContext context,
//     PaymentpageViewmodel viewModel,
//     Widget? child,
//   ) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F5F5),
//       body: Stack(
//         children: [
//           // Back Button
//           Positioned(
//             top: 64,
//             left: 27,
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

//           // ReBuy Title
//           Positioned(
//             top: 64,
//             left: 274,
//             child: const Text(
//               'ReBuy',
//               style: TextStyle(
//                 fontFamily: 'Dosis',
//                 fontWeight: FontWeight.w800,
//                 fontSize: 32,
//                 color: Color(0xFF3C3C3C),
//               ),
//             ),
//           ),

//           Positioned(
//             top: 149,
//             left: 100,
//             //right: 0,
//             child: SizedBox(
//               width: 330,
//               height: 30,
//               child: Row(
//                 children: [
//                   // Step 1 - Fully filled red circle
//                   Container(
//                     width: 30,
//                     height: 30,
//                     decoration: const BoxDecoration(
//                       color: Colors.redAccent, // fully filled
//                       shape: BoxShape.circle,
//                     ),
//                   ),

//                   // Line between Step 1 and Step 2
//                   Container(width: 70, height: 5, color: Colors.redAccent),

//                   // Step 2 - Outer white circle with red border, inner red circle (ring effect)
//                   Stack(
//                     alignment: Alignment.center,
//                     children: [
//                       Container(
//                         width: 30,
//                         height: 30,
//                         decoration: BoxDecoration(
//                           color: Colors.white, // outer background
//                           shape: BoxShape.circle,
//                           border: Border.all(
//                             color: Colors.redAccent, // outer border
//                             width: 3,
//                           ),
//                         ),
//                       ),
//                       Container(
//                         width: 18, // inner circle smaller
//                         height: 18,
//                         decoration: const BoxDecoration(
//                           color: Colors.redAccent, // inner filled circle
//                           shape: BoxShape.circle,
//                         ),
//                       ),
//                     ],
//                   ),

//                   // Line between Step 2 and Step 3
//                   Container(width: 70, height: 5, color: Colors.redAccent),

//                   // Step 3 - White circle with red border
//                   Container(
//                     width: 30,
//                     height: 30,
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       shape: BoxShape.circle,
//                       border: Border.all(color: Colors.redAccent, width: 3),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),

//           Positioned(
//             top: 221,
//             left: 35,
//             child: Container(
//               width: 344,
//               height: 225,
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Product Title
//                   const Text(
//                     'Shure podcast microphone',
//                     style: TextStyle(
//                       fontFamily: 'Fira Sans',
//                       fontWeight: FontWeight.w600,
//                       fontSize: 20,
//                       height: 1,
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   // Make & Year
//                   RichText(
//                     text: const TextSpan(
//                       children: [
//                         TextSpan(
//                           text: 'Make: ',
//                           style: TextStyle(
//                             fontFamily: 'Fira Sans',
//                             fontWeight: FontWeight.w400,
//                             fontSize: 16,
//                             height: 1,
//                             color: Colors.black,
//                           ),
//                         ),
//                         TextSpan(
//                           text: 'Shure',
//                           style: TextStyle(
//                             fontFamily: 'Fira Sans',
//                             fontWeight: FontWeight.w500,
//                             fontSize: 16,
//                             height: 1,
//                             color: Colors.black,
//                           ),
//                         ),
//                         TextSpan(
//                           text: ' | Year: 2020',
//                           style: TextStyle(
//                             fontFamily: 'Fira Sans',
//                             fontWeight: FontWeight.w400,
//                             fontSize: 16,
//                             height: 1,
//                             color: Colors.black,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   // Payment Details Title
//                   const Text(
//                     'Payment details',
//                     style: TextStyle(
//                       fontFamily: 'Fira Sans',
//                       fontWeight: FontWeight.w700,
//                       fontSize: 20,
//                       height: 1,
//                     ),
//                   ),
//                   const SizedBox(height: 15),
//                   // Product Cost Row
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: const [
//                       Text(
//                         'Product cost:',
//                         style: TextStyle(
//                           fontFamily: 'Fira Sans',
//                           fontWeight: FontWeight.w400,
//                           fontSize: 18,
//                           height: 1,
//                         ),
//                       ),
//                       Text(
//                         '₹ 24,999',
//                         style: TextStyle(
//                           fontFamily: 'Fira Sans',
//                           fontWeight: FontWeight.w400,
//                           fontSize: 18,
//                           height: 1,
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 8),
//                   // Shipping Fee Row
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: const [
//                       Text(
//                         'Shipping fee:',
//                         style: TextStyle(
//                           fontFamily: 'Fira Sans',
//                           fontWeight: FontWeight.w400,
//                           fontSize: 18,
//                           height: 1,
//                         ),
//                       ),
//                       Text(
//                         '₹ 150',
//                         style: TextStyle(
//                           fontFamily: 'Fira Sans',
//                           fontWeight: FontWeight.w400,
//                           fontSize: 18,
//                           height: 1,
//                         ),
//                         textAlign: TextAlign.right,
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 10),
//                   // Total Row
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: const [
//                       Text(
//                         'Total:',
//                         style: TextStyle(
//                           fontFamily: 'Fira Sans',
//                           fontWeight: FontWeight.w700,
//                           fontSize: 18,
//                           height: 1,
//                         ),
//                       ),
//                       Text(
//                         '₹ 25,149',
//                         style: TextStyle(
//                           fontFamily: 'Fira Sans',
//                           fontWeight: FontWeight.w700,
//                           fontSize: 18,
//                           height: 1,
//                         ),
//                         textAlign: TextAlign.right,
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),

//           // "Select Card" title
//           Positioned(
//             top: 474,
//             left: 35,
//             child: const Text(
//               'Select card',
//               style: TextStyle(
//                 fontFamily: 'Fira Sans',
//                 fontWeight: FontWeight.w700,
//                 fontSize: 24,
//                 height: 1,
//               ),
//             ),
//           ),

//           // Scrollable Card Selector
//           Positioned(
//             top: 521,
//             left: 35,
//             child: SizedBox(
//               height: 160,
//               width: 344,
//               child: SingleChildScrollView(
//                 scrollDirection: Axis.horizontal,
//                 child: Row(
//                   children: [
//                     // Card 1
//                     Container(
//                       width: 280,
//                       height: 160,
//                       margin: const EdgeInsets.only(
//                         right: 13,
//                       ), // spacing between cards
//                       decoration: BoxDecoration(
//                         border: Border.all(color: Colors.grey, width: 1),
//                         borderRadius: BorderRadius.circular(12),
//                         image: const DecorationImage(
//                           image: AssetImage('assets/card1.png'),
//                           fit: BoxFit.cover,
//                         ),
//                       ),
//                     ),
//                     // Card 2
//                     Container(
//                       width: 280,
//                       height: 160,
//                       decoration: BoxDecoration(
//                         border: Border.all(color: Colors.grey, width: 1),
//                         borderRadius: BorderRadius.circular(12),
//                         image: const DecorationImage(
//                           image: AssetImage('assets/card1.png'),
//                           fit: BoxFit.cover,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),

//           // CVV Container + Label
//           Positioned(
//             top: 729,
//             left: 44,
//             child: Container(
//               width: 211,
//               height: 35,
//               decoration: BoxDecoration(
//                 color: Color(0xFFF5F5F5), // optional background color
//                 borderRadius: BorderRadius.circular(22),
//               ),
//               alignment: Alignment.centerLeft,
//               padding: const EdgeInsets.only(left: 12),
//               child: const Text(
//                 'Enter CVV:',
//                 style: TextStyle(
//                   fontFamily: 'Fira Sans',
//                   fontWeight: FontWeight.w800,
//                   fontSize: 24,
//                   height: 1,
//                 ),
//               ),
//             ),
//           ),

//           // CVV TextField Container
//           Positioned(
//             top: 729,
//             left: 200,
//             child: Container(
//               width: 91,
//               height: 35,
//               decoration: BoxDecoration(
//                 color: Colors.grey[200],
//                 borderRadius: BorderRadius.circular(22),
//                 border: Border.all(color: Colors.grey, width: 1),
//               ),
//               alignment: Alignment.center,
//               child: const Text(
//                 'CVV',
//                 style: TextStyle(
//                   fontFamily: 'Fira Sans',
//                   fontWeight: FontWeight.w400,
//                   fontSize: 24,
//                   height: 1,
//                   letterSpacing: 18.5 * 0.01, // approx 18.5%
//                 ),
//               ),
//             ),
//           ),

//           // Bottom button row
//           Positioned(
//             bottom: 0,
//             left: 0,
//             right: 0,
//             child: GestureDetector(
//               onTap: viewModel.onProceedToOrderConfirmation,
//               child: Container(
//                 height: 79,
//                 color: Colors.redAccent,
//                 alignment: Alignment.center,
//                 child: const Text(
//                   'Pay Now',
//                   style: TextStyle(
//                     fontFamily: 'Fira Sans',
//                     fontWeight: FontWeight.w600,
//                     fontSize: 18,
//                     color: Colors.white,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   PaymentpageViewmodel viewModelBuilder(BuildContext context) =>
//       PaymentpageViewmodel();
// }
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'paymentpage_viewmodel.dart';

class paymentpageView extends StackedView<PaymentpageViewmodel> {
  const paymentpageView({super.key});

  @override
  Widget builder(
    BuildContext context,
    PaymentpageViewmodel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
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

          // Centered Progress Bar
          Positioned(
            top: 149,
            left: 0,
            right: 0,
            child: SizedBox(
              height: 30,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Step 1 - Fully filled red circle
                  Container(
                    width: 30,
                    height: 30,
                    decoration: const BoxDecoration(
                      color: Colors.redAccent,
                      shape: BoxShape.circle,
                    ),
                  ),
                  Container(width: 70, height: 5, color: Colors.redAccent),

                  // Step 2 - Ring effect
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.redAccent, width: 3),
                        ),
                      ),
                      Container(
                        width: 18,
                        height: 18,
                        decoration: const BoxDecoration(
                          color: Colors.redAccent,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ),
                  Container(width: 70, height: 5, color: Colors.redAccent),

                  // Step 3 - White circle with red border
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.redAccent, width: 3),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Product + Payment Card
          Positioned(
            top: 221,
            left: 35,
            child: Container(
              width: 344,
              height: 225,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Shure podcast microphone',
                    style: TextStyle(
                      fontFamily: 'Fira Sans',
                      fontWeight: FontWeight.w600,
                      fontSize: 20,
                      height: 1,
                    ),
                  ),
                  const SizedBox(height: 8),
                  RichText(
                    text: const TextSpan(
                      children: [
                        TextSpan(
                          text: 'Make: ',
                          style: TextStyle(
                            fontFamily: 'Fira Sans',
                            fontWeight: FontWeight.w400,
                            fontSize: 16,
                            height: 1,
                            color: Colors.black,
                          ),
                        ),
                        TextSpan(
                          text: 'Shure',
                          style: TextStyle(
                            fontFamily: 'Fira Sans',
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            height: 1,
                            color: Colors.black,
                          ),
                        ),
                        TextSpan(
                          text: ' | Year: 2020',
                          style: TextStyle(
                            fontFamily: 'Fira Sans',
                            fontWeight: FontWeight.w400,
                            fontSize: 16,
                            height: 1,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    'Payment details',
                    style: TextStyle(
                      fontFamily: 'Fira Sans',
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                      height: 1,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        'Product cost:',
                        style: TextStyle(
                          fontFamily: 'Fira Sans',
                          fontWeight: FontWeight.w400,
                          fontSize: 18,
                          height: 1,
                        ),
                      ),
                      Text(
                        '₹ 24,999',
                        style: TextStyle(
                          fontFamily: 'Fira Sans',
                          fontWeight: FontWeight.w400,
                          fontSize: 18,
                          height: 1,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        'Shipping fee:',
                        style: TextStyle(
                          fontFamily: 'Fira Sans',
                          fontWeight: FontWeight.w400,
                          fontSize: 18,
                          height: 1,
                        ),
                      ),
                      Text(
                        '₹ 150',
                        style: TextStyle(
                          fontFamily: 'Fira Sans',
                          fontWeight: FontWeight.w400,
                          fontSize: 18,
                          height: 1,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        'Total:',
                        style: TextStyle(
                          fontFamily: 'Fira Sans',
                          fontWeight: FontWeight.w700,
                          fontSize: 18,
                          height: 1,
                        ),
                      ),
                      Text(
                        '₹ 25,149',
                        style: TextStyle(
                          fontFamily: 'Fira Sans',
                          fontWeight: FontWeight.w700,
                          fontSize: 18,
                          height: 1,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // "Select Card" title
          Positioned(
            top: 455,
            left: 35,
            child: const Text(
              'Select card',
              style: TextStyle(
                fontFamily: 'Fira Sans',
                fontWeight: FontWeight.w700,
                fontSize: 24,
                height: 1,
              ),
            ),
          ),

          // Horizontal Card Selector
          Positioned(
            top: 495,
            left: 35,
            child: SizedBox(
              height: 160,
              width: 344,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Container(
                      width: 280,
                      height: 160,
                      margin: const EdgeInsets.only(right: 13),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey, width: 1),
                        borderRadius: BorderRadius.circular(12),
                        image: const DecorationImage(
                          image: AssetImage('assets/card1.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Container(
                      width: 280,
                      height: 160,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey, width: 1),
                        borderRadius: BorderRadius.circular(12),
                        image: const DecorationImage(
                          image: AssetImage('assets/card1.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // CVV input
          Positioned(
            top: 675,
            left: 44,
            child: Container(
              width: 211,
              height: 35,
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(22),
              ),
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.only(left: 12),
              child: const Text(
                'Enter CVV:',
                style: TextStyle(
                  fontFamily: 'Fira Sans',
                  fontWeight: FontWeight.w800,
                  fontSize: 24,
                  height: 1,
                ),
              ),
            ),
          ),
          Positioned(
            top: 675,
            left: 200,
            child: Container(
              width: 91,
              height: 35,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: Colors.grey, width: 1),
              ),
              alignment: Alignment.center,
              child: const Text(
                'CVV',
                style: TextStyle(
                  fontFamily: 'Fira Sans',
                  fontWeight: FontWeight.w400,
                  fontSize: 24,
                  height: 1,
                  letterSpacing: 18.5 * 0.01,
                ),
              ),
            ),
          ),

          // Bottom "Pay Now" button
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: GestureDetector(
              onTap: viewModel.onProceedToOrderConfirmation,
              child: Container(
                height: 79,
                color: Colors.redAccent,
                alignment: Alignment.center,
                child: const Text(
                  'Pay Now',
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
    );
  }

  @override
  PaymentpageViewmodel viewModelBuilder(BuildContext context) =>
      PaymentpageViewmodel();
}
