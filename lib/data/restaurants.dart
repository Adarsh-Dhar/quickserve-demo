import 'package:flutter/material.dart';

@immutable
class MenuItem {
  const MenuItem({
    required this.name,
    required this.description,
    required this.price,
  });

  final String name;
  final String description;
  final double price;
}

@immutable
class MenuCategory {
  const MenuCategory({
    required this.name,
    required this.items,
  });

  final String name;
  final List<MenuItem> items;

  int get itemCount => items.length;
}

@immutable
class Restaurant {
  const Restaurant({
    required this.name,
    required this.rating,
    required this.cuisinesSummary,
    required this.itemsCount,
    required this.categoriesCount,
    required this.isOpen,
    required this.scheduleText,
    this.menuCategories = const [],
  });

  final String name;
  final double rating;
  final String cuisinesSummary;
  final int itemsCount;
  final int categoriesCount;
  final bool isOpen;
  final String scheduleText;
  final List<MenuCategory> menuCategories;

  String get availabilityLabel =>
      '$itemsCount available items • $categoriesCount categories';

  bool get hasMenu => menuCategories.isNotEmpty;
}

const List<Restaurant> restaurantsList = [
  Restaurant(
    name: 'Pizza Den',
    rating: 4.4,
    cuisinesSummary: 'Pizza (Veg), Pizza (Non-Veg), Stromboli +26 more',
    itemsCount: 276,
    categoriesCount: 29,
    isOpen: true,
    scheduleText: 'Closes at 10:00 PM',
    menuCategories: pizzaDenMenu,
  ),
  Restaurant(
    name: 'ABI\'S Kitchen',
    rating: 3.9,
    cuisinesSummary: 'Noodles, Soup, Rice +15 more',
    itemsCount: 159,
    categoriesCount: 18,
    isOpen: true,
    scheduleText: 'Closes at 10:00 PM',
  ),
  Restaurant(
    name: 'Gokul Pure Veg',
    rating: 4.2,
    cuisinesSummary: 'South Indian, Soup, Poori Sabji +13 more',
    itemsCount: 187,
    categoriesCount: 16,
    isOpen: true,
    scheduleText: 'Closes at 10:00 PM',
  ),
  Restaurant(
    name: 'Daawat',
    rating: 3.9,
    cuisinesSummary: 'Soup, Tandoori, Starter (Veg) +8 more',
    itemsCount: 118,
    categoriesCount: 11,
    isOpen: true,
    scheduleText: 'Closes at 10:00 PM',
  ),
  Restaurant(
    name: 'Chhote Nawab',
    rating: 4.3,
    cuisinesSummary:
        'Soup (Veg), Soup (Non-Veg), Starter (Veg) +18 more',
    itemsCount: 307,
    categoriesCount: 21,
    isOpen: true,
    scheduleText: 'Closes at 10:00 PM',
  ),
  Restaurant(
    name: 'Zum Zum',
    rating: 3.7,
    cuisinesSummary: 'Biryani, Twister, Sandwich +9 more',
    itemsCount: 90,
    categoriesCount: 12,
    isOpen: false,
    scheduleText: 'Opens at 5:00 PM',
  ),
  Restaurant(
    name: 'Renuka',
    rating: 4.0,
    cuisinesSummary: 'Dosa, Soup, Salad +14 more',
    itemsCount: 251,
    categoriesCount: 17,
    isOpen: true,
    scheduleText: 'Closes at 10:00 PM',
  ),
  Restaurant(
    name: 'Paapi Pet',
    rating: 4.4,
    cuisinesSummary:
        'Chinese Non-Veg Starter, Chinese Veg Starter, Tandoori Non-Veg Starters +14 more',
    itemsCount: 178,
    categoriesCount: 17,
    isOpen: true,
    scheduleText: 'Closes at 10:00 PM',
  ),
  Restaurant(
    name: 'Zaiqua',
    rating: 3.9,
    cuisinesSummary: 'Breads, Biryani, Shawarma +13 more',
    itemsCount: 141,
    categoriesCount: 16,
    isOpen: true,
    scheduleText: 'Closes at 10:00 PM',
  ),
  Restaurant(
    name: 'Paapi Pet 3.0',
    rating: 4.0,
    cuisinesSummary: 'MANDI, SOUP : VEG, SOUP : NON VEG +17 more',
    itemsCount: 220,
    categoriesCount: 20,
    isOpen: false,
    scheduleText: 'Closed for today',
  ),
];

