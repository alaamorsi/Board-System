import 'package:flutter_bloc/flutter_bloc.dart';
import 'navigation_state.dart';

/// Cubit that manages which page is currently active.
class NavigationCubit extends Cubit<NavPage> {
  NavigationCubit() : super(NavPage.dashboard);

  void goTo(NavPage page) => emit(page);

  void goToDashboard() => emit(NavPage.dashboard);
  void goToProducts() => emit(NavPage.products);
  void goToOrders() => emit(NavPage.orders);
  void goToAnalytics() => emit(NavPage.analytics);
  void goToSettings() => emit(NavPage.settings);
}
