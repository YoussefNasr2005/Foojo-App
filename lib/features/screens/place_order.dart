import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:foojo_app/core/styles/app_text_style.dart';
import 'package:foojo_app/routing/app_routes.dart';
import 'package:go_router/go_router.dart';

class PlaceOrder extends StatefulWidget {
  const PlaceOrder({super.key});

  @override
  State<PlaceOrder> createState() => _PlaceOrderState();
}

class _PlaceOrderState extends State<PlaceOrder> {
  int selectedIndex = -1;
  String? selectedImage;
  final List<String> paymentMethod = [
    'assets/images/cash.png',
    'assets/images/visa.png',
    'assets/images/masterCard.png',
    'assets/images/paypal.png',
  ];

  final List<String> paymentMethodTitle = [
    'Cash',
    'Visa',
    'Mastercard',
    'Paypal',
  ];

  @override
  Widget build(BuildContext context) {
    String totalPrice = GoRouterState.of(context).extra as String? ?? "";
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.blueGrey.shade100,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => GoRouter.of(context).pop(),
        ),
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Wrap(
                spacing: 30.w,
                children: List.generate(
                  paymentMethod.length,
                  (index) => Column(
                    children: [
                      GestureDetector(
                        onTap: () => setState(() {
                          selectedIndex = index;
                        }),
                        child: Stack(
                          children: [
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              height: 72.h,
                              width: 85.w,
                              decoration: BoxDecoration(
                                border: selectedIndex == index
                                    ? Border.all(color: Colors.blue)
                                    : null,
                                borderRadius: BorderRadius.circular(10.r),
                                color: selectedIndex == index
                                    ? Colors.transparent
                                    : Colors.white,
                              ),
                              child: Image.asset(paymentMethod[index]),
                            ),
                            if (selectedIndex == index)
                              Positioned(
                                right: 0,
                                child: Container(
                                  height: 24,
                                  width: 24,
                                  decoration: BoxDecoration(
                                    color: const Color(0xff7D0000),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      width: 2,
                                      color: Colors.white,
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.check,
                                    color: Colors.white,
                                    size: 16.sp,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),

                      SizedBox(height: 7.h),
                      Text(
                        paymentMethodTitle[index],
                        style: AppTextStyle.blackRegular14C12.copyWith(
                          fontSize: 16.sp,
                        ),
                      ),
                      SizedBox(height: 20.h),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              selectedIndex != -1 &&
                      paymentMethodTitle[selectedIndex] == 'Mastercard'
                  ? _masterCardFuetuers(
                      paymentMethod[selectedIndex],
                      totalPrice,
                    )
                  : const SizedBox.shrink(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _masterCardFuetuers(String selectedImage, String totalPrice) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          decoration: InputDecoration(
            prefixIcon: Image.asset(selectedImage),
            label: Text(
              '************* 436',
              style: AppTextStyle.blackRegular14C12.copyWith(
                color: Colors.grey.shade600,
              ),
            ),
          ),
        ),
        SizedBox(height: 30.h),

        ElevatedButton(
          onPressed: () {},
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add, size: 24.sp),
              SizedBox(width: 10.w),
              Text('Add New Card', style: AppTextStyle.whiteRegular14),
            ],
          ),
        ),

        SizedBox(height: 150.h),
        Text('Total: $totalPrice'),

        SizedBox(height: 20.h),

        ElevatedButton(
          onPressed: () {
            GoRouter.of(context).pushNamed(AppRoutes.locationAccess);
          },
          child: Text('Pay & Confirm', style: AppTextStyle.whiteRegular14),
        ),
      ],
    );
  }
}
