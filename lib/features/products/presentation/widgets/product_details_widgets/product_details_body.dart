import 'dart:developer';
import 'package:carousel_slider/carousel_controller.dart';
import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:laza_ecommerce_app/config/routing/routes.dart';
import 'package:laza_ecommerce_app/config/theme/app_colors.dart';
import 'package:laza_ecommerce_app/config/theme/app_style.dart';
import 'package:laza_ecommerce_app/core/widgets/carousel_slider.dart';
import 'package:laza_ecommerce_app/core/widgets/custom_cached_image.dart';
import 'package:laza_ecommerce_app/features/products/presentation/widgets/product_card.dart';
import 'package:go_router/go_router.dart';

class ProductDetailsBody extends StatelessWidget {
  const ProductDetailsBody({super.key});

  @override
  Widget build(BuildContext context) {
    log("ddd");

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ProductSliderCover(
            images: [
              "https://media.istockphoto.com/id/1397790017/photo/a-close-up-view-of-an-unrecognizable-females-hand-holding-some-beauty-product.webp?a=1&b=1&s=612x612&w=0&k=20&c=dqOqCT_rcJypQ1TbSTco5rV0WC_7b1p-A2ijg9Qa3Uc=",
              "https://media.istockphoto.com/id/2177135894/photo/the-inside-of-a-working-warehouse-dispatch-centre.webp?a=1&b=1&s=612x612&w=0&k=20&c=3xVP2qD7AH8faztTkSR1bGGaiwT8kVA9fjhXCFct0Z4=",
              "https://images.unsplash.com/photo-1616423641454-caa695af6a0f?w=900&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTR8fHByb2R1Y3QlMjBpbWFnZXxlbnwwfHwwfHx8MA%3D%3D",
            ],
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "أدوات".tr(),
                  style: AppTextStyles.regular16.copyWith(
                    color: AppColors.textSubtle,
                    fontWeight: FontWeight.w300,
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "200",
                      style: AppTextStyles.bold24.copyWith(
                        color: AppColors.primary1,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "نقطة".tr(),
                      style: AppTextStyles.regular14.copyWith(
                        color: AppColors.primary1,
                        fontWeight: FontWeight.w300,
                        height: 1.9,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),
          Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "عدة كهربائية متكاملة للحرفيين".tr(),
                  style: AppTextStyles.medium16.copyWith(
                    color: AppColors.textMain,
                  ),
                ),
                SizedBox(height: 4),
                InlineExpandableText(
                  text:
                      " على عدة كهربائية متكاملة مصممة خصيصًا لتلبي احتياجات الحرفيين والفنيين في أعمال الصيانة والتركيبات اليومي على عدة كهربائية متكاملة مصممة خصيصًا لتلبي احتياجات الحرفيين والفنيين في أعمال الصيانة والتركيبات اليومية"
                          .tr(),
                  style: AppTextStyles.regular14.copyWith(
                    color: AppColors.textSubtle,
                  ),
                  moreStyle: AppTextStyles.regular14.copyWith(
                    color: AppColors.primary1,
                    decoration: TextDecoration.underline,
                  ),
                ),
                SizedBox(height: 16),
                // SectionHeader(
                //   title: "المنتجات الأكثر مبيعا".tr(),
                //   onViewAllPressed: () => context.push(
                //     Routes.productShowMore,
                //     extra: {"title": "المنتجات الأكثر مبيعا"},
                //   ),
                // ),
                SizedBox(
                  height: 300,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return ProductCard();
                    },
                    separatorBuilder: (context, index) => const Divider(),
                    itemCount: 5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ProductSliderCover extends StatefulWidget {
  const ProductSliderCover({super.key, required this.images});

  final List<String> images;

  @override
  ProductSliderCoverState createState() => ProductSliderCoverState();
}

class ProductSliderCoverState extends State<ProductSliderCover> {
  final _controller = CarouselSliderController();
  int _currentPageIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            CustomSlider(
              autoPlay: false,
              viewportFraction: 1,
              height: 300,
              items: widget.images.reversed
                  .map(
                    (image) =>
                        CustomCachedImage(imagePath: image, borderRadius: 0),
                  )
                  .toList(),
              controller: _controller,
              onPageChanged: (index, reason) => setState(() {
                _currentPageIndex = index;
              }),
            ),
            if (widget.images.length > 1)
              Positioned(
                bottom: 10,
                left: 0,
                right: 0,
                child: Center(
                  child: CustomIndicator(
                    dotHeight: 4,
                    dotWidth: 10,
                    count: widget.images.length,
                    currentPageIndex: _currentPageIndex,
                    onDotClicked: (index) =>
                        setState(() => _controller.animateToPage(index)),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class InlineExpandableText extends StatefulWidget {
  final String text;
  final TextStyle? style;
  final TextStyle? moreStyle;
  final int trimLines;

  const InlineExpandableText({
    super.key,
    required this.text,
    this.style,
    this.moreStyle,
    this.trimLines = 2,
  });

  @override
  State<InlineExpandableText> createState() => _InlineExpandableTextState();
}

class _InlineExpandableTextState extends State<InlineExpandableText> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final textSpan = TextSpan(text: widget.text, style: widget.style);

        final tp = TextPainter(
          text: textSpan,
          maxLines: widget.trimLines,
          textDirection: TextDirection.rtl,
        )..layout(maxWidth: constraints.maxWidth);

        // لو النص مش أطول من trimLines → اعرضه عادي
        if (!tp.didExceedMaxLines) {
          return Text(widget.text, style: widget.style);
        }

        return RichText(
          textDirection: TextDirection.rtl,
          text: TextSpan(
            style: widget.style,
            children: [
              TextSpan(
                text: _expanded
                    ? widget.text
                    : _trimText(
                        widget.text,
                        tp,
                        constraints.maxWidth,
                        widget.trimLines,
                      ),
              ),
              TextSpan(
                text: _expanded ? "  أقل" : ".....المزيد",
                style: widget.moreStyle?.copyWith(),
                recognizer: TapGestureRecognizer()
                  ..onTap = () => setState(() => _expanded = !_expanded),
              ),
            ],
          ),
        );
      },
    );
  }

  /// قص النص بناءً على عدد الأسطر المطلوبة
  String _trimText(
    String text,
    TextPainter tp,
    double maxWidth,
    int trimLines,
  ) {
    // بنجيب position عند نهاية آخر سطر مرئي
    final endIndex = tp
        .getPositionForOffset(Offset(80, tp.preferredLineHeight * trimLines))
        .offset;

    // لو النص أقصر → رجعه عادي
    if (endIndex >= text.length) return text;

    return text.substring(0, endIndex - 10); // نقص شوية عشان ما يقطعش الكلمة
  }
}
