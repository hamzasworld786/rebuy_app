import 'package:stacked/stacked.dart';
import 'package:rebuy_app/app/app.locator.dart';
import 'package:rebuy_app/app/app.router.dart';
import 'package:stacked_services/stacked_services.dart';

class ProductdetailsViewmodel extends BaseViewModel {
  final _navService = locator<NavigationService>();

  void onBuyNowPressed() {
    _navService.navigateToPurchaseformView(); // Navigate to Purchase Form
  }

  void onSaveItemPressed() {
    print("Item saved!");
  }
}
