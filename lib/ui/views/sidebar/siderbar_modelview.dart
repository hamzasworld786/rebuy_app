import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:rebuy_app/app/app.locator.dart';
import 'package:rebuy_app/app/app.router.dart';

class SiderbarViewModel extends BaseViewModel {
  // NavigationService instance
  final _navService = locator<NavigationService>();

  // 🔹 Navigation Methods

  void navigateToMyAccount() {
    _navService.navigateToMyaccountView();
  }

  void navigateToMyOrders() {
    _navService.navigateToMyordersView();
  }

  void navigateToMyListings() {
    _navService.navigateToMylistingView();
  }

  void navigateToLikedItems() {
    _navService.navigateToLikeditemsView();
  }

  void feedback() {
    // Navigate to feedback screen
  }

  void signOut() {
    // Add your sign-out logic here
    print("User signed out");
    _navService.clearStackAndShow(Routes.loginView);
  }

  void onMenuPressed() {
    // Example: Open sidebar or navigate
    _navService.navigateToSideBarView();
  }
}
