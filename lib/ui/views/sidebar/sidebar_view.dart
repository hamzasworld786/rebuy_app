// import 'package:flutter/material.dart';
// import 'package:stacked/stacked.dart';
// import 'siderbar_modelview.dart';

// class SideBarView extends StatelessWidget {
//   const SideBarView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color.fromARGB(255, 255, 255, 255),
//       body: Stack(
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Top Row: ReBuy + Cross
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     const Text(
//                       "ReBuy",
//                       style: TextStyle(
//                         fontFamily: "Dosis",
//                         fontWeight: FontWeight.w800,
//                         fontSize: 32,
//                         color: Color(0xFF3C3C3C),
//                       ),
//                     ),
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.pop(context); // go back to home
//                       },
//                       child: Container(
//                         width: 50,
//                         height: 50,
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           border: Border.all(
//                             color: const Color.fromARGB(255, 255, 255, 255),
//                             width: 2,
//                           ),
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         alignment: Alignment.center,
//                         child: const Icon(
//                           Icons.close,
//                           size: 32,
//                           color: Color(0xFF3C3C3C),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 50),

//                 // Sidebar buttons
//                 buildSidebarButton(
//                   icon: Icons.person_outline,
//                   title: "My Account",
//                   subtitle: "Edit your details, account settings",
//                   onTap: () {
//                     Navigator.pushNamed(context, "/myaccount");
//                   },
//                 ),
//                 const SizedBox(height: 20),

//                 buildSidebarButton(
//                   icon: Icons.shopping_bag_outlined,
//                   title: "My Orders",
//                   subtitle: "View all your orders",
//                   onTap: () {},
//                 ),
//                 const SizedBox(height: 20),

//                 buildSidebarButton(
//                   icon: Icons.list_alt_outlined,
//                   title: "My Listings",
//                   subtitle: "View your product listing for sale",
//                   onTap: () {},
//                 ),
//                 const SizedBox(height: 20),

//                 buildSidebarButton(
//                   icon: Icons.favorite_border,
//                   title: "Liked Items",
//                   subtitle: "See the products you have wishlisted",
//                   onTap: () {},
//                 ),

//                 const SizedBox(height: 30),

//                 // Feedback and Sign Out buttons
//                 Row(
//                   children: [
//                     buildFeedbackButton(
//                       title: "Feedback",
//                       onTap: () {
//                         print("Feedback clicked");
//                       },
//                     ),
//                     const SizedBox(width: 20),
//                     buildSignOutButton(
//                       title: "Sign Out",
//                       onTap: () {
//                         print("Sign Out clicked");
//                       },
//                       backgroundColor: const Color.fromARGB(255, 65, 65, 65),
//                       borderColor: const Color.fromARGB(255, 65, 65, 65),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),

//           // Bottom wave
//           Positioned(
//             bottom: 0,
//             left: 0,
//             child: Wave(width: 414, height: 95, color: const Color(0xFFFF5A5F)),
//           ),
//         ],
//       ),
//     );
//   }

//   // Sidebar button
//   Widget buildSidebarButton({
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         width: 346,
//         height: 88,
//         decoration: BoxDecoration(
//           color: const Color(0xFFD4E4E6),
//           borderRadius: BorderRadius.circular(22),
//         ),
//         child: Row(
//           children: [
//             const SizedBox(width: 20),
//             Icon(icon, size: 30, color: const Color(0xFF3C3C3C)),
//             const SizedBox(width: 20),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(
//                     title,
//                     style: const TextStyle(
//                       fontFamily: "FiraSans",
//                       fontWeight: FontWeight.w500,
//                       fontSize: 24,
//                       color: Color(0xFF3C3C3C),
//                     ),
//                   ),
//                   const SizedBox(height: 5),
//                   Text(
//                     subtitle,
//                     style: const TextStyle(
//                       fontFamily: "Arial",
//                       fontWeight: FontWeight.w400,
//                       fontSize: 13,
//                       color: Color(0xFF3C3C3C),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // Feedback button
//   Widget buildFeedbackButton({
//     required String title,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         width: 165,
//         height: 44,
//         decoration: BoxDecoration(
//           color: const Color.fromARGB(255, 255, 255, 255),
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: const Color(0xFF3C3C3C), width: 2),
//         ),
//         alignment: Alignment.center,
//         child: Text(
//           title,
//           style: const TextStyle(
//             fontFamily: "FiraSans",
//             fontWeight: FontWeight.w600,
//             fontSize: 16,
//             color: Color.fromARGB(255, 64, 64, 64),
//           ),
//         ),
//       ),
//     );
//   }

//   // Sign Out button
//   Widget buildSignOutButton({
//     required String title,
//     required VoidCallback onTap,
//     Color backgroundColor = const Color.fromARGB(255, 64, 64, 64),
//     Color borderColor = const Color.fromARGB(255, 62, 62, 62),
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         width: 165,
//         height: 44,
//         decoration: BoxDecoration(
//           color: backgroundColor,
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: borderColor, width: 2),
//         ),
//         alignment: Alignment.center,
//         child: Text(
//           title,
//           style: const TextStyle(
//             fontFamily: "FiraSans",
//             fontWeight: FontWeight.w600,
//             fontSize: 16,
//             color: Colors.white,
//           ),
//         ),
//       ),
//     );
//   }

// }

// // 🔹 Wave Widget
// class Wave extends StatelessWidget {
//   final double width;
//   final double height;
//   final Color color;