const List<MenuCategory> pizzaDenMenu = [
  MenuCategory(
    name: 'Pizza (Veg)',
    items: [
      MenuItem(
        name: '4 Cheese Pizza',
        description: 'Four cheeses blend on crispy pizza crust.',
        price: 240,
      ),
      MenuItem(
        name: 'Achari Paneer Pizza',
        description: 'Spicy Indian pizza with tangy pickled paneer topping.',
        price: 280,
      ),
      MenuItem(
        name: 'BBQ Paneer Pizza',
        description: 'Paneer and BBQ sauce on a crispy pizza crust.',
        price: 240,
      ),
      MenuItem(
        name: 'Chatpata Paneer Pizza',
        description: 'Spicy paneer toppings on a fusion pizza.',
        price: 250,
      ),
      MenuItem(
        name: 'Corn Pizza',
        description: 'Delicious pizza topped with sweet corn kernels.',
        price: 220,
      ),
      MenuItem(
        name: 'Double Cheese Pizza',
        description: 'Cheesy pizza loaded with two types of cheese.',
        price: 220,
      ),
      MenuItem(
        name: 'IND Tandoori Paneer Pizza',
        description: 'Tandoori-spiced paneer on crispy pizza crust.',
        price: 280,
      ),
      MenuItem(
        name: 'Kadhai Paneer Pizza',
        description: 'Spicy paneer and bell pepper pizza with Indian flavors.',
        price: 290,
      ),
      MenuItem(
        name: 'New York Tomato Basil Pizza',
        description: 'Classic thin-crust pizza with fresh tomato and basil toppings.',
        price: 210,
      ),
      MenuItem(
        name: 'Paneer Makhni Pizza',
        description: 'Indian fusion pizza with paneer in creamy tomato sauce.',
        price: 310,
      ),
      MenuItem(
        name: 'Paneer Peri Peri Pizza',
        description: 'Spicy Indian pizza with paneer and peri peri sauce.',
        price: 280,
      ),
      MenuItem(
        name: 'Veg Crunchy Pizza',
        description: 'Crispy vegetarian pizza with assorted crunchy vegetables.',
        price: 220,
      ),
      MenuItem(
        name: 'Veg Delight Pizza',
        description: 'Vegetarian pizza loaded with colorful veggies and cheese.',
        price: 230,
      ),
      MenuItem(
        name: 'Veg Mexican Pizza',
        description: 'Vegetarian pizza with Mexican flavors on a crispy crust.',
        price: 240,
      ),
      MenuItem(
        name: 'Veggie Supreme Pizza',
        description: 'Delicious vegetarian pizza loaded with assorted fresh vegetables.',
        price: 260,
      ),
    ],
  ),
  MenuCategory(
    name: 'Pizza (Non-Veg)',
    items: [
      MenuItem(
        name: 'Achari Chicken Pizza',
        description: 'Spicy chicken pizza with tangy pickle flavors.',
        price: 340,
      ),
      MenuItem(
        name: 'BBQ Chicken Pizza',
        description: 'Savory pizza with BBQ chicken, cheese, and tangy sauce.',
        price: 340,
      ),
      MenuItem(
        name: 'Chicken Keema Pizza',
        description: 'Spiced chicken mince topping on a crispy pizza base.',
        price: 400,
      ),
      MenuItem(
        name: 'Chicken Lajawaab Pizza',
        description: 'Delicious chicken pizza with a variety of toppings.',
        price: 410,
      ),
      MenuItem(
        name: 'Chicken Lovers Pizza',
        description: 'Delicious pizza with chicken toppings.',
        price: 460,
      ),
      MenuItem(
        name: 'Chicken Makhni Pizza',
        description: 'Butter chicken topping on a crispy pizza crust.',
        price: 360,
      ),
      MenuItem(
        name: 'Chicken Peproni Pizza',
        description: 'Spicy chicken and pepperoni on a cheesy pizza crust.',
        price: 360,
      ),
      MenuItem(
        name: 'Firey Chicken Pizza',
        description: 'Spicy chicken pizza with a kick of heat.',
        price: 290,
      ),
      MenuItem(
        name: 'Indian Tandoori Chicken Pizza',
        description: 'Spicy tandoori chicken on a crispy pizza crust.',
        price: 380,
      ),
      MenuItem(
        name: 'Kadhai Chicken Pizza',
        description: 'Spicy chicken pizza with Indian flavors.',
        price: 340,
      ),
      MenuItem(
        name: 'Peri Peri Chicken Pizza',
        description: 'Spicy chicken pizza with peri peri sauce.',
        price: 350,
      ),
    ],
  ),
  MenuCategory(
    name: 'Stromboli',
    items: [
      MenuItem(
        name: 'Chicken Stromboli',
        description: 'Stuffed baked bread with chicken, cheese, and vegetables.',
        price: 440,
      ),
      MenuItem(
        name: 'Kebab Stromboli',
        description: 'Flavorful kebab filling wrapped in baked stromboli dough.',
        price: 450,
      ),
      MenuItem(
        name: 'Veg Stromboli',
        description: 'Vegetarian Stromboli filled with veggies and cheese.',
        price: 350,
      ),
    ],
  ),
  MenuCategory(
    name: 'Burger',
    items: [
      MenuItem(
        name: 'Chicken Cheese Burger',
        description: 'Succulent chicken patty with melted cheese in a burger bun.',
        price: 230,
      ),
      MenuItem(
        name: 'Chicken Crisper Burger',
        description: 'Crispy chicken patty on a burger bun with toppings.',
        price: 280,
      ),
      MenuItem(
        name: 'Double Chicken Burger',
        description: 'Double the chicken, double the flavor in a burger.',
        price: 260,
      ),
      MenuItem(
        name: 'Mexican Chicken Cheese Burger',
        description: 'Spicy chicken patty with melted cheese in a burger.',
        price: 250,
      ),
      MenuItem(
        name: 'Paneer Cheese Burger',
        description: 'Vegetarian burger with paneer cheese patty and flavorful toppings.',
        price: 220,
      ),
      MenuItem(
        name: 'Veg Burger',
        description: 'Plant-based patty with veggies, served in a bun.',
        price: 200,
      ),
      MenuItem(
        name: 'Veg Mexican Cheese Burger',
        description: 'Vegetarian burger with Mexican flavors and cheese.',
        price: 220,
      ),
    ],
  ),
  MenuCategory(
    name: 'Sandwich (Veg)',
    items: [
      MenuItem(
        name: 'Corn Spinach Open Sandwich',
        description: 'Open-faced sandwich with creamy corn and spinach topping.',
        price: 220,
      ),
      MenuItem(
        name: 'Grilled Veg Sandwich',
        description: 'Delicious grilled vegetable medley on toasted bread.',
        price: 220,
      ),
      MenuItem(
        name: 'Paneer Tikka Sandwich',
        description: 'Grilled paneer with Indian spices in sandwich.',
        price: 230,
      ),
      MenuItem(
        name: 'Potato Masala Sandwich',
        description: 'Spiced potato filling in sandwich.',
        price: 200,
      ),
      MenuItem(
        name: 'Veg Club Sandwich',
        description: 'Layered sandwich with grilled vegetables, cheese, and tangy aioli.',
        price: 250,
      ),
    ],
  ),
  MenuCategory(
    name: 'Sandwich (Non-Veg)',
    items: [
      MenuItem(
        name: 'Chicken Club Sandwich',
        description: 'Classic sandwich with grilled chicken, bacon, lettuce, and tomato.',
        price: 290,
      ),
      MenuItem(
        name: 'Chicken Tikka Sandwich',
        description: 'Grilled chicken in sandwich with Indian spices and chutney.',
        price: 290,
      ),
      MenuItem(
        name: 'Grilled Chicken Sandwich',
        description: 'Juicy grilled chicken on toasted bread with fresh toppings.',
        price: 260,
      ),
    ],
  ),
  MenuCategory(
    name: 'Garlic Breads',
    items: [
      MenuItem(
        name: 'Cheese Garlic Bread Sticks',
        description: 'Garlicky breadsticks with gooey cheese topping.',
        price: 200,
      ),
      MenuItem(
        name: 'Garlic Cheese Mania',
        description: 'Cheesy garlic breadsticks with a garlicky, cheesy dipping sauce.',
        price: 220,
      ),
      MenuItem(
        name: 'Non-Veg Stuff Garlic Bread',
        description: 'Garlicky bread loaded with flavorful non-veg toppings.',
        price: 280,
      ),
      MenuItem(
        name: 'Veg Stuff Garlic Bread',
        description: 'Garlic bread stuffed with flavorful vegetarian ingredients.',
        price: 240,
      ),
    ],
  ),
  MenuCategory(
    name: 'Soup',
    items: [
      MenuItem(
        name: 'Chicken Choice of Cream Soup',
        description: 'Creamy chicken soup with choice of toppings and seasonings.',
        price: 180,
      ),
      MenuItem(
        name: 'Chicken Choice of Minestrone Soup',
        description: 'Satisfying chicken with hearty minestrone soup.',
        price: 180,
      ),
      MenuItem(
        name: 'Non-Veg Hot & Sour Soup',
        description: 'Spicy soup with meat, vegetables, and tangy flavors.',
        price: 190,
      ),
      MenuItem(
        name: 'Non-Veg Lemon Coriander Soup',
        description: 'Savory lemony soup with chicken and fresh coriander.',
        price: 190,
      ),
      MenuItem(
        name: 'Non-Veg Lung Fung Soup',
        description: 'Savory soup with chicken, mushrooms, and vegetables.',
        price: 190,
      ),
      MenuItem(
        name: 'Non-Veg Manchow Soup',
        description: 'Spicy Chinese soup with mixed meat and vegetables.',
        price: 190,
      ),
      MenuItem(
        name: 'Veg Choice of Cream Soup',
        description: 'Creamy vegetable soup with a luxurious texture.',
        price: 140,
      ),
      MenuItem(
        name: 'Veg Choice of Minestrone Soup',
        description: 'Hearty vegetable soup with beans, pasta, and herbs.',
        price: 140,
      ),
      MenuItem(
        name: 'Veg Hot & Sour Soup',
        description: 'Spicy vegetarian soup with tangy flavors.',
        price: 170,
      ),
      MenuItem(
        name: 'Veg Lemon Coriander Soup',
        description: 'Refreshing veg soup with zesty lemon and fresh coriander.',
        price: 170,
      ),
      MenuItem(
        name: 'Veg Lung Fung Soup',
        description: 'Vegetarian soup with assorted mushrooms and crispy noodles.',
        price: 170,
      ),
      MenuItem(
        name: 'Veg Manchow Soup',
        description: 'Spicy vegetable soup with crispy noodles.',
        price: 170,
      ),
    ],
  ),
  MenuCategory(
    name: 'Continental Salad',
    items: [
      MenuItem(
        name: 'Caesar Salad Chicken',
        description: 'Classic Caesar salad with grilled chicken.',
        price: 260,
      ),
      MenuItem(
        name: 'Caesar Salad Veg.',
        description:
            'Classic Caesar salad with crisp lettuce, croutons, and vegetarian dressing.',
        price: 210,
      ),
      MenuItem(
        name: 'Chicken Hawalian Salad',
        description: 'Refreshing salad with grilled chicken, pineapple, and coconut.',
        price: 240,
      ),
      MenuItem(
        name: 'Chicken Tikka Salad',
        description: 'Grilled chicken on mixed greens with Indian spices.',
        price: 270,
      ),
      MenuItem(
        name: 'Greek Salad',
        description: 'Fresh mix of tomatoes, cucumbers, olives, feta cheese.',
        price: 230,
      ),
      MenuItem(
        name: 'Non-Veg Russian Salad',
        description: 'Creamy salad with chicken, ham, and vegetables.',
        price: 250,
      ),
      MenuItem(
        name: 'Paneer Tikka Salad',
        description: 'Grilled paneer with fresh vegetables and Indian spices.',
        price: 280,
      ),
      MenuItem(
        name: 'Veg Russian Salad',
        description: 'Creamy vegetable salad with a hint of tanginess.',
        price: 230,
      ),
    ],
  ),
  MenuCategory(
    name: 'Continental Starter (Veg)',
    items: [
      MenuItem(
        name: 'Cheese Ball',
        description: 'Creamy cheese mixture rolled in crunchy nuts and herbs.',
        price: 280,
      ),
      MenuItem(
        name: 'Cheese French Fries',
        description: 'Crispy fries topped with gooey melted cheese.',
        price: 220,
      ),
      MenuItem(
        name: 'Corn Cheese Ball',
        description: 'Crispy corn and cheese bites, vegetarian-friendly.',
        price: 250,
      ),
      MenuItem(
        name: 'Crispy Fried Onion Rings',
        description: 'Crispy onion rings with a golden fried coating.',
        price: 230,
      ),
      MenuItem(
        name: 'French Fries',
        description: 'Crispy fried potato strips, perfect for snacking or sides.',
        price: 160,
      ),
      MenuItem(
        name: 'Herbs Dusted Cottage Cheese Finger',
        description: 'Crispy herb-coated cottage cheese strips, vegetarian-friendly.',
        price: 250,
      ),
      MenuItem(
        name: 'Nachos',
        description: 'Cheesy tortilla chips with toppings like salsa and guacamole.',
        price: 260,
      ),
      MenuItem(
        name: 'Peri Peri French Fries',
        description: 'Spicy fries with Peri Peri seasoning.',
        price: 190,
      ),
      MenuItem(
        name: 'Stuffed Fried Mushroom',
        description: 'Crispy mushroom filled with savory stuffing.',
        price: 280,
      ),
      MenuItem(
        name: 'Veg Cheese Chupa Rustam',
        description: 'Cheese-stuffed vegetarian appetizer with spicy sauce.',
        price: 350,
      ),
    ],
  ),
  MenuCategory(
    name: 'Continental Starter (Non-Veg)',
    items: [
      MenuItem(
        name: 'Buffalo Wings',
        description: 'Spicy fried chicken wings with tangy buffalo sauce.',
        price: 300,
      ),
      MenuItem(
        name: 'Chicken Nugget',
        description: 'Crispy breaded chicken pieces, perfect for dipping sauces.',
        price: 300,
      ),
      MenuItem(
        name: 'Chicken Popcorn',
        description: 'Crispy bite-sized chicken pieces, perfect for snacking.',
        price: 350,
      ),
      MenuItem(
        name: 'Crispy Fried Prawn',
        description: 'Crispy fried prawns with a golden, crunchy exterior.',
        price: 390,
      ),
      MenuItem(
        name: 'Crumb Fried Chicken',
        description: 'Crispy fried chicken with a flavorful crumb coating.',
        price: 310,
      ),
      MenuItem(
        name: 'Crumb Fried Fish',
        description: 'Crispy fish coated in seasoned breadcrumbs, fried to perfection.',
        price: 310,
      ),
      MenuItem(
        name: 'Fish & Chips',
        description: 'Crispy fried fish with chunky fries.',
        price: 300,
      ),
      MenuItem(
        name: 'Fish Finger',
        description: 'Crispy breaded fish strips, perfect for dipping sauces.',
        price: 300,
      ),
      MenuItem(
        name: 'Mexican Chicken Wings',
        description: 'Spicy chicken wings with Mexican flavors and seasonings.',
        price: 330,
      ),
      MenuItem(
        name: 'Peri Peri Wings',
        description: 'Spicy grilled chicken wings with Peri Peri sauce.',
        price: 300,
      ),
      MenuItem(
        name: 'Super Fried Chicken',
        description: 'Crispy fried chicken with a secret blend of spices.',
        price: 420,
      ),
    ],
  ),
  MenuCategory(
    name: 'Continental Main Course (Veg)',
    items: [
      MenuItem(
        name: 'Cottage Cheese Steak With Cheesy Mushroom Sauce',
        description: 'Savory cottage cheese steak with cheesy mushroom sauce.',
        price: 390,
      ),
      MenuItem(
        name: 'Roasted Veg. Ficaci With Almond Rice',
        description: 'Roasted vegetables with almond rice, vegetarian and flavorful.',
        price: 300,
      ),
      MenuItem(
        name: 'Veg Au-Gratin',
        description: 'Cheesy vegetable bake topped with breadcrumbs.',
        price: 290,
      ),
      MenuItem(
        name: 'Veg Stroganoff',
        description: 'Creamy mushroom and vegetable pasta dish.',
        price: 270,
      ),
    ],
  ),
  MenuCategory(
    name: 'Continental Main Course (Non-Veg)',
    items: [
      MenuItem(
        name: 'Chicken Steak With Mash Potato And Sauteed Veggie',
        description: 'Tender chicken steak with creamy mash and fresh sautéed veggies.',
        price: 390,
      ),
      MenuItem(
        name: 'Chicken Stroganoff',
        description: 'Creamy chicken and mushroom in a savory sauce.',
        price: 360,
      ),
      MenuItem(
        name: 'Grilled Chicken Breast',
        description: 'Juicy grilled chicken breast with savory seasonings.',
        price: 340,
      ),
      MenuItem(
        name: 'Grilled Fish With Lemon Butter Sauce',
        description: 'Flaky fish with tangy lemon butter sauce.',
        price: 370,
      ),
      MenuItem(
        name: 'Grilled Prawn',
        description: 'Juicy prawns, grilled to perfection.',
        price: 420,
      ),
      MenuItem(
        name: 'Peri Peri Chicken With Herbs Rice',
        description: 'Spicy grilled chicken with flavorful herb-infused rice.',
        price: 320,
      ),
    ],
  ),
  MenuCategory(
    name: 'Sizzler',
    items: [
      MenuItem(
        name: 'Chicken BarBeque Sizzler',
        description: 'Sizzling chicken with tangy barbecue sauce and grilled vegetables.',
        price: 410,
      ),
      MenuItem(
        name: 'Chicken Sizzler',
        description: 'Sizzling chicken with veggies on a hot plate.',
        price: 410,
      ),
      MenuItem(
        name: 'Cottage Cheese Sizzler',
        description: 'Grilled cottage cheese with sizzling vegetables and savory sauce.',
        price: 390,
      ),
      MenuItem(
        name: 'Fish Sizzler',
        description: 'Sizzling fish with vegetables on a hot plate.',
        price: 400,
      ),
      MenuItem(
        name: 'Mexican Chicken Sizzler',
        description: 'Sizzling Mexican chicken with peppers, onions, and spices.',
        price: 430,
      ),
      MenuItem(
        name: 'Mushroom Sizzler',
        description: 'Sizzling mushrooms with vegetables on a hot plate.',
        price: 390,
      ),
      MenuItem(
        name: 'Prawn Sizzler',
        description: 'Sizzling prawns with vegetables on a hot plate.',
        price: 450,
      ),
      MenuItem(
        name: 'Veg Sizzler With Pineapple',
        description: 'Vegetarian sizzler with grilled pineapple for a sweet twist.',
        price: 330,
      ),
    ],
  ),
  MenuCategory(
    name: 'Pasta',
    items: [
      MenuItem(
        name: 'Chicken Pasta Bolognese',
        description: 'Savory chicken and pasta in rich Bolognese sauce.',
        price: 290,
      ),
      MenuItem(
        name: 'Non-Veg Cheese Grilled Pasta',
        description: 'Cheesy grilled pasta with non-veg ingredients.',
        price: 290,
      ),
      MenuItem(
        name: 'Non-Veg Creamy Pasta',
        description: 'Creamy pasta with non-veg ingredients like chicken or bacon.',
        price: 260,
      ),
      MenuItem(
        name: 'Non-Veg Lasagne Pasta',
        description: 'Rich, layered pasta with meat sauce and cheese.',
        price: 330,
      ),
      MenuItem(
        name: 'Non-Veg Pasta Ali-Olio',
        description: 'Spicy pasta with meat, garlic, and olive oil.',
        price: 270,
      ),
      MenuItem(
        name: 'Non-Veg Pasta Carbonara',
        description: 'Creamy pasta with bacon and eggs.',
        price: 290,
      ),
      MenuItem(
        name: 'Non-Veg Pasta in Al-Arabiatta Sauce',
        description: 'Spicy pasta with meat in Arabiatta sauce.',
        price: 260,
      ),
      MenuItem(
        name: 'Non-Veg Pasta in Alfredo Sauce',
        description: 'Creamy Alfredo pasta with non-veg protein.',
        price: 270,
      ),
      MenuItem(
        name: 'Non-Veg Pasta in Pesto Sauce',
        description: 'Creamy pesto pasta with non-veg protein.',
        price: 270,
      ),
      MenuItem(
        name: 'Non-Veg Pasta in Pink Sauce',
        description: 'Creamy pasta with chicken in tomato cream sauce.',
        price: 270,
      ),
      MenuItem(
        name: 'Non-Veg Pasta Napolita',
        description: 'Spicy tomato-based pasta with meat.',
        price: 290,
      ),
      MenuItem(
        name: 'Non-Veg Spicy Garlic Pasta',
        description: 'Spicy pasta with garlic, chicken, or prawns.',
        price: 260,
      ),
      MenuItem(
        name: 'Veg Cheese Grilled Pasta',
        description: 'Cheesy grilled pasta loaded with colorful veggies.',
        price: 250,
      ),
      MenuItem(
        name: 'Veg Creamy Pasta',
        description: 'Creamy pasta with mixed vegetables in a rich sauce.',
        price: 220,
      ),
      MenuItem(
        name: 'Veg Lasagne Pasta',
        description: 'Layered pasta with vegetables and creamy sauce.',
        price: 290,
      ),
      MenuItem(
        name: 'Veg Pasta Ali-olio',
        description: 'Vegetarian pasta with garlic-infused olive oil sauce.',
        price: 230,
      ),
      MenuItem(
        name: 'Veg Pasta in Al-Arabiatta Sauce',
        description: 'Spicy tomato pasta with assorted vegetables.',
        price: 240,
      ),
      MenuItem(
        name: 'Veg Pasta in Alfredo Sauce',
        description: 'Creamy pasta with mixed vegetables in rich Alfredo sauce.',
        price: 230,
      ),
      MenuItem(
        name: 'Veg Pasta in Pesto Sauce',
        description: 'Delicious vegetarian pasta with flavorful pesto sauce.',
        price: 230,
      ),
      MenuItem(
        name: 'Veg Pasta in Pink Sauce',
        description: 'Creamy tomato sauce with mixed vegetables over pasta.',
        price: 230,
      ),
      MenuItem(
        name: 'Veg Pasta Napolita',
        description: 'Vegetarian pasta with tomato sauce, olives, and capers.',
        price: 250,
      ),
      MenuItem(
        name: 'Veg Spicy Garlic Pasta',
        description: 'Spicy garlic pasta with vegetables, no meat.',
        price: 220,
      ),
    ],
  ),
  MenuCategory(
    name: 'Chinese Starter (Veg)',
    items: [
      MenuItem(
        name: 'Babycorn Salt & Pepper',
        description: 'Crispy babycorn tossed in salt & pepper seasoning.',
        price: 250,
      ),
      MenuItem(
        name: 'Chilly Paneer',
        description: 'Spicy Indian cottage cheese stir-fry with vegetables.',
        price: 280,
      ),
      MenuItem(
        name: 'Crispy Chilly Baby Corn',
        description: 'Spicy baby corn with crispy coating.',
        price: 250,
      ),
      MenuItem(
        name: 'Golden Fried Baby Corn',
        description: 'Crispy baby corn with golden fried coating.',
        price: 220,
      ),
      MenuItem(
        name: 'Honey Chilli Potato',
        description: 'Crispy potatoes tossed in sweet and spicy honey chili sauce.',
        price: 220,
      ),
      MenuItem(
        name: 'Mushroom Chilly',
        description: 'Spicy stir-fried mushrooms with a kick of heat.',
        price: 270,
      ),
      MenuItem(
        name: 'Mushroom Salt & Pepper',
        description: 'Crispy mushrooms seasoned with salt and pepper.',
        price: 250,
      ),
      MenuItem(
        name: 'Paneer 65',
        description: 'Spicy and crispy Indian paneer appetizer.',
        price: 280,
      ),
      MenuItem(
        name: 'Sweetcorn Salt & Pepper',
        description: 'Crispy sweetcorn tossed in seasoned salt and pepper.',
        price: 250,
      ),
      MenuItem(
        name: 'Vegetable Manchurian',
        description: 'Crispy veggie balls in tangy sauce.',
        price: 220,
      ),
    ],
  ),
  MenuCategory(
    name: 'Chinese Starter (Non-Veg)',
    items: [
      MenuItem(
        name: 'Chicken Lollypop',
        description: 'Fried chicken drumettes with savory seasoning.',
        price: 350,
      ),
      MenuItem(
        name: 'Chicken Majestic',
        description: 'Spicy and flavorful marinated fried chicken dish.',
        price: 340,
      ),
      MenuItem(
        name: 'Chicken Manchurian',
        description: 'Crispy fried chicken in tangy Manchurian sauce.',
        price: 340,
      ),
      MenuItem(
        name: 'Chilly Chicken',
        description: 'Spicy fried chicken with peppers and onions.',
        price: 340,
      ),
      MenuItem(
        name: 'Chilly Fish',
        description: 'Spicy fried fish with chili peppers.',
        price: 290,
      ),
      MenuItem(
        name: 'Dragon Chicken',
        description: 'Spicy stir-fried chicken with Asian flavors.',
        price: 340,
      ),
      MenuItem(
        name: 'Drums Of Heaven',
        description: 'Crispy chicken wings in spicy sauce.',
        price: 350,
      ),
      MenuItem(
        name: 'Fish Salt & Pepper',
        description: 'Crispy fish seasoned with salt and pepper.',
        price: 290,
      ),
      MenuItem(
        name: 'Golden Fried Prawn',
        description: 'Crispy prawns lightly fried to golden perfection.',
        price: 470,
      ),
      MenuItem(
        name: 'Prawn Chilly',
        description: 'Spicy prawns stir-fried with chili peppers.',
        price: 470,
      ),
    ],
  ),
  MenuCategory(
    name: 'Noodles',
    items: [
      MenuItem(
        name: 'American Chop Suey Chicken',
        description: 'Savory chicken and pasta in flavorful American Chop Suey.',
        price: 320,
      ),
      MenuItem(
        name: 'Chicken Chilly Garlic Noodles',
        description: 'Spicy stir-fried noodles with chicken, garlic, and chili.',
        price: 290,
      ),
      MenuItem(
        name: 'Chicken Hakka Noodles',
        description: 'Stir-fried noodles with chicken, vegetables, and savory sauce.',
        price: 280,
      ),
      MenuItem(
        name: 'Egg Hakka Noodles',
        description: 'Stir-fried noodles with scrambled eggs and vegetables.',
        price: 240,
      ),
      MenuItem(
        name: 'Mix Hakka Noodles',
        description: 'Stir-fried noodles with veggies and protein.',
        price: 310,
      ),
      MenuItem(
        name: 'Veg Chilly Garlic Noodles',
        description: 'Spicy vegetable noodles with garlic flavor.',
        price: 230,
      ),
      MenuItem(
        name: 'Veg Chop Suey',
        description: 'Stir-fried mixed vegetables with crispy noodles.',
        price: 240,
      ),
      MenuItem(
        name: 'Veg Hakka Noodles',
        description: 'Stir-fried vegetarian noodles with crunchy veggies.',
        price: 220,
      ),
    ],
  ),
  MenuCategory(
    name: 'Momos',
    items: [
      MenuItem(
        name: 'Fried Chicken Momos',
        description: 'Crispy fried dumplings filled with flavorful chicken.',
        price: 250,
      ),
      MenuItem(
        name: 'Fried Paneer Momos',
        description: 'Crispy fried dumplings filled with paneer.',
        price: 220,
      ),
      MenuItem(
        name: 'Fried Veg Momos',
        description: 'Crispy fried vegetable dumplings.',
        price: 200,
      ),
      MenuItem(
        name: 'Pan Fried Chicken Momos',
        description: 'Crispy dumplings filled with seasoned chicken.',
        price: 250,
      ),
      MenuItem(
        name: 'Pan Fried Paneer Momos',
        description: 'Crispy paneer-filled dumplings, pan-fried to perfection.',
        price: 220,
      ),
      MenuItem(
        name: 'Pan Fried Veg Momos',
        description: 'Crispy vegetable dumplings with a savory filling.',
        price: 200,
      ),
      MenuItem(
        name: 'Steam Chicken Momos',
        description: 'Steamed chicken dumplings with flavorful filling.',
        price: 250,
      ),
      MenuItem(
        name: 'Steam Paneer Momos',
        description: 'Steamed dumplings with paneer filling, vegetarian.',
        price: 220,
      ),
      MenuItem(
        name: 'Steam Veg Momos',
        description: 'Steamed vegetable dumplings.',
        price: 200,
      ),
    ],
  ),
  MenuCategory(
    name: 'Fried Rice',
    items: [
      MenuItem(
        name: 'Chicken Chily Garlic Fried Rice',
        description: 'Spicy chicken and garlic fried rice with a kick.',
        price: 290,
      ),
      MenuItem(
        name: 'Chicken Fried Rice',
        description: 'Savory fried rice with tender chicken pieces.',
        price: 280,
      ),
      MenuItem(
        name: 'Chicken Szechuan Fried Rice',
        description: 'Spicy fried rice with chicken and Szechuan flavors.',
        price: 290,
      ),
      MenuItem(
        name: 'Chicken Triple Szechuan Fried Rice',
        description: 'Spicy chicken stir-fried with Szechuan sauce and fried rice.',
        price: 300,
      ),
      MenuItem(
        name: 'Egg Fried Rice',
        description: 'Savory fried rice with scrambled eggs.',
        price: 240,
      ),
      MenuItem(
        name: 'Mix Fried Rice',
        description: 'Flavorful stir-fried rice with egg and chicken.',
        price: 310,
      ),
      MenuItem(
        name: 'Mushroom Fried Rice',
        description: 'Savory fried rice with flavorful mushrooms and vegetables.',
        price: 240,
      ),
      MenuItem(
        name: 'Veg Chilly Garlic Fried Rice',
        description: 'Spicy vegetarian fried rice with garlic and chili flavors.',
        price: 230,
      ),
      MenuItem(
        name: 'Veg Fried Rice',
        description: 'Vegetable-packed rice stir-fried to perfection.',
        price: 220,
      ),
      MenuItem(
        name: 'Veg Szechuan Fried Rice',
        description: 'Spicy stir-fried rice with vegetables and Szechuan sauce.',
        price: 230,
      ),
      MenuItem(
        name: 'Veg Triple Szechuan Fried Rice',
        description: 'Spicy vegetarian fried rice with triple Szechuan flavors.',
        price: 250,
      ),
    ],
  ),
  MenuCategory(
    name: 'Starter (Veg)',
    items: [
      MenuItem(
        name: 'Cheesy Mushroom',
        description: 'Creamy mushrooms with gooey melted cheese.',
        price: 320,
      ),
      MenuItem(
        name: 'Malai Soya Chap',
        description: 'Creamy vegan soy chunks in a rich, spiced gravy.',
        price: 290,
      ),
      MenuItem(
        name: 'Paneer Chatpata',
        description: 'Spicy Indian dish with paneer cheese and tangy flavors.',
        price: 280,
      ),
      MenuItem(
        name: 'Paneer Lahori Tikka',
        description: 'Grilled paneer marinated in Lahori spices.',
        price: 280,
      ),
      MenuItem(
        name: 'Paneer Lahsuni Tikka',
        description: 'Grilled paneer cubes marinated in garlic and spices.',
        price: 320,
      ),
      MenuItem(
        name: 'Paneer Malai Tikka',
        description: 'Grilled cottage cheese with creamy marinade.',
        price: 290,
      ),
      MenuItem(
        name: 'Paneer Sizzling Tikka',
        description: 'Paneer cooked with aromatic spices on a sizzling platter.',
        price: 330,
      ),
      MenuItem(
        name: 'Tandoori Mushroom',
        description: 'Grilled spiced mushrooms with Indian flavors.',
        price: 290,
      ),
      MenuItem(
        name: 'Tandoori Soya Chap',
        description: 'Tandoori grilled soy protein with Indian spices.',
        price: 260,
      ),
      MenuItem(
        name: 'Tandoori Veg Platter',
        description: 'Assorted veggies marinated in tandoori spices, grilled to perfection.',
        price: 370,
      ),
      MenuItem(
        name: 'Veg Seekh Kebab',
        description: 'Vegetarian skewers with minced veggies and spices.',
        price: 280,
      ),
    ],
  ),
  MenuCategory(
    name: 'Starter (Non-Veg)',
    items: [
      MenuItem(
        name: 'Chicken Sizzling Tikka',
        description: 'Spicy grilled chicken served sizzling hot.',
        price: 440,
      ),
      MenuItem(
        name: 'Fish Tikka',
        description: 'Spicy grilled fish marinated in Indian spices.',
        price: 420,
      ),
      MenuItem(
        name: 'Murgh Achari Tikka',
        description: 'Spicy marinated chicken cooked in achari flavors.',
        price: 380,
      ),
      MenuItem(
        name: 'Murgh Afghani Kebab',
        description: 'Tender Afghan-style grilled chicken kebabs with aromatic spices.',
        price: 400,
      ),
      MenuItem(
        name: 'Murgh Kalmi Kebab',
        description: 'Tender chicken marinated with aromatic spices, grilled to perfection.',
        price: 460,
      ),
      MenuItem(
        name: 'Murgh Malai Tikka',
        description: 'Tender chicken marinated in creamy yogurt and spices.',
        price: 400,
      ),
      MenuItem(
        name: 'Murgh Peshawari Kebab',
        description: 'Tender chicken kebabs with aromatic spices.',
        price: 400,
      ),
      MenuItem(
        name: 'Murgh Seekh Kebab',
        description: 'Spiced minced chicken skewers cooked in a tandoor.',
        price: 380,
      ),
      MenuItem(
        name: 'Murgh Tikka',
        description: 'Grilled marinated chicken pieces with Indian spices.',
        price: 380,
      ),
      MenuItem(
        name: 'Non-Veg Kebab Plater',
        description: 'Assorted grilled meats and veggies with flavorful spices.',
        price: 530,
      ),
      MenuItem(
        name: 'Sunheri Jhinga',
        description: 'Golden fried shrimp marinated in rich Indian spices.',
        price: 480,
      ),
      MenuItem(
        name: 'Tandoori Chicken',
        description: 'Spiced grilled chicken with yogurt marinade.',
        price: 290,
      ),
    ],
  ),
  MenuCategory(
    name: 'Main Course (Veg)',
    items: [
      MenuItem(
        name: 'Aloo Jeera',
        description: 'Potatoes cooked with cumin seeds, aromatic Indian side dish.',
        price: 240,
      ),
      MenuItem(
        name: 'Cheesy Angoori',
        description: 'Creamy cheese balls in rich tomato gravy.',
        price: 330,
      ),
      MenuItem(
        name: 'Gobi Adraki',
        description: 'Spicy cauliflower stir-fry with ginger.',
        price: 260,
      ),
      MenuItem(
        name: 'Kadhai Paneer',
        description: 'Spiced cottage cheese cooked in tomato-based gravy with bell peppers.',
        price: 300,
      ),
      MenuItem(
        name: 'Malai Kofta',
        description: 'Creamy vegetarian dumplings in rich tomato-based sauce.',
        price: 330,
      ),
      MenuItem(
        name: 'Mixed Veg',
        description: 'Assorted vegetables sautéed with aromatic spices.',
        price: 290,
      ),
      MenuItem(
        name: 'Mushroom Capsicum Masala',
        description: 'Sautéed mushrooms and bell peppers in flavorful masala sauce.',
        price: 290,
      ),
      MenuItem(
        name: 'Paneer Butter Masala',
        description: 'Creamy tomato gravy with Indian cottage cheese cubes.',
        price: 320,
      ),
      MenuItem(
        name: 'Paneer Finger Masala',
        description: 'Crispy paneer fingers in a flavorful masala sauce.',
        price: 300,
      ),
      MenuItem(
        name: 'Paneer Hyderabadi',
        description: 'Creamy paneer in aromatic Hyderabadi spices.',
        price: 300,
      ),
      MenuItem(
        name: 'Paneer Lababdar',
        description: 'Creamy Indian cottage cheese in tomato-based gravy.',
        price: 320,
      ),
      MenuItem(
        name: 'Paneer Mini Ball Masala',
        description: 'Paneer balls in spicy masala sauce.',
        price: 330,
      ),
      MenuItem(
        name: 'Paneer Tikka Masala',
        description: 'Grilled paneer in creamy tomato masala sauce.',
        price: 330,
      ),
      MenuItem(
        name: 'Punjabi Chole Masala',
        description: 'Spiced chickpeas in tangy tomato gravy, Punjabi style.',
        price: 260,
      ),
      MenuItem(
        name: 'Punjabi Kofta Curry',
        description: 'Spiced meatballs in rich tomato-based curry sauce.',
        price: 300,
      ),
      MenuItem(
        name: 'Shahi Paneer',
        description: 'Creamy Indian cottage cheese in rich, aromatic tomato-based gravy.',
        price: 330,
      ),
      MenuItem(
        name: 'Shahi Soya Chap',
        description: 'Rich and creamy vegetarian dish with soya chunks.',
        price: 330,
      ),
      MenuItem(
        name: 'Soya Chap Masala',
        description: 'Savory soya chunks in spicy Indian masala gravy.',
        price: 320,
      ),
      MenuItem(
        name: 'Veg Babri',
        description: 'Vegetarian biryani with mixed vegetables and aromatic spices.',
        price: 290,
      ),
      MenuItem(
        name: 'Veg Patiala',
        description: 'Vegetarian curry with mixed vegetables in aromatic spices.',
        price: 290,
      ),
    ],
  ),
  MenuCategory(
    name: 'Main Course (Non-Veg)',
    items: [
      MenuItem(
        name: 'Butter Chicken',
        description: 'Creamy tomato-based chicken curry with rich buttery flavor.',
        price: 340,
      ),
      MenuItem(
        name: 'Chicken Hyderabadi',
        description: 'Spicy Hyderabadi chicken curry with aromatic flavors.',
        price: 390,
      ),
      MenuItem(
        name: 'Chicken Kassa',
        description: 'Spicy Indian chicken curry with aromatic spices.',
        price: 390,
      ),
      MenuItem(
        name: 'Chicken Latpat',
        description: 'Spicy chicken stir-fry with aromatic Indian spices.',
        price: 390,
      ),
      MenuItem(
        name: 'Chicken Sultana',
        description: 'Tender chicken with sweet and savory sultanas.',
        price: 400,
      ),
      MenuItem(
        name: 'Chicken Tikka Masala',
        description: 'Spiced chicken in creamy tomato sauce; Indian classic.',
        price: 400,
      ),
      MenuItem(
        name: 'Fish Butter Masala',
        description: 'Creamy fish curry with buttery tomato sauce.',
        price: 320,
      ),
      MenuItem(
        name: 'Fish Curry',
        description: 'Spicy curry with tender fish chunks in flavorful sauce.',
        price: 320,
      ),
      MenuItem(
        name: 'Gosht Roghan Josh',
        description: 'Spicy Kashmiri lamb curry with aromatic spices.',
        price: 470,
      ),
      MenuItem(
        name: 'Kadai Murgh',
        description: 'Spicy Indian chicken curry cooked with bell peppers and onions.',
        price: 350,
      ),
      MenuItem(
        name: 'Kadai Mutton',
        description: 'Spicy Indian mutton curry with bell peppers and spices.',
        price: 500,
      ),
      MenuItem(
        name: 'Khashi Mansa Jhola',
        description: 'Nepalese goat stew with bone marrow.',
        price: 470,
      ),
      MenuItem(
        name: 'Kukuda Mansa Jhola',
        description: 'Spicy Nepalese chicken curry with potatoes and bamboo shoots.',
        price: 370,
      ),
      MenuItem(
        name: 'Murgh Rara Masala',
        description: 'Spicy chicken curry with minced meat, aromatic spices.',
        price: 400,
      ),
      MenuItem(
        name: 'Mutton Kassa',
        description: 'Spicy mutton curry with aromatic Indian spices.',
        price: 500,
      ),
      MenuItem(
        name: 'Prawn Malai Curry',
        description: 'Creamy coconut prawn curry with subtle spices.',
        price: 490,
      ),
      MenuItem(
        name: 'Prawn Masala',
        description: 'Spicy prawns cooked in aromatic Indian masala.',
        price: 480,
      ),
      MenuItem(
        name: 'Tawa Chicken Seekh Masala',
        description: 'Spicy grilled chicken skewers with Indian spices.',
        price: 400,
      ),
    ],
  ),
  MenuCategory(
    name: 'Salad & Raita',
    items: [
      MenuItem(
        name: 'Boondi Raita',
        description: 'Yogurt with fried chickpea flour balls.',
        price: 150,
      ),
      MenuItem(
        name: 'Curd',
        description: 'Creamy dairy product, tangy and versatile.',
        price: 100,
      ),
      MenuItem(
        name: 'Fruit Raita',
        description: 'Creamy yogurt with fresh fruits and spices.',
        price: 160,
      ),
      MenuItem(
        name: 'Green Salad',
        description: 'Fresh mix of greens, veggies, and dressing.',
        price: 150,
      ),
      MenuItem(
        name: 'Masala Papad',
        description: 'Crispy papad topped with spicy masala mix.',
        price: 100,
      ),
      MenuItem(
        name: 'Mixed Raita',
        description: 'Creamy yogurt with assorted fruits, nuts, and spices.',
        price: 130,
      ),
      MenuItem(
        name: 'Onion Salad',
        description: 'Crunchy mix of sliced onions with tangy dressing.',
        price: 100,
      ),
      MenuItem(
        name: 'Pineapple Raita',
        description: 'Creamy yogurt with pineapple chunks and aromatic spices.',
        price: 150,
      ),
    ],
  ),
  MenuCategory(
    name: 'Dal',
    items: [
      MenuItem(
        name: 'Black Dal Makhni',
        description: 'Creamy, rich black lentils cooked with butter and spices.',
        price: 250,
      ),
      MenuItem(
        name: 'Dhaba Dal',
        description: 'Spiced lentils with tomatoes and warming Indian spices.',
        price: 230,
      ),
      MenuItem(
        name: 'Yellow Dal Fry',
        description: 'Lentils cooked in aromatic spices; vegetarian comfort food.',
        price: 230,
      ),
      MenuItem(
        name: 'Yellow Dal Tadka',
        description: 'Spiced lentils with tempered mustard seeds and cumin.',
        price: 230,
      ),
    ],
  ),
  MenuCategory(
    name: 'Bread',
    items: [
      MenuItem(
        name: 'Butter Naan',
        description: 'Soft, fluffy Indian bread brushed with butter.',
        price: 55,
      ),
      MenuItem(
        name: 'Butter Roti',
        description: 'Soft, flaky Indian flatbread brushed with butter.',
        price: 45,
      ),
      MenuItem(
        name: 'Cheese Naan',
        description: 'Cheese-filled flatbread with melted gooey goodness.',
        price: 90,
      ),
      MenuItem(
        name: 'Chicken Keema Paratha',
        description: 'Savory stuffed flatbread with spiced minced chicken filling.',
        price: 160,
      ),
      MenuItem(
        name: 'Garlic Naan',
        description: 'Soft, fluffy Indian bread with aromatic garlic flavor.',
        price: 90,
      ),
      MenuItem(
        name: 'Lachha Paratha',
        description: 'Layered Indian flatbread.',
        price: 70,
      ),
      MenuItem(
        name: 'Masala Kulcha',
        description: 'Stuffed Indian bread with spicy masala filling.',
        price: 80,
      ),
      MenuItem(
        name: 'Missi Roti',
        description: 'Spiced Indian flatbread with gram flour.',
        price: 50,
      ),
      MenuItem(
        name: 'Plain Naan',
        description: 'Soft, fluffy Indian bread.',
        price: 50,
      ),
      MenuItem(
        name: 'Pudina Paratha',
        description: 'Mint-flavored Indian flatbread.',
        price: 70,
      ),
      MenuItem(
        name: 'Tandoori Roti',
        description: 'Traditional Indian unleavened bread cooked in a tandoor oven.',
        price: 40,
      ),
    ],
  ),
  MenuCategory(
    name: 'Rice & Biryani',
    items: [
      MenuItem(
        name: 'Chicken Hyderabadi Biryani',
        description: 'Spiced chicken and rice dish with aromatic flavors.',
        price: 320,
      ),
      MenuItem(
        name: 'Egg Biryani',
        description: 'Fragrant rice dish with seasoned hard-boiled eggs.',
        price: 270,
      ),
      MenuItem(
        name: 'Jeera Pulao',
        description: 'Fragrant cumin rice dish with Indian spices.',
        price: 190,
      ),
      MenuItem(
        name: 'Matar Pulao',
        description: 'Rice pilaf with peas, aromatic spices.',
        price: 190,
      ),
      MenuItem(
        name: 'Mutton Biryani',
        description: 'Spiced rice with tender mutton pieces.',
        price: 420,
      ),
      MenuItem(
        name: 'Steamed Rice',
        description: 'Basic side dish of fluffy rice grains.',
        price: 150,
      ),
      MenuItem(
        name: 'Veg Pulao',
        description: 'Flavorful rice dish with mixed vegetables and aromatic spices.',
        price: 190,
      ),
      MenuItem(
        name: 'Vegetable Biryani',
        description: 'Spiced rice with mixed vegetables and aromatic herbs.',
        price: 260,
      ),
    ],
  ),
  MenuCategory(
    name: 'Dessert',
    items: [
      MenuItem(
        name: 'Butter Scotch Pastry',
        description: 'Flaky pastry filled with rich butterscotch cream.',
        price: 100,
      ),
      MenuItem(
        name: 'Caramel Custard',
        description: 'Creamy baked dessert with caramel sauce.',
        price: 160,
      ),
      MenuItem(
        name: 'Chocolate Pastry',
        description: 'Decadent chocolate-filled pastry with flaky crust.',
        price: 100,
      ),
      MenuItem(
        name: 'Gulab Jamun',
        description: 'Sweet fried dough balls in sugar syrup.',
        price: 100,
      ),
      MenuItem(
        name: 'Pineapple Pastry',
        description: 'Flaky pastry filled with sweet pineapple filling.',
        price: 100,
      ),
      MenuItem(
        name: 'Rasmalai Pastry',
        description: 'Creamy milk-based dessert with soft cheese dumplings.',
        price: 140,
      ),
      MenuItem(
        name: 'Tutti Frutty',
        description: 'A colorful fruit salad with a variety of fruits.',
        price: 170,
      ),
    ],
  ),
];

