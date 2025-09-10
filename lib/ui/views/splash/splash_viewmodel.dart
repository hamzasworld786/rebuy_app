import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '../../../app/app.locator.dart';
import '../../../app/app.router.dart';

class SplashViewModel extends BaseViewModel {
  final _navigationService = locator<NavigationService>();

  Future<void> init() async {
    await Future.delayed(const Duration(milliseconds: 1000));

    // Navigate with Smart Animate (300ms)
    _navigationService.navigateToLoginView();
  }
}
