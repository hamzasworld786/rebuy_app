import 'package:stacked/stacked.dart';
import 'package:rebuy_app/app/app.locator.dart';
import 'package:rebuy_app/app/app.router.dart';
import 'package:stacked_services/stacked_services.dart';

class purchaseformViewModel extends BaseViewModel {
  final _navService = locator<NavigationService>();

  void onBackPressed() {
    _navService.back();
  }

  void onProceedToPayment() {
    _navService.navigateToPaymentpageView();
  }
}
