import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '../../../app/app.locator.dart';
import '../../../app/app.router.dart';

class homeViewModel extends BaseViewModel {
  final _navService = locator<NavigationService>();

  void onMenuPressed() {
    _navService.navigateToSideBarView();
  }

  void goToProductDetail() {
    _navService.navigateToProductdetailsView();
  }

  void goToExplore() {
    _navService.navigateToExploreView();
  }

  void goToLiked() {
    _navService.navigateToLikeditemsView();
  }

  void goToMessage() {
    _navService.navigateToMessagesView();
  }
}
