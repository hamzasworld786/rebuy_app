// import 'package:flutter/material.dart';
// import 'package:stacked/stacked.dart';
// import 'explore_viewmodel.dart';

// class ExploreView extends StackedView<ExploreViewModel> {
//   const ExploreView({super.key});

//   @override
//   Widget builder(
//     BuildContext context,
//     ExploreViewModel viewModel,
//     Widget? child,
//   ) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       extendBody: true,
//       body: SafeArea(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // 🔝 Top bar
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   // Back button
//                   GestureDetector(
//                     onTap: viewModel.onBackPressed,
//                     child: Container(
//                       width: 46,
//                       height: 46,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(12),
//                         border: Border.all(color: Colors.black, width: 1),
//                       ),
//                       child: const Icon(
//                         Icons.arrow_back_ios,
//                         size: 16,
//                         color: Colors.black,
//                       ),
//                     ),
//                   ),
//                   const Text(
//                     "Explore",
//                     style: TextStyle(
//                       fontSize: 26,
//                       fontWeight: FontWeight.bold,
//                       fontFamily: "Fira Sans",
//                     ),
//                   ),
//                   Container(
//                     width: 46,
//                     height: 46,
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(color: Colors.black, width: 1),
//                     ),
//                     child: const Icon(
//                       Icons.menu,
//                       size: 22,
//                       color: Colors.black,
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             // 🔍 Search bar
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
//               child: TextField(
//                 decoration: InputDecoration(
//                   hintText: "Search for books, guitar and more...",
//                   prefixIcon: const Icon(Icons.search),
//                   filled: true,
//                   fillColor: const Color(0xFFF5F5F5),
//                   contentPadding: const EdgeInsets.symmetric(vertical: 0),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(30),
//                     borderSide: BorderSide.none,
//                   ),
//                 ),
//               ),
//             ),

//             // 🔘 Filter chips (categories)
//             SizedBox(
//               height: 40,
//               child: ListView(
//                 scrollDirection: Axis.horizontal,
//                 padding: const EdgeInsets.symmetric(horizontal: 20),
//                 children: [
//                   _buildChip("Books"),
//                   _buildChip("Game"),
//                   _buildChip("Music"),
//                   _buildChip("Camera"),
//                   _buildChip("Shoes"),
//                   _buildChip("Clothes"),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 10),

//             // 📦 Product list
//             Expanded(
//               child: ListView.builder(
//                 padding: const EdgeInsets.symmetric(horizontal: 16),
//                 itemCount: 5,
//                 itemBuilder: (context, index) {
//                   return const ProductCard(
//                     user: "Cliff Hanger",
//                     location: "El Dorado",
//                     image: "assets/batman1.png",
//                     title: "Cordoba Mini Guitar",
//                     subtitle: "Make: Cordoba | Year: 2020",
//                     price: "₹ 25,000",
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),

