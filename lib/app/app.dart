import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';
import '../ui/views/splash/splash_view.dart';
import '../ui/views/signup/signup_view.dart';
import '../ui/views/login/login_view.dart';
import '../ui/views/home/home_view.dart';
import '../ui/views/explore/explore_view.dart';
import '../ui/views/messages/message_view.dart';
import '../ui/views/myaccount/myaccount_view.dart';
import '../ui/views/likeditems/likeditems_view.dart';
import '../ui/views/mylisting/mylisting_view.dart';
import '../ui/views/myorders/myorders_view.dart';
import '../ui/views/sidebar/sidebar_view.dart';
import '../ui/views/productdetails/productdetails_view.dart';
import '../ui/views/purchaseform/purchaseform_view.dart';
import '../ui/views/orderconfrimation/orderconfirmation_view.dart';
import '../ui/views/paymentpage/paymentpage_view.dart';

@StackedApp(
  routes: [
    MaterialRoute(page: SplashView, initial: true),
    MaterialRoute(page: SignUpView),
    MaterialRoute(page: loginView),
    MaterialRoute(page: homeView),
    MaterialRoute(page: SideBarView),
    MaterialRoute(page: ExploreView),
    MaterialRoute(page: MessagesView),
    MaterialRoute(page: myaccountView),
    MaterialRoute(page: likeditemsView),
    MaterialRoute(page: mylistingView),
    MaterialRoute(page: myordersView),
    MaterialRoute(page: productdetailsView),
    MaterialRoute(page: purchaseformView),
    MaterialRoute(page: paymentpageView),
    MaterialRoute(page: orderconfirmationView),
  ],
  dependencies: [Singleton(classType: NavigationService)],
)
class App {}
