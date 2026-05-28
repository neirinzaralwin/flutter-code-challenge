import 'package:flutter_challenge/model/offer_model.dart';
import 'package:flutter_challenge/repository/offer_repo.dart';
import 'package:flutter_challenge/service/the_exceptions.dart';
import 'package:get/get.dart';

enum OfferFilter { all, bakery, cafe, market }

class HomeScreenController extends GetxController {
  final OfferRepo _offerRepo = Get.find<OfferRepo>();

  final RxBool _isLoading = true.obs;
  final RxBool _hasError = false.obs;
  final RxList<OfferModel> _offers = <OfferModel>[].obs;
  final Rx<OfferFilter> _activeFilter = OfferFilter.all.obs;
  final RxString _searchQuery = ''.obs;

  bool get isLoading => _isLoading.value;
  bool get hasError => _hasError.value;
  List<OfferModel> get offers => _offers;
  OfferFilter get activeFilter => _activeFilter.value;
  String get searchQuery => _searchQuery.value;

  List<OfferModel> get visibleOffers {
    final normalizedQuery = _searchQuery.value.trim().toLowerCase();
    return _offers.where((offer) {
      final matchesCategory = switch (_activeFilter.value) {
        OfferFilter.all => true,
        OfferFilter.bakery => offer.category == 'bakery',
        OfferFilter.cafe => offer.category == 'cafe',
        OfferFilter.market => offer.category == 'market',
      };

      if (normalizedQuery.isEmpty) {
        return matchesCategory;
      }

      final matchesSearch =
          offer.title.toLowerCase().contains(normalizedQuery) ||
              offer.storeName.toLowerCase().contains(normalizedQuery);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  void onInit() {
    super.onInit();
    fetchOffers();
  }

  Future<void> fetchOffers() async {
    _isLoading.value = true;
    _hasError.value = false;
    try {
      final data = await _offerRepo.fetchOffers();
      _offers.assignAll(data);
    } on TheException catch (e) {
      _hasError.value = true;
      Get.snackbar('error_generic'.tr, e.displayError());
    } finally {
      _isLoading.value = false;
    }
  }

  void setFilter(OfferFilter filter) {
    _activeFilter.value = filter;
  }

  void setSearchQuery(String value) {
    _searchQuery.value = value;
  }

  Future<void> toggleFavorite(String offerId) async {
    await _offerRepo.toggleFavorite(offerId);
    final updatedOffers = _offers.map((offer) {
      if (offer.id != offerId) {
        return offer;
      }
      return offer.copyWith(isFavorite: !offer.isFavorite);
    }).toList();
    _offers.assignAll(updatedOffers);
  }

  Future<void> onRefresh() => fetchOffers();
}
