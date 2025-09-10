import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '../../../app/app.locator.dart';
import '../../../app/app.router.dart';

class MessagesViewModel extends BaseViewModel {
  final _navService = locator<NavigationService>();

  // Dummy data for messages
  final List<Map<String, dynamic>> messages = [
    {
      "name": "DJI Mavic Mini 2 | Paul Molive",
      "message": "You: Does it come with an additional battery?",
      "time": "9:03",
      "isOnline": true,
      "profilePic": "assets/images/userg.png", // Replace with asset
    },
    {
      "name": "Canon EOS 200D | Anna Sthesia",
      "message": "Yes, everything is included 😊",
      "time": "10:21",
      "isOnline": false,
      "profilePic": "assets/images/userg.png",
    },
    {
      "name": "Apple iPhone 14 | John Doe",
      "message": "You: Can we negotiate the price?",
      "time": "12:15",
      "isOnline": true,
      "profilePic": "assets/images/userg.png",
    },
    {
      "name": "HP Laptop | Sarah Lee",
      "message": "Sure, let’s talk more about it.",
      "time": "1:45",
      "isOnline": true,
      "profilePic": "assets/images/userg.png",
    },
    {
      "name": "Nike Air Jordans | Mark Smith",
      "message": "You: Are they available in size 10?",
      "time": "3:33",
      "isOnline": false,
      "profilePic": "assets/images/userg.png",
    },
    {
      "name": "Samsung Galaxy Watch | Emily Rose",
      "message": "Brand new, still in the box!",
      "time": "5:59",
      "isOnline": true,
      "profilePic": "assets/images/userg.png",
    },
  ];

  void goToHome() {
    _navService.navigateToHomeView();
  }

  void goToExplore() {
    _navService.navigateToExploreView();
  }

  void goToFavorites() {
    _navService.navigateToLikeditemsView();
  }

  void goToMessages() {
    _navService.navigateToMessagesView();
  }

  void onBackPressed() {
    _navService.back();
  }

  void onHamburgerPressed() {
    _navService.navigateToSideBarView();
  }
}
