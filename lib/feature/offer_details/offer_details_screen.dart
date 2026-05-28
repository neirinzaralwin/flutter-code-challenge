import 'package:flutter/material.dart';
import 'package:flutter_challenge/feature/offer_details/offer_details_screen_controller.dart';
import 'package:flutter_challenge/feature/shared_widget/the_button.dart';
import 'package:flutter_challenge/feature/shared_widget/the_network_image.dart';
import 'package:flutter_challenge/util/constants/app_colors.dart';
import 'package:flutter_challenge/util/styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class OfferDetailsScreen extends GetView<OfferDetailsScreenController> {
  const OfferDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('offer_details'.tr)),
      body: Obx(() {
        if (controller.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        final offer = controller.offer;
        if (offer == null) {
          return Center(
            child: Text('error_generic'.tr, style: Styles.regularText14()),
          );
        }

        return Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TheNetworkImage(
                      imageUrl: offer.imageUrl,
                      height: 220.h,
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    SizedBox(height: 16.h),
                    Text(offer.title, style: Styles.boldText18()),
                    SizedBox(height: 4.h),
                    Text(offer.storeName, style: Styles.regularText14()),
                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        Text(
                          '฿${offer.discountedPrice}',
                          style: Styles.boldText18(color: AppColors.primary),
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          '฿${offer.originalPrice}',
                          style: Styles.regularText14().copyWith(
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8.w,
                            vertical: 4.h,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.badgeDiscount,
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Text(
                            '-${offer.discountPercent}%',
                            style: Styles.sBoldText12(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    _detailRow('pickup_window'.tr, offer.pickupWindow),
                    _detailRow(
                      'quantity_left'.tr,
                      '${offer.quantityLeft} ${'items'.tr}',
                    ),
                    _detailRow(
                      'co2_saved'.tr,
                      '${offer.co2Kg.toStringAsFixed(1)} kg',
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: AppColors.divider)),
              ),
              child: Column(
                children: [
                  Obx(
                    () => Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('quantity'.tr, style: Styles.mediumText16()),
                        Row(
                          children: [
                            IconButton(
                              onPressed: controller.canDecreaseQuantity
                                  ? controller.decreaseQuantity
                                  : null,
                              icon: const Icon(Icons.remove_circle_outline),
                            ),
                            Text(
                              '${controller.selectedQuantity}',
                              style: Styles.boldText18(),
                            ),
                            IconButton(
                              onPressed: controller.canIncreaseQuantity
                                  ? controller.increaseQuantity
                                  : null,
                              icon: const Icon(Icons.add_circle_outline),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 8.h),
                  TheButton(
                    label: 'add_to_bag'.tr,
                    onPressed: controller.addToBag,
                  ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Styles.regularText14()),
          Text(value, style: Styles.mediumText16()),
        ],
      ),
    );
  }
}
