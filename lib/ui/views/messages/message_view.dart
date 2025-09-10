import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'message_viewmodel.dart';

class MessagesView extends StackedView<MessagesViewModel> {
  const MessagesView({super.key});

  @override
  MessagesViewModel viewModelBuilder(BuildContext context) =>
      MessagesViewModel();

  @override
  Widget builder(
    BuildContext context,
    MessagesViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: Colors.white,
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
                    "Messages",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      fontFamily: "Fira Sans",
                    ),
                  ),
                  GestureDetector(
                    onTap: viewModel
                        .onHamburgerPressed, // call the navigation method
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

            const SizedBox(height: 10),

            // 📩 Messages list
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 80),
                itemCount: 6, // 6 cards
                itemBuilder: (context, index) {
                  return const MessageCard(
                    profileImage: "assets/userg.png",
                    contactName: "DJI Mavic Mini 2 | Paul Molive",
                    lastMessage:
                        "You: Does it come with an additional battery?",
                    time: "9:03",
                    online: true,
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
                const Icon(Icons.message, color: Colors.white), // current
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// 📨 Message card widget
class MessageCard extends StatelessWidget {
  final String profileImage;
  final String contactName;
  final String lastMessage;
  final String time;
  final bool online;

  const MessageCard({
    super.key,
    required this.profileImage,
    required this.contactName,
    required this.lastMessage,
    required this.time,
    this.online = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      height: 90,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black12),
        color: Colors.white,
      ),
      child: Row(
        children: [
          // Profile + online indicator
          Stack(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundImage: AssetImage(profileImage),
              ),
              if (online)
                Positioned(
                  right: 2,
                  bottom: 2,
                  child: Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),

          // Contact + message
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Name
                Text(
                  contactName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    fontFamily: "Fira Sans",
                  ),
                ),
                const SizedBox(height: 6),
                // Last message
                Text(
                  lastMessage,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    fontFamily: "Fira Sans",
                    color: Colors.black87,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),

          // Time
          Text(
            time,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w300,
              fontFamily: "Fira Sans",
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}
