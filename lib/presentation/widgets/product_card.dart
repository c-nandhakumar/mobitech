import 'package:flutter/material.dart';
import 'package:mobitech/domain/models/product_model.dart';
import 'package:mobitech/presentation/screens/product_detail_screen.dart';
import 'package:mobitech/presentation/widgets/star_rating.dart';
import 'package:mobitech/utils/commons/read_more_widget.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;
  const ProductCard({required this.product, super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final width = size.width;

    return InkWell(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (context) {
              return ProductDetailScreen(product: product);
            },
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.only(bottom: 18, top: 18, left: 12, right: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(width: 0.1),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade400,
              blurRadius: 2,
              spreadRadius: 2,
              blurStyle: BlurStyle.normal,
              offset: Offset(0, 3),
            ),
          ],
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: size.height * 0.35,
              width: size.width,
              child: Hero(
                tag: product.image,
                child: Image.network(product.image),
              ),
            ),
            SizedBox(height: 18),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 6),
                  Text(
                    product.category,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "₹${product.price.toString()}",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 6),

                  StarRatingWidget(rating: product.rating.rate, size: 18),
                  SizedBox(height: 6),

                  ReadMoreText(text: product.description),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
