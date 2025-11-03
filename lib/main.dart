import 'package:flutter/material.dart';

void main() {
  runApp(const RestaurantMenuApp());
}

class RestaurantMenuApp extends StatelessWidget {
  const RestaurantMenuApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Menu Restaurant',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: Colors.grey[50],
      ),
      home: const MenuPage(),
    );
  }
}

class Dish {
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String category;

  Dish({
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
  });
}

class MenuPage extends StatefulWidget {
  const MenuPage({Key? key}) : super(key: key);

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  String selectedCategory = 'Formules';

  final List<String> categories = [
    'Formules',
    'Entrées',
    'Plats',
    'Desserts',
    'Boissons',
  ];

  final List<Dish> allDishes = [
    // Formules
    Dish(
      name: 'Formule Midi',
      description: 'Entrée + Plat au choix + Thé à la menthe',
      price: 12.90,
      imageUrl:
          'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=400',
      category: 'Formules',
    ),
    Dish(
      name: 'Formule Royale',
      description: 'Entrée + Tajine ou Couscous + Dessert + Boisson',
      price: 19.90,
      imageUrl:
          'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=400',
      category: 'Formules',
    ),

    // Entrées
    Dish(
      name: 'Salade Marocaine',
      description: 'Tomates, concombres, poivrons, oignons, citron',
      price: 4.50,
      imageUrl:
          'https://www.la-cuisine-marocaine.com/photos-recettes/salade-tomate-concombre-marocaine.jpg',
      category: 'Entrées',
    ),
    Dish(
      name: 'Harira',
      description: 'Soupe traditionnelle aux lentilles, pois chiches, viande',
      price: 5.50,
      imageUrl:
          'https://images.immediate.co.uk/production/volatile/sites/30/2021/09/Harira-0ad84c9.jpg?quality=90&webp=true&resize=440,400',
      category: 'Entrées',
    ),
    Dish(
      name: 'Briouates',
      description: 'Feuilletés frits à la viande hachée et épices',
      price: 6.90,
      imageUrl:
          'https://4passionfood.com/wp-content/uploads/2022/04/CB4255FE-65FF-466E-837F-A5757CE23777.png',
      category: 'Entrées',
    ),
    Dish(
      name: 'Zaalouk',
      description: 'Caviar d\'aubergines aux tomates et épices',
      price: 5.00,
      imageUrl:
          'https://assets.tmecosys.com/image/upload/t_web_rdp_recipe_584x480/img/recipe/ras/Assets/3c76fef0209f37a76080eac610e6fa60/Derivates/6a5fc636b0c9c3132be2f9dcdb2371e048b25d07.jpg',
      category: 'Entrées',
    ),

    // Plats
    Dish(
      name: 'Couscous Royal',
      description: 'Semoule, agneau, poulet, merguez, légumes de saison',
      price: 16.90,
      imageUrl:
          'https://as1.ftcdn.net/v2/jpg/03/93/40/72/1000_F_393407254_XjV4WwEAqG574jHjv6vgwVC3uoiZbjaz.jpg',
      category: 'Plats',
    ),
    Dish(
      name: 'Tajine d\'Agneau aux Pruneaux',
      description: 'Agneau fondant, pruneaux, amandes, miel, cannelle',
      price: 15.50,
      imageUrl:
          'https://assets.tmecosys.com/image/upload/t_web_rdp_recipe_584x480/img/recipe/ras/Assets/2eb177fb9b177a8bb73f7f5fc832ac51/Derivates/5d7a88c2f299758f6a010fba326d9d94baa73076.jpg',
      category: 'Plats',
    ),
    Dish(
      name: 'Tajine de Poulet aux Citrons',
      description: 'Poulet, citrons confits, olives vertes, safran',
      price: 14.90,
      imageUrl:
          'https://www.marechal-fraicheur.fr/media/cache/sylius_shop_product_large_thumbnail/07/97/f22b67d03bfeb780fe4ddb73d6d6.png',
      category: 'Plats',
    ),
    Dish(
      name: 'Cornes de Gazelle',
      description: 'Pâtisserie aux amandes, fleur d\'oranger',
      price: 5.50,
      imageUrl:
          'https://img.cuisineaz.com/660x660/2022/02/16/i182918-cornes-de-gazelle-aux-amandes-et-cannelle.jpeg',
      category: 'Desserts',
    ),
    Dish(
      name: 'Chebakia',
      description: 'Gâteau au miel et sésame, croustillant',
      price: 4.90,
      imageUrl:
          'https://assets.afcdn.com/recipe/20250228/158590_w1024h768c1cx3484cy2285cxt0cyt0cxb6968cyb4571.jpeg',
      category: 'Desserts',
    ),

    // Boissons
    Dish(
      name: 'Thé à la Menthe',
      description: 'Thé vert, menthe fraîche, sucre traditionnel',
      price: 3.00,
      imageUrl:
          'https://roadofkitchen.com/wp-content/uploads/2023/04/41-1.jpg',
      category: 'Boissons',
    ),
    Dish(
      name: 'Jus d\'Avocat',
      description: 'Avocat frais mixé, lait, sucre',
      price: 4.50,
      imageUrl:
          'https://ileauxepices.com/blog/wp-content/uploads/2018/03/jus-davocat-sant%C3%A9.jpg',
      category: 'Boissons',
    ),
  ];

  List<Dish> get filteredDishes {
    return allDishes
        .where((dish) => dish.category == selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'La Mare aux Cain',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        elevation: 2,
      ),
      body: Column(
        children: [
          _buildCategoryBar(),

          Expanded(child: _buildDishList()),
        ],
      ),
    );
  }

  Widget _buildCategoryBar() {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = category == selectedCategory;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
            child: _buildCategoryChip(category, isSelected),
          );
        },
      ),
    );
  }

  Widget _buildCategoryChip(String category, bool isSelected) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = category;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.orange : Colors.grey[200],
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: isSelected ? Colors.orange : Colors.grey[300]!,
            width: 2,
          ),
        ),
        child: Center(
          child: Text(
            category,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.grey[700],
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              fontSize: 15,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDishList() {
    if (filteredDishes.isEmpty) {
      return const Center(
        child: Text(
          'Aucun plat dans cette catégorie',
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: filteredDishes.length,
      itemBuilder: (context, index) {
        return _buildDishCard(filteredDishes[index]);
      },
    );
  }

  Widget _buildDishCard(Dish dish) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.network(
              dish.imageUrl,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 180,
                  color: Colors.grey[300],
                  child: const Icon(
                    Icons.restaurant,
                    size: 60,
                    color: Colors.grey,
                  ),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        dish.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${dish.price.toStringAsFixed(2)} €',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                Text(
                  dish.description,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                    height: 1.4,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
