import 'package:flutter_challenge/model/offer_model.dart';
import 'package:flutter_challenge/repository/offer_repo.dart';
import 'package:flutter_challenge/service/cart_service.dart';
import 'package:flutter_challenge/service/the_exceptions.dart';
import 'package:get/get.dart';

class OfferDetailsScreenController extends GetxController {
  final OfferRepo _offerRepo = Get.find<OfferRepo>();
  final CartService _cartService = Get.find<CartService>();

  final RxBool _isLoading = true.obs;
  final Rx<OfferModel?> _offer = Rx<OfferModel?>(null);
  final RxInt _selectedQuantity = 1.obs;

  bool get isLoading => _isLoading.value;
  OfferModel? get offer => _offer.value;
  int get selectedQuantity => _selectedQuantity.value;
  int get maxQuantity => (_offer.value?.quantityLeft ?? 1).clamp(1, 999);
  bool get canDecreaseQuantity => _selectedQuantity.value > 1;
  bool get canIncreaseQuantity => _selectedQuantity.value < maxQuantity;

  @override
  void onInit() {
    super.onInit();
    loadOffer();
  }

  Future<void> loadOffer() async {
    final offerId = Get.parameters['id'] ?? '';
    _isLoading.value = true;
    try {
      _offer.value = await _offerRepo.fetchOfferById(offerId);
      _selectedQuantity.value = 1;
    } on TheException catch (error) {
      Get.snackbar('error_generic'.tr, error.displayError());
    } finally {
      _isLoading.value = false;
    }
  }

  void increaseQuantity() {
    if (canIncreaseQuantity) {
      _selectedQuantity.value = _selectedQuantity.value + 1;
    }
  }

  void decreaseQuantity() {
    if (canDecreaseQuantity) {
      _selectedQuantity.value = _selectedQuantity.value - 1;
    }
  }

  Future<void> addToBag() async {
    final currentOffer = _offer.value;
    if (currentOffer == null) {
      return;
    }
    await _cartService.addOffer(currentOffer,
        quantity: _selectedQuantity.value);
    Get.snackbar(
      'add_to_bag'.tr,
      'added_to_bag_success'.trParams({'count': '$_selectedQuantity'}),
    );
  }
}
