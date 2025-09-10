import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '../../../app/app.locator.dart';
import '../../../app/app.router.dart';

class ExploreViewModel extends BaseViewModel {
  final _navService = locator<NavigationService>();

  void onBackPressed() {
    _navService.back();
  }

  void goToHome() {
    _navService.navigateToHomeView();
  }

  void goToFavorites() {
    _navService.navigateToLikeditemsView();
  }

  void goToMessages() {
    _navService.navigateToMessagesView();
  }

  void onHamburgerPressed() {
    _navService.navigateToSideBarView();
  }
}
