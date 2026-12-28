import 'package:codenova/models/service_item_model.dart';
import 'package:get/get.dart';

class ServicesController extends GetxController {
  final List<ServiceItemModel> _services = ServiceData.offered;

  /// Selected group. Null means all services.
  final Rxn<ServiceCategory> selectedCategory = Rxn<ServiceCategory>();

  /// Titles of the cards where "What's included" is open.
  final RxSet<String> openCards = <String>{}.obs;

  /// Index of the open question. -1 means all are closed.
  final RxInt openFaq = 0.obs;

  /// Only groups that have at least one service.
  List<ServiceCategory> get categories => ServiceCategory.values
      .where((category) => servicesOf(category).isNotEmpty)
      .toList();

  List<ServiceItemModel> servicesOf(ServiceCategory? category) {
    if (category == null) return _services;
    return _services
        .where((service) => service.category == category)
        .toList();
  }

  void selectCategory(ServiceCategory? category) {
    selectedCategory.value = category;
  }

  void toggleCard(String title) {
    if (!openCards.remove(title)) {
      openCards.add(title);
    }
  }

  void toggleFaq(int index) {
    openFaq.value = openFaq.value == index ? -1 : index;
  }
}