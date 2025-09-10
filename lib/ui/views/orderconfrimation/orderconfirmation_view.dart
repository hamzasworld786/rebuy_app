import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'orderconfirmation_viewmodel.dart';

class orderconfirmationView extends StackedView<orderconfirmationViewModel> {
  const orderconfirmationView({super.key});

  @override
  Widget builder(
    BuildContext context,
    orderconfirmationViewModel viewModel,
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
          // Positioned(
          //   top: 149,
          //   left: 0,
          //   right: 0,
          //   child: SizedBox(
          //     height: 30,
          //     child: Row(
          //       mainAxisAlignment: MainAxisAlignment.center,
          //       children: [
          //         // Step 1 - Fully filled red circle
          //         Container(
          //           width: 30,
          //           height: 30,
          //           decoration: const BoxDecoration(
          //             color: Colors.redAccent,
          //             shape: BoxShape.circle,
          //           ),
          //         ),
          //         Container(width: 70, height: 5, color: Colors.redAccent),

          //         // Step 2 - Ring effect
          //         Stack(
          //           alignment: Alignment.center,
          //           children: [
          //             Container(
          //               width: 30,
          //               height: 30,
          //               decoration: BoxDecoration(
          //                 color: Colors.white,
          //                 shape: BoxShape.circle,
          //                 border: Border.all(color: Colors.redAccent, width: 3),
          //               ),
          //             ),
          //             Container(
          //               width: 18,
          //               height: 18,
          //               decoration: const BoxDecoration(
          //                 color: Colors.redAccent,
          //                 shape: BoxShape.circle,
          //               ),
          //             ),
          //           ],
          //         ),
          //         Container(width: 70, height: 5, color: Colors.redAccent),

          //         // Step 3 - White circle with red border
          //         Container(
          //           width: 30,
          //           height: 30,
          //           decoration: BoxDecoration(
          //             color: Colors.white,
          //             shape: BoxShape.circle,
          //             border: Border.all(color: Colors.redAccent, width: 3),
          //           ),
          //         ),
          //       ],
          //     ),
          //   ),
          // ),
          // Centered Progress Bar for Step 3
          Positioned(
            top: 149, // adjust based on your design
            left: 0,
            right: 0,
            child: SizedBox(
              height: 30,
              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.center, // center the entire bar
                children: [
                  // Step 1 - fully filled red circle
                  Container(
                    width: 30,
                    height: 30,
                    decoration: const BoxDecoration(
                      color: Colors.redAccent,
                      shape: BoxShape.circle,
                    ),
                  ),

                  // Line between Step 1 and Step 2
                  Container(width: 70, height: 5, color: Colors.redAccent),

                  // Step 2 - fully filled red circle
                  Container(
                    width: 30,
                    height: 30,
                    decoration: const BoxDecoration(
                      color: Colors.redAccent,
                      shape: BoxShape.circle,
                    ),
                  ),

                  // Line between Step 2 and Step 3
                  Container(width: 70, height: 5, color: Colors.redAccent),

                  // Step 3 - ring effect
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
                ],
              ),
            ),
          ),

          // "Order Confirmed" Text
          Positioned(
            top: 225,
            left: 35,
            child: const Text(
              'Order Confirmed',
              style: TextStyle(
                fontFamily: 'Fira Sans',
                fontWeight: FontWeight.w700,
                fontSize: 24,
                height: 1,
              ),
            ),
          ),

          // Confirmation Card
          Positioned(
            top: 280,
            left: 35,
            child: Container(
              width: 344,
              height: 289,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Green Tick Icon
                  Positioned(
                    top: 20,
                    child: Container(
                      width: 62,
                      height: 62,
                      decoration: const BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 40,
                      ),
                    ),
                  ),
                  // Payment Success Text
                  Positioned(
                    top: 120,
                    child: SizedBox(
                      width: 284,
                      height: 129,
                      child: const Text(
                        'Your payment for\n₹ 25,149\nis successful',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Fira Sans',
                          fontWeight: FontWeight.w700,
                          fontSize: 36,
                          height: 1,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Product Card (before bottom button)
          Positioned(
            top: 580,
            left: 35,
            child: Container(
              width: 344,
              height: 124,
              decoration: BoxDecoration(
                color: const Color.fromARGB(64, 71, 201, 114),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  // Product Image
                  Container(
                    width: 100,
                    height: 100,
                    margin: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: const DecorationImage(
                        image: AssetImage('assets/batman1.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Product Details
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Product Title
                      const SizedBox(
                        width: 195,
                        height: 48,
                        child: Text(
                          'Shure podcast micro-\nphone',
                          style: TextStyle(
                            fontFamily: 'Fira Sans',
                            fontWeight: FontWeight.w600,
                            fontSize: 20,
                            height: 1,
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),
                      // Tracking ID
                      const Text(
                        'Tracking ID: 989896654',
                        style: TextStyle(
                          fontFamily: 'Fira Sans',
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                          height: 1,
                        ),
                      ),
                      const SizedBox(height: 5),
                      // Order ID
                      const Text(
                        'Order ID: 985654841656589',
                        style: TextStyle(
                          fontFamily: 'Fira Sans',
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                          height: 1,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Bottom "Go To Home" button
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: GestureDetector(
              onTap: viewModel.onHome,
              child: Container(
                height: 79,
                color: Colors.redAccent,
                alignment: Alignment.center,
                child: const Text(
                  'Go To Home',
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
  orderconfirmationViewModel viewModelBuilder(BuildContext context) =>
      orderconfirmationViewModel();
}
