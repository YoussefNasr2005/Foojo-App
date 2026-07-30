import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:foojo_app/core/widgets/custom_textfield.dart';
import 'package:foojo_app/routing/app_routes.dart';

class SearchFood extends StatefulWidget {
  const SearchFood({super.key});

  @override
  State<SearchFood> createState() => _SearchFoodState();
}

class _SearchFoodState extends State<SearchFood> {
  //The Price for pizzaList | burgerList is to the Small Size
  List<Map<String, dynamic>> pizzaList = [
    {
      'title': 'Pepperoni Pizza',
      'picture': 'assets/images/pizza1.png',
      'description':
          'A classic favorite loaded with spicy pepperoni slices, rich tomato sauce, and melted mozzarella cheese on a crispy golden crust.',
      'price': '30',
      'ingredients': ['Pepperoni', 'Mozzarella', 'Tomato Sauce', 'Dough'],
    },
    {
      'title': 'Mushroom Pizza',
      'picture': 'assets/images/pizza2.png',
      'description':
          'A delicious vegetarian pizza topped with fresh mushrooms, creamy mozzarella cheese, and savory tomato sauce baked to perfection.',
      'price': '30',
      'ingredients': ['Mushroom', 'Mozzarella', 'Tomato Sauce', 'Olive Oil'],
    },
    {
      'title': 'Herb & Cheese Pizza',
      'picture': 'assets/images/pizza3.png',
      'description':
          'A light pizza topped with creamy cheese and fresh herbs, with no heavy sauce for a clean, fresh taste.',
      'price': '30',
      'ingredients': ['Cheese', 'Basil', 'Oregano', 'Cream Sauce'],
    },
    {
      'title': 'Supreme Pizza',
      'picture': 'assets/images/pizza4.png',
      'description':
          'A pizza loaded with mixed vegetables like peppers, olives, and mushrooms on tomato sauce with mozzarella.',
      'price': '30',
      'ingredients': [
        'Pepper',
        'Olives',
        'Mushroom',
        'Mozzarella',
        'Tomato Sauce',
      ],
    },
  ];
  List<Map<String, dynamic>> burgerList = [
    {
      'title': 'Double Cheeseburger',
      'picture': 'assets/images/burger1.png',
      'description':
          'A juicy double beef patty layered with melted cheese, creamy sauce, and toasted bun.',
      'price': '35',
      'ingredients': ['Beef Patty', 'Cheddar Cheese', 'Burger Bun', 'Sauce'],
    },
    {
      'title': 'Classic Special Sauce Burger',
      'picture': 'assets/images/burger2.png',
      'description':
          'A grilled beef burger topped with fresh lettuce, tomato, onion, and signature creamy sauce.',
      'price': '35',
      'ingredients': [
        'Beef Patty',
        'Lettuce',
        'Tomato',
        'Onion',
        'Special Sauce',
      ],
    },
    {
      'title': 'Fresh Veggie Beef Burger',
      'picture': 'assets/images/burger3.png',
      'description':
          'Beef patty stacked with fresh lettuce, tomato, and melted cheese, finished with smooth sauce.',
      'price': '35',
      'ingredients': [
        'Beef Patty',
        'Lettuce',
        'Tomato',
        'Cheese',
        'Cream Sauce',
      ],
    },
    {
      'title': 'Mini Slider Burger',
      'picture': 'assets/images/burger4.png',
      'description':
          'Small-sized burger with beef patty, fresh vegetables, cheese, and sauce. Perfect bite-sized snack.',
      'price': '35',
      'ingredients': ['Mini Beef Patty', 'Cheese', 'Bun', 'Sauce'],
    },
  ];
  late TextEditingController controller;
  final GlobalKey<FormState> _key = GlobalKey<FormState>();
  List<Map<String, dynamic>> filteredPizzaList = [];
  List<Map<String, dynamic>> filteredBurgerList = [];

  @override
  void initState() {
    super.initState();
    controller = TextEditingController();
    filteredPizzaList = pizzaList;
    filteredBurgerList = burgerList;

    controller.addListener(() {
      String input = controller.text.toLowerCase();

      setState(() {
        filteredPizzaList = pizzaList.where((item) {
          return item['title']!.toLowerCase().contains(input);
        }).toList();

        filteredBurgerList = burgerList.where((item) {
          return item['title']!.toLowerCase().contains(input);
        }).toList();
      });
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isPizza = GoRouterState.of(context).extra == true;
    final list = isPizza ? filteredPizzaList : filteredBurgerList;
    final pageTitle = isPizza ? 'Pizza House' : 'Burger Hub';
    // final title
    return Scaffold(
      appBar: AppBar(
        title: Text(pageTitle),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => GoRouter.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Form(
              key: _key,
              child: Column(
                children: [
                  SizedBox(
                    height: 55.h,
                    child: CustomTextFormField(
                      controller: controller,
                      prefixIcon: const Icon(Icons.search),
                      isPassword: false,
                      isName: false,
                      hintText: isPizza
                          ? 'Pepperoni Pizza'
                          : 'Double cheeseburger',
                    ),
                  ),
                  SizedBox(height: 31.h),
                  Column(
                    children: List.generate(list.length, (index) {
                      return GestureDetector(
                        onTap: () => GoRouter.of(
                          context,
                        ).pushNamed(AppRoutes.foodDetailes, extra: list[index]),
                        child: Card(
                          margin: const EdgeInsets.only(bottom: 16),
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius:const BorderRadiusGeometry.only(
                                  topLeft: Radius.circular(15),
                                  topRight: Radius.circular(15),
                                ),
                                child: Image.asset(
                                  list[index]['picture']!,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      list[index]['title']!,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(height: 6.h),
                                    Text(
                                      list[index]['description']!,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
