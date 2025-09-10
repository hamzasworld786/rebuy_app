import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'purchaseform_viewmodel.dart';

class purchaseformView extends StackedView<purchaseformViewModel> {
  const purchaseformView({super.key});

  @override
  Widget builder(
    BuildContext context,
    purchaseformViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Stack(
        children: [
          // ReBuy Title
          Positioned(
            top: 64,
            left: 274,
            child: Text(
              'ReBuy',
              style: const TextStyle(
                fontFamily: 'Dosis',
                fontWeight: FontWeight.w800,
                fontSize: 32,
                color: Colors.black,
              ),
            ),
          ),

          // Back Button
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
                  border: Border.all(width: 1, color: Colors.black),
                ),
                child: const Center(child: Icon(Icons.arrow_back, size: 24)),
              ),
            ),
          ),

          // Progress Bar
          // Positioned(
          //   top: 149,
          //   left: 98,
          //   child: Row(
          //     children: [
          //       // Eclipse 1
          //       Container(
          //         width: 30,
          //         height: 30,
          //         decoration: const BoxDecoration(
          //           color: Color(0xFFFF5A5F),
          //           shape: BoxShape.circle,
          //         ),
          //         child: Center(
          //           child: Container(
          //             width: 14.5,
          //             height: 14.5,
          //             decoration: BoxDecoration(
          //               color: Color(0xFFFF5A5F),
          //               shape: BoxShape.circle,
          //               border: Border.all(width: 4, color: Color(0xFFFF5A5F)),
          //             ),
          //           ),
          //         ),
          //       ),
          //       // Line 1
          //       Container(width: 69, height: 5, color: const Color(0xFFFF5A5F)),
          //       // Eclipse 2
          //       Container(
          //         width: 30,
          //         height: 30,
          //         decoration: BoxDecoration(
          //           border: Border.all(width: 5, color: Color(0xFFFF5A5F)),
          //           shape: BoxShape.circle,
          //         ),
          //       ),
          //       // Line 2
          //       Container(width: 70, height: 5, color: const Color(0xFFFF5A5F)),
          //       // Eclipse 3
          //       Container(
          //         width: 30,
          //         height: 30,
          //         decoration: BoxDecoration(
          //           border: Border.all(width: 5, color: Color(0xFFFF5A5F)),
          //           shape: BoxShape.circle,
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
          // Progress Bar
          // Progress Bar
          Positioned(
            top: 149, // your desired vertical position
            left: 0,
            right: 0,
            child: SizedBox(
              height: 30,
              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.center, // center the progress bar
                children: [
                  // Step 1 - ring effect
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

                  // Line between Step 1 and Step 2
                  Container(width: 70, height: 5, color: Colors.redAccent),

                  // Step 2 - ring effect
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: Colors.white, // inside white
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.redAccent,
                        width: 3,
                      ), // red border
                    ),
                  ),

                  // Line between Step 2 and Step 3
                  Container(width: 70, height: 5, color: Colors.redAccent),

                  // Step 3 - white circle with red border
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

          // Product Card
          Positioned(
            top: 221,
            left: 35,
            child: Container(
              width: 344,
              height: 124,
              decoration: BoxDecoration(
                color: const Color.fromARGB(
                  64,
                  126,
                  174,
                  174,
                ), //Color.fromARGB(90, 120, 255, 255), // #087E8B40
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  // Product Image
                  Container(
                    width: 100,
                    height: 100,
                    margin: const EdgeInsets.only(
                      left: 12,
                      top: 12,
                      bottom: 12,
                    ),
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
                            height: 1, // line-height 100%
                          ),
                        ),
                      ),
                      // Make & Year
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
                      const SizedBox(height: 5),
                      // Price
                      const Text(
                        '₹ 24,999',
                        style: TextStyle(
                          fontFamily: 'Fira Sans',
                          fontWeight: FontWeight.w600,
                          fontSize: 24,
                          color: Color(0xFF087E8B), // red/teal color for text
                          height: 1,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Shipping Address Card
          // Shipping Address Card
          Positioned(
            top: 395,
            left: 35,
            child: Container(
              width: 344,
              height: 173,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  // Shipping Address Title
                  const Positioned(
                    top: 16,
                    left: 16,
                    child: Text(
                      'Shipping address',
                      style: TextStyle(
                        fontFamily: 'Fira Sans',
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  // Address Content
                  const Positioned(
                    top: 48,
                    left: 16,
                    child: SizedBox(
                      width: 293,
                      child: Text(
                        'Alice Eve\n2074, Half and Half Drive\nHialeah, Florida - 33012\nPh: +1 561-230-0033',
                        style: TextStyle(
                          fontFamily: 'Fira Sans',
                          fontWeight: FontWeight.w400,
                          fontSize: 18,
                          height: 1.2,
                        ),
                      ),
                    ),
                  ),
                  // Edit Button at bottom-right
                  Positioned(
                    bottom: 16,
                    right: 16,
                    child: Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: const Color(
                          0xFFF5F5F5,
                        ), // background: rgba(245, 245, 245, 1)
                        borderRadius: BorderRadius.circular(
                          23,
                        ), // makes it circular
                      ),
                      child: IconButton(
                        icon: const Icon(
                          Icons.edit,
                          size: 18,
                          color: Colors.black,
                        ),
                        onPressed: () {
                          print('Edit Shipping Address');
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            top: 618,
            left: 35,
            child: Container(
              width: 344,
              height: 148,
              decoration: BoxDecoration(
                color: Colors.white, // Background: rgba(255,255,255,1)
                borderRadius: BorderRadius.circular(12),
              ),
              child: Stack(
                children: [
                  // "Invoice details" title
                  const Positioned(
                    top: 20,
                    left: 13, // Adjusted relative to container
                    child: Text(
                      'Invoice details',
                      style: TextStyle(
                        fontFamily: 'Fira Sans',
                        fontWeight: FontWeight.w700,
                        fontSize: 20,
                      ),
                    ),
                  ),
                  // Product cost label
                  const Positioned(
                    top: 53,
                    left: 11,
                    child: Text(
                      'Product cost:',
                      style: TextStyle(
                        fontFamily: 'Fira Sans',
                        fontWeight: FontWeight.w400,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  // Product cost value
                  const Positioned(
                    top: 53,
                    right: 12,
                    child: Text(
                      '₹ 24,999',
                      style: TextStyle(
                        fontFamily: 'Fira Sans',
                        fontWeight: FontWeight.w400,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  // Shipping fee label
                  const Positioned(
                    top: 78,
                    left: 11,
                    child: Text(
                      'Shipping fee:',
                      style: TextStyle(
                        fontFamily: 'Fira Sans',
                        fontWeight: FontWeight.w400,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  // Shipping fee value
                  const Positioned(
                    top: 78,
                    right: 12,
                    child: Text(
                      '₹ 150',
                      style: TextStyle(
                        fontFamily: 'Fira Sans',
                        fontWeight: FontWeight.w400,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  // Total label
                  const Positioned(
                    top: 108,
                    left: 11,
                    child: Text(
                      'Total:',
                      style: TextStyle(
                        fontFamily: 'Fira Sans',
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  // Total value
                  const Positioned(
                    top: 108,
                    right: 12,
                    child: Text(
                      '₹ 25,149',
                      style: TextStyle(
                        fontFamily: 'Fira Sans',
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Proceed to Payment Button
          Positioned(
            bottom: 0,
            child: GestureDetector(
              onTap: viewModel.onProceedToPayment,
              child: Container(
                width: 414,
                height: 79,
                color: const Color(0xFFFF5A5F),
                child: Center(
                  child: Container(
                    width: 278,
                    height: 37,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(color: Color(0xFFFF5A5F)),
                    child: const Text(
                      'Proceed to Payment',
                      style: TextStyle(
                        fontFamily: 'Fira Sans',
                        fontWeight: FontWeight.w800,
                        fontSize: 24,
                        color: Colors.white,
                      ),
                    ),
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
  purchaseformViewModel viewModelBuilder(BuildContext context) =>
      purchaseformViewModel();
}
