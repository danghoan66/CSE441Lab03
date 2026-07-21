import 'package:flutter/material.dart';

import 'widgets/category_badge.dart';
import 'widgets/food_item_card.dart';

void main() {
  runApp(const CanteenApp());
}

class CanteenApp extends StatelessWidget {
  const CanteenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Thực đơn Nhà ăn TLU',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
        ),
        useMaterial3: true,
      ),
      home: const CanteenScreen(),
    );
  }
}

class CanteenScreen extends StatefulWidget {
  const CanteenScreen({super.key});

  @override
  State<CanteenScreen> createState() {
    return _CanteenScreenState();
  }
}

class _CanteenScreenState extends State<CanteenScreen> {
  String selectedCategory = 'Tất cả';

  final List<String> categories = [
    'Tất cả',
    'Cơm',
    'Bún/Phở',
    'Đồ uống',
    'Tráng miệng',
  ];

  final List<Map<String, dynamic>> foods = [
    {
      'name': 'Cơm suất tự chọn',
      'category': 'Cơm',
      'price': 30,
      'available': true,
    },
    {
      'name': 'Cơm gà chiên',
      'category': 'Cơm',
      'price': 35,
      'available': true,
    },
    {
      'name': 'Bún bò Huế',
      'category': 'Bún/Phở',
      'price': 35,
      'available': true,
    },
    {
      'name': 'Phở gà',
      'category': 'Bún/Phở',
      'price': 35,
      'available': false,
    },
    {
      'name': 'Nước mía',
      'category': 'Đồ uống',
      'price': 12,
      'available': true,
    },
    {
      'name': 'Trà chanh',
      'category': 'Đồ uống',
      'price': 15,
      'available': true,
    },
    {
      'name': 'Sữa chua',
      'category': 'Tráng miệng',
      'price': 10,
      'available': true,
    },
    {
      'name': 'Hoa quả theo mùa',
      'category': 'Tráng miệng',
      'price': 20,
      'available': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> filteredFoods;

    if (selectedCategory == 'Tất cả') {
      filteredFoods = foods;
    } else {
      filteredFoods = foods.where((food) {
        return food['category'] == selectedCategory;
      }).toList();
    }

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text(
          'THỰC ĐƠN NHÀ ĂN TLU',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor:
            Theme.of(context).colorScheme.primaryContainer,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: Colors.white,
            padding: const EdgeInsets.symmetric(
              vertical: 12,
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
              ),
              child: Row(
                children: categories.map((category) {
                  return Padding(
                    padding: const EdgeInsets.only(
                      right: 8,
                    ),
                    child: CategoryBadge(
                      title: category,
                      selected:
                          selectedCategory == category,
                      onTap: () {
                        setState(() {
                          selectedCategory = category;
                        });
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filteredFoods.length,
              itemBuilder: (context, index) {
                final food = filteredFoods[index];

                return FoodItemCard(
                  name: food['name'],
                  category: food['category'],
                  price: food['price'],
                  isAvailable: food['available'],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}