//   const Wave({
//     super.key,
//     required this.width,
//     required this.height,
//     required this.color,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return ClipPath(
//       clipper: WaveClipper(),
//       child: Container(width: width, height: height, color: color),
//     );
//   }
// }

// // 🔹 CustomClipper for smooth bottom waves
// class WaveClipper extends CustomClipper<Path> {
//   @override
//   Path getClip(Size size) {
//     var path = Path();
//     path.moveTo(0, 0);
//     path.quadraticBezierTo(
//       size.width * 0.25,
//       size.height,
//       size.width * 0.5,
//       size.height * 0.5,
//     );
//     path.quadraticBezierTo(size.width * 0.75, 0, size.width, size.height * 0.5);
//     path.lineTo(size.width, size.height);
//     path.lineTo(0, size.height);
//     path.close();
//     return path;
//   }

//   @override
//   bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
// }
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'siderbar_modelview.dart';

class SideBarView extends StackedView<SiderbarViewModel> {
  const SideBarView({super.key});

  @override
  Widget builder(
    BuildContext context,
    SiderbarViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Row: ReBuy + Cross
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "ReBuy",
                      style: TextStyle(
                        fontFamily: "Dosis",
                        fontWeight: FontWeight.w800,
                        fontSize: 32,
                        color: Color(0xFF3C3C3C),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.close,
                          size: 32,
                          color: Color(0xFF3C3C3C),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 50),

                // Sidebar buttons
                buildSidebarButton(
                  icon: Icons.person_outline,
                  title: "My Account",
                  subtitle: "Edit your details, account settings",
                  onTap: viewModel.navigateToMyAccount,
                ),
                const SizedBox(height: 20),

                buildSidebarButton(
                  icon: Icons.shopping_bag_outlined,
                  title: "My Orders",
                  subtitle: "View all your orders",
                  onTap: viewModel.navigateToMyOrders,
                ),
                const SizedBox(height: 20),

                buildSidebarButton(
                  icon: Icons.list_alt_outlined,
                  title: "My Listings",
                  subtitle: "View your product listing for sale",
                  onTap: viewModel.navigateToMyListings,
                ),
                const SizedBox(height: 20),

                buildSidebarButton(
                  icon: Icons.favorite_border,
                  title: "Liked Items",
                  subtitle: "See the products you have wishlisted",
                  onTap: viewModel.navigateToLikedItems,
                ),
                const SizedBox(height: 30),

                // Feedback and Sign Out buttons
                Row(
                  children: [
                    buildFeedbackButton(
                      title: "Feedback",
                      onTap: viewModel.feedback,
                    ),
                    const SizedBox(width: 20),
                    buildSignOutButton(
                      title: "Sign Out",
                      onTap: viewModel.signOut,
                      backgroundColor: const Color(0xFF414141),
                      borderColor: const Color(0xFF414141),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Floating menu button example
          Positioned(
            right: 0,
            bottom: 0,
            child: GestureDetector(
              onTap: viewModel.onMenuPressed,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: const Icon(Icons.menu, size: 20, color: Colors.white),
              ),
            ),
          ),

          // Bottom wave
          Positioned(
            bottom: 0,
            left: 0,
            child: Wave(width: 414, height: 95, color: const Color(0xFFFF5A5F)),
          ),
        ],
      ),
    );
  }

  @override
  SiderbarViewModel viewModelBuilder(BuildContext context) =>
      SiderbarViewModel();

  // 🔹 Sidebar button
  Widget buildSidebarButton({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 346,
        height: 88,
        decoration: BoxDecoration(
          color: const Color(0xFFD4E4E6),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          children: [
            const SizedBox(width: 20),
            Icon(icon, size: 30, color: const Color(0xFF3C3C3C)),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontFamily: "FiraSans",
                      fontWeight: FontWeight.w500,
                      fontSize: 24,
                      color: Color(0xFF3C3C3C),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontFamily: "Arial",
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                      color: Color(0xFF3C3C3C),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Feedback button
  Widget buildFeedbackButton({
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 165,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFF3C3C3C), width: 2),
        ),
        alignment: Alignment.center,
        child: Text(
          title,
          style: const TextStyle(
            fontFamily: "FiraSans",
            fontWeight: FontWeight.w600,
            fontSize: 16,
            color: Color(0xFF404040),
          ),
        ),
      ),
    );
  }

  // 🔹 Sign Out button
  Widget buildSignOutButton({
    required String title,
    required VoidCallback onTap,
    Color backgroundColor = const Color(0xFF404040),
    Color borderColor = const Color(0xFF3E3E3E),
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 165,
        height: 44,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor, width: 2),
        ),
        alignment: Alignment.center,
        child: Text(
          title,
          style: const TextStyle(
            fontFamily: "FiraSans",
            fontWeight: FontWeight.w600,
            fontSize: 16,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

// 🔹 Wave Widget
class Wave extends StatelessWidget {
  final double width;
  final double height;
  final Color color;

  const Wave({
    super.key,
    required this.width,
    required this.height,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: WaveClipper(),
      child: Container(width: width, height: height, color: color),
    );
  }
}

// 🔹 CustomClipper for smooth bottom waves
class WaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.moveTo(0, 0);
    path.quadraticBezierTo(
      size.width * 0.25,
      size.height,
      size.width * 0.5,
      size.height * 0.5,
    );
    path.quadraticBezierTo(size.width * 0.75, 0, size.width, size.height * 0.5);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
