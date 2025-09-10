import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '../../../app/app.locator.dart';
import '../../../app/app.router.dart';

class likedItemsViewModel extends BaseViewModel {
  final _navService = locator<NavigationService>();

  /// Navigate to Sidebar Screen
  void onHamburgerPressed() {
    _navService.navigateToSideBarView();
  }

  /// Navigate to Product Details Screen
  void goToProductDetail() {
    _navService.navigateToProductdetailsView();
  }

  /// Navigate back to previous screen
  void onBackPressed() {
    _navService.back();
  }

  /// Pagination handlers
  void goToPage1() {
    // Logic for page 1 (if using dynamic content)
    // For now, you can add your state handling here
  }

  void goToPage2() {
    // Logic for page 2
  }

  void goToNextPage() {
    // Logic for next page
  }

  void goToPreviousPage() {
    // Logic for previous page
  }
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
}
