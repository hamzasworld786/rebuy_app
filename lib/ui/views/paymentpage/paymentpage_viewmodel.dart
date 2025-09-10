import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:rebuy_app/app/app.locator.dart';
import 'package:rebuy_app/app/app.router.dart';

class PaymentpageViewmodel extends BaseViewModel {
  final _navService = locator<NavigationService>();

  void onProceedToOrderConfirmation() {
    _navService.navigateToOrderconfirmationView();
  }
}
