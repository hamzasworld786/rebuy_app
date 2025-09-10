import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '../../../app/app.locator.dart';
import '../../../app/app.router.dart';

class mylistingViewModel extends BaseViewModel {
  final _navService = locator<NavigationService>();

  /// 🔙 Back button action
  void onBackPressed() {
    _navService.back();
  }

  /// 🍔 Open sidebar
  void onHamburgerPressed() {
    _navService.navigateToSideBarView();
  }

  /// ⏮️ Pagination previous
  void goToPreviousPage() {
    // Add pagination logic if needed
  }

  /// ⏭️ Pagination next
  void goToNextPage() {
    // Add pagination logic if needed
  }

  /// 📄 Pagination page 1
  void goToPage1() {
    // Navigate or fetch data for Page 1
  }

  /// 📄 Pagination page 2
  void goToPage2() {
    // Navigate or fetch data for Page 2
  }
}