//       // ⬇ Floating bottom nav bar (wired to ViewModel)
//       bottomNavigationBar: Padding(
//         padding: const EdgeInsets.only(bottom: 20),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(30),
//           child: Container(
//             margin: const EdgeInsets.symmetric(horizontal: 40),
//             height: 54,
//             decoration: BoxDecoration(
//               color: Colors.black.withOpacity(0.8),
//               borderRadius: BorderRadius.circular(30),
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 IconButton(
//                   onPressed: viewModel.goToHome,
//                   icon: const Icon(Icons.home, color: Colors.white),
//                 ),
//                 const Icon(Icons.explore, color: Colors.white),
//                 const CircleAvatar(
//                   backgroundColor: Colors.white,
//                   child: Icon(Icons.camera_alt, color: Colors.black),
//                 ),
//                 IconButton(
//                   onPressed: viewModel.goToFavorites,
//                   icon: const Icon(Icons.favorite, color: Colors.white),
//                 ),
//                 IconButton(
//                   onPressed: viewModel.goToMessages,
//                   icon: const Icon(Icons.message, color: Colors.white),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   @override
//   ExploreViewModel viewModelBuilder(BuildContext context) => ExploreViewModel();

//   Widget _buildChip(String label) {
//     return Container(
//       margin: const EdgeInsets.only(right: 8),
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       decoration: BoxDecoration(
//         color: Colors.black,
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Text(
//         label,
//         style: const TextStyle(
//           color: Colors.white,
//           fontFamily: "Fira Sans",
//           fontWeight: FontWeight.w500,
//         ),
//       ),
//     );
//   }
// }

// // 🏷️ Product Card widget
// class ProductCard extends StatelessWidget {
//   final String user, location, image, title, subtitle, price;

//   const ProductCard({
//     super.key,
//     required this.user,
//     required this.location,
//     required this.image,
//     required this.title,
//     required this.subtitle,
//     required this.price,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 16),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Colors.black12),
//         color: Colors.white,
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // 👤 User row
//           ListTile(
//             leading: const CircleAvatar(
//               backgroundImage: AssetImage("assets/user.png"),
//             ),
//             title: Text(
//               user,
//               style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
//             ),
//             subtitle: Text(
//               location,
//               style: const TextStyle(fontSize: 12, color: Colors.black54),
//             ),
//             trailing: const Icon(Icons.more_vert),
//           ),

//           // 🖼️ Product image
//           ClipRRect(
//             borderRadius: BorderRadius.circular(8),
//             child: Image.asset(
//               image,
//               height: 180,
//               width: double.infinity,
//               fit: BoxFit.cover,
//             ),
//           ),

//           // 📋 Product info
//           Padding(
//             padding: const EdgeInsets.all(12.0),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       title,
//                       style: const TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     Text(
//                       subtitle,
//                       style: const TextStyle(
//                         fontSize: 12,
//                         color: Colors.black54,
//                       ),
//                     ),
//                   ],
//                 ),
//                 Row(
//                   children: [
//                     Text(
//                       price,
//                       style: const TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                       ),
//                     ),
//                     const SizedBox(width: 8),
//                     const Icon(Icons.favorite_border, color: Colors.red),
//                   ],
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
import 'explore_viewmodel.dart';

class ExploreView extends StackedView<ExploreViewModel> {
  const ExploreView({super.key});

  @override
  ExploreViewModel viewModelBuilder(BuildContext context) => ExploreViewModel();

  @override
  Widget builder(
    BuildContext context,
    ExploreViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ✅ Allow body to show behind floating nav bar
      extendBody: true,

      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔝 Top bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: viewModel.onBackPressed,
                    child: Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.black, width: 1),
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios,
                        size: 16,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  const Text(
                    "Explore",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      fontFamily: "Fira Sans",
                    ),
                  ),
                  GestureDetector(
                    onTap: viewModel
                        .onHamburgerPressed, // call your navigation method
                    child: Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.black, width: 1),
                      ),
                      child: const Icon(
                        Icons.menu,
                        size: 22,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // 🔍 Search bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search for books, guitar and more...",
                  prefixIcon: Container(
                    margin: const EdgeInsets.all(5),
                    width: 18.9,
                    height: 18,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: const Color(0xFF999999),
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Icon(
                      Icons.search,
                      size: 18,
                      color: Color(0xFF999999),
                    ),
                  ),
                  filled: true,
                  fillColor: const Color(0xFFF5F5F5),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            // 🔘 Filter chips
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  _buildChip("Books"),
                  _buildChip("Game"),
                  _buildChip("Music"),
                  _buildChip("Camera"),
                  _buildChip("Shoes"),
                  _buildChip("Clothes"),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // 📦 Product list
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(
                  16,
                  0,
                  16,
                  80,
                ), // ✅ add padding so nav bar won’t hide last card
                itemCount: 5,
                itemBuilder: (context, index) {
                  return const ProductCard(
                    user: "Cliff Hanger",
                    location: "El Dorado",
                    image: "assets/batman1.png",
                    title: "Cordoba Mini Guitar",
                    subtitle: "Make: Cordoba | Year: 2020",
                    price: "₹ 25,000",
                  );
                },
              ),
            ),
          ],
        ),
      ),

      // ⬇ Floating bottom nav bar
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          child: Container(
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
                const Icon(Icons.explore, color: Colors.white), // current
                const CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(Icons.camera_alt, color: Colors.black),
                ),
                GestureDetector(
                  onTap: viewModel.goToFavorites,
                  child: const Icon(Icons.favorite, color: Colors.white),
                ),
                GestureDetector(
                  onTap: viewModel.goToMessages,
                  child: const Icon(Icons.message, color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildChip(String label) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontFamily: "Fira Sans",
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final String user, location, image, title, subtitle, price;

  const ProductCard({
    super.key,
    required this.user,
    required this.location,
    required this.image,
    required this.title,
    required this.subtitle,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black12),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: const CircleAvatar(
              backgroundImage: AssetImage("assets/user.png"),
            ),
            title: Text(
              user,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            subtitle: Text(
              location,
              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
            trailing: const Icon(Icons.more_vert),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              image,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      price,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.favorite_border, color: Colors.red),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
