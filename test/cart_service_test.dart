import 'dart:convert';

import 'package:flutter_challenge/model/cart_item_model.dart';
import 'package:flutter_challenge/model/offer_model.dart';
import 'package:flutter_challenge/repository/cart_repo.dart';
import 'package:flutter_challenge/service/cart_service.dart';
import 'package:flutter_challenge/util/constants/app_constants.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(() {
    Get.reset();
  });

  tearDown(() {
    Get.reset();
  });

  test('cart total uses discounted prices from loaded cart', () async {
    const offer = OfferModel(
      id: 't1',
      title: 'Bakery Box',
      storeName: 'Green Loaf',
      category: 'bakery',
      originalPrice: 200,
      discountedPrice: 50,
      quantityLeft: 5,
      imageUrl: 'https://example.com/x.jpg',
      pickupWindow: '18:00 - 20:00',
      co2Kg: 1,
      isFavorite: false,
    );
    const item = CartItemModel(offer: offer, quantity: 3);
    final encodedCart = jsonEncode([item.toJson()]);

    SharedPreferences.setMockInitialValues({
      AppConstants.CART_PREF_KEY: encodedCart,
    });
    final prefs = await SharedPreferences.getInstance();
    Get.put<SharedPreferences>(prefs);
    Get.put<CartRepo>(CartRepo());
    final cartService = Get.put<CartService>(CartService());

    await cartService.refreshCart();

    expect(cartService.cartTotal, 150);
  });

  test('cart total sums multiple discounted items', () async {
    const bakeryOffer = OfferModel(
      id: 'offer_1',
      title: 'Bakery Box',
      storeName: 'Green Loaf',
      category: 'bakery',
      originalPrice: 350,
      discountedPrice: 99,
      quantityLeft: 4,
      imageUrl: 'https://example.com/bakery.jpg',
      pickupWindow: '18:00 - 20:00',
      co2Kg: 1.2,
      isFavorite: false,
    );
    const marketOffer = OfferModel(
      id: 'offer_2',
      title: 'Veggie Rescue',
      storeName: 'Fresh Lane',
      category: 'market',
      originalPrice: 420,
      discountedPrice: 129,
      quantityLeft: 2,
      imageUrl: 'https://example.com/market.jpg',
      pickupWindow: '17:30 - 19:30',
      co2Kg: 2.1,
      isFavorite: false,
    );
    const items = [
      CartItemModel(offer: bakeryOffer, quantity: 2),
      CartItemModel(offer: marketOffer, quantity: 1),
    ];

    SharedPreferences.setMockInitialValues({
      AppConstants.CART_PREF_KEY:
          jsonEncode(items.map((item) => item.toJson()).toList()),
    });
    final prefs = await SharedPreferences.getInstance();
    Get.put<SharedPreferences>(prefs);
    Get.put<CartRepo>(CartRepo());
    final cartService = Get.put<CartService>(CartService());

    await cartService.refreshCart();

    expect(cartService.cartTotal, (99 * 2) + 129);
    expect(cartService.itemCount, 3);
  });

  test('adding same offer repeatedly caps quantity to stock', () async {
    const limitedOffer = OfferModel(
      id: 'offer_cap',
      title: 'Limited Box',
      storeName: 'Cafe Limited',
      category: 'cafe',
      originalPrice: 200,
      discountedPrice: 80,
      quantityLeft: 3,
      imageUrl: 'https://example.com/limited.jpg',
      pickupWindow: '19:00 - 21:00',
      co2Kg: 0.7,
      isFavorite: false,
    );

    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    Get.put<SharedPreferences>(prefs);
    Get.put<CartRepo>(CartRepo());
    final cartService = Get.put<CartService>(CartService());

    await cartService.addOffer(limitedOffer, quantity: 2);
    await cartService.addOffer(limitedOffer, quantity: 5);

    expect(cartService.items.length, 1);
    expect(cartService.items.first.quantity, 3);
    expect(cartService.cartTotal, 240);
  });
}
