import 'package:flutter/material.dart';

import 'category_badge.dart';
import 'price_tag.dart';

class FoodItemCard extends StatefulWidget {
  final String name;
  final String category;
  final int price;
  final bool isAvailable;

  const FoodItemCard({
    super.key,
    required this.name,
    required this.category,
    required this.price,
    required this.isAvailable,
  });

  @override
  State<FoodItemCard> createState() {
    return _FoodItemCardState();
  }
}

class _FoodItemCardState extends State<FoodItemCard> {
  int rating = 0;

  void selectRating(int value) {
    setState(() {
      rating = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: widget.isAvailable ? 1 : 0.65,
      child: Card(
        elevation: 3,
        margin: const EdgeInsets.only(bottom: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.name,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  PriceTag(
                    price: widget.price,
                  ),
                ],
              ),

              const SizedBox(height: 10),

              Row(
                children: [
                  CategoryBadge(
                    title: widget.category,
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: widget.isAvailable
                          ? Colors.green.shade50
                          : Colors.red.shade50,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      widget.isAvailable
                          ? 'Còn hàng'
                          : 'Hết hàng',
                      style: TextStyle(
                        color: widget.isAvailable
                            ? Colors.green.shade800
                            : Colors.red.shade800,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              const Text(
                'Đánh giá món ăn:',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 4),

              Row(
                children: List.generate(5, (index) {
                  return GestureDetector(
                    onTap: () {
                      selectRating(index + 1);
                    },
                    child: Icon(
                      index < rating
                          ? Icons.star
                          : Icons.star_border,
                      color: Colors.amber,
                      size: 30,
                    ),
                  );
                }),
              ),

              if (rating > 0)
                Text(
                  'Bạn đã đánh giá $rating sao',
                  style: TextStyle(
                    color: Colors.grey.shade700,
                    fontSize: 12,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}