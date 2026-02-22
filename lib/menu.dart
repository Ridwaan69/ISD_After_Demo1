// lib/menu_updated.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'cart_provider.dart';
import 'app_localizations.dart';
import '/app_bottom_bar.dart';

//import for option C
import 'bestselling_dishes.dart';

//import for option D
import 'package:seafeast_demo/table_session_provider.dart';

const kAqua = Color(0xFFBDEDF0);
const kDeepBlue = Color(0xFF146C72);

/* ---------- Data models ---------- */

class ChoiceGroup {
  final String title;
  final bool singleSelect;
  final List<String> options;

  const ChoiceGroup({
    required this.title,
    required this.options,
    this.singleSelect = false,
  });
}

class MenuCardData {
  final String id;
  final String name;
  final double price;
  final String image;
  final String description;
  final String allergens;
  final List<ChoiceGroup> choices;

  const MenuCardData({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.description,
    required this.allergens,
    this.choices = const [],
  });
}

class MenuSectionData {
  final String title;
  final List<MenuCardData> items;
  const MenuSectionData(this.title, this.items);
}

/* ---------- Content ---------- */

final _sections = <MenuSectionData>[
  MenuSectionData('Starters', [
    const MenuCardData(
      id: 'starter_calamari',
      name: 'Fried Calamari',
      price: 774.80,
      image: 'lib/images/Fried-Calamari.jpg',
      description: 'Crispy calamari rings served with homemade tartar sauce.',
      allergens: 'Shellfish, Gluten',
      choices: [
        ChoiceGroup(
          title: 'Add-ons (Optional) — Select up to 3',
          options: ['Extra Tartar Sauce', 'Extra Lemon', 'Marinara Sauce'],
        ),
        ChoiceGroup(
          title: 'Spice Level',
          singleSelect: true,
          options: ['Mild', 'Medium', 'Hot'],
        ),
      ],
    ),
    const MenuCardData(
      id: 'starter_shrimp_cocktail',
      name: 'Shrimp Cocktail',
      price: 683.30,
      image: 'lib/images/Shrimp-Cocktail.jpeg',
      description: 'Chilled jumbo shrimp with classic cocktail sauce.',
      allergens: 'Shellfish',
      choices: [
        ChoiceGroup(
          title: 'Add-ons (Optional) — Select up to 3',
          options: ['Extra Cocktail Sauce', 'Extra Lemon', 'Avocado'],
        ),
      ],
    ),
    const MenuCardData(
      id: 'starter_crab_cakes',
      name: 'Crab Cakes',
      price: 866.90,
      image: 'lib/images/Crab-Cakes.jpg',
      description: 'Maryland style crab cakes with remoulade sauce.',
      allergens: 'Shellfish, Gluten',
      choices: [
        ChoiceGroup(
          title: 'Add-ons (Optional) — Select up to 3',
          options: ['Extra Remoulade', 'Lemon Wedge', 'Side Salad'],
        ),
      ],
    ),
    const MenuCardData(
      id: 'starter_chowder',
      name: 'Clam Chowder',
      price: 410.60,
      image: 'lib/images/clam-chowder.jpeg',
      description: 'Creamy New England clam chowder with potatoes.',
      allergens: 'Shellfish, Dairy',
      choices: [
        ChoiceGroup(
          title: 'Add-ons (Optional) — Select up to 3',
          options: ['Extra Oysters', 'Extra Bacon', 'Extra Spinach'],
        ),
      ],
    ),
    const MenuCardData(
      id: 'starter_oysters',
      name: 'Oysters Rockefeller',
      price: 1050.50,
      image: 'lib/images/Oysters-Rockefeller.jpeg',
      description: 'Baked oysters with spinach, bacon and hollandaise.',
      allergens: 'Shellfish, Dairy',
      choices: [
        ChoiceGroup(
          title: 'Add-ons (Optional) — Select up to 3',
          options: ['Extra Oysters', 'Extra Bacon', 'Extra Spinach'],
        ),
      ],
    ),
    const MenuCardData(
      id: 'starter_garlic_bread',
      name: 'Garlic Bread',
      price: 319.20,
      image: 'lib/images/Garlic-Bread.jpeg',
      description: 'Toasted bread with garlic butter and herbs.',
      allergens: 'Gluten, Dairy',
      choices: [
        ChoiceGroup(
          title: 'Add-ons (Optional) — Select up to 3',
          options: ['Extra Garlic', 'Cheese Topping', 'Herb Butter'],
        ),
      ],
    ),
  ]),
  MenuSectionData('Main Courses', [
    const MenuCardData(
      id: 'main_lobster',
      name: 'Grilled Lobster',
      price: 1505.70,
      image: 'lib/images/Grilled Lobster.jpg',
      description: 'Fresh lobster grilled with garlic butter and lemon.',
      allergens: 'Shellfish',
      choices: [
        ChoiceGroup(
          title: 'Add-ons (Optional) — Select up to 3',
          options: ['Extra Garlic Butter', 'Extra Lemon', 'Chili Flakes'],
        ),
        ChoiceGroup(
          title: 'Spice Level',
          singleSelect: true,
          options: ['Mild', 'Medium', 'Hot'],
        ),
      ],
    ),
    const MenuCardData(
      id: 'main_salmon',
      name: 'Grilled Salmon',
      price: 1140.90,
      image: 'lib/images/Grilled-Salmon.jpg',
      description: 'Atlantic salmon fillet grilled with herbs.',
      allergens: 'Fish',
      choices: [
        ChoiceGroup(
          title: 'Add-ons (Optional) — Select up to 3',
          options: ['Lemon Butter Sauce', 'Dill Sauce', 'Extra Herbs'],
        ),
        ChoiceGroup(
          title: 'Cooking Preference',
          singleSelect: true,
          options: ['Medium', 'Medium Well', 'Well Done'],
        ),
      ],
    ),
    const MenuCardData(
      id: 'main_shrimp_scampi',
      name: 'Shrimp Scampi',
      price: 1050.50,
      image: 'lib/images/Shrimp-Scampi.jpg',
      description: 'Shrimp sautéed in garlic, butter, and white wine sauce.',
      allergens: 'Shellfish, Dairy',
      choices: [
        ChoiceGroup(
          title: 'Add-ons (Optional) — Select up to 3',
          options: ['Extra Garlic', 'Parmesan Cheese', 'Red Pepper Flakes'],
        ),
        ChoiceGroup(
          title: 'Spice Level',
          singleSelect: true,
          options: ['Mild', 'Medium', 'Hot'],
        ),
      ],
    ),
    const MenuCardData(
      id: 'main_fish_chips',
      name: 'Fish & Chips',
      price: 909.35,
      image: 'lib/images/Fish & Chips.jpeg',
      description: 'Beer-battered cod with crispy fries and coleslaw.',
      allergens: 'Fish, Gluten',
      choices: [
        ChoiceGroup(
          title: 'Add-ons (Optional) — Select up to 3',
          options: ['Extra Tartar Sauce', 'Malt Vinegar', 'Lemon Wedge'],
        ),
      ],
    ),
    const MenuCardData(
      id: 'main_paella',
      name: 'Seafood Paella',
      price: 1318.76,
      image: 'lib/images/Seafood-Paella.jpeg',
      description: 'Spanish paella with shrimp, mussels, clams and chorizo.',
      allergens: 'Shellfish, Gluten',
      choices: [
        ChoiceGroup(
          title: 'Add-ons (Optional) — Select up to 3',
          options: ['Extra Seafood', 'Lemon Wedge', 'Extra Saffron'],
        ),
        ChoiceGroup(
          title: 'Spice Level',
          singleSelect: true,
          options: ['Mild', 'Medium', 'Hot'],
        ),
      ],
    ),
    const MenuCardData(
      id: 'main_thermidor',
      name: 'Lobster Thermidor',
      price: 1682.68,
      image: 'lib/images/Lobster-Thermidor.jpeg',
      description: 'Lobster gratin with mushroom & brandy cream sauce.',
      allergens: 'Shellfish, Dairy',
      choices: [
        ChoiceGroup(
          title: 'Add-ons (Optional) — Select up to 3',
          options: ['Extra Mushrooms', 'Parmesan Crust', 'Fresh Herbs'],
        ),
      ],
    ),
  ]),
  MenuSectionData('Drinks', [
    const MenuCardData(
      id: 'drink_lemonade',
      name: 'Fresh Lemonade',
      price: 227.00,
      image: 'lib/images/Fresh-Lemonade.jpeg',
      description: 'Homemade lemonade with mint and lime.',
      allergens: 'None',
      choices: [
        ChoiceGroup(
          title: 'Add-ons (Optional) — Select up to 3',
          options: ['Extra Mint', 'Strawberry Puree', 'Raspberry Flavor'],
        ),
        ChoiceGroup(
          title: 'Size',
          singleSelect: true,
          options: ['Regular', 'Large'],
        ),
      ],
    ),
    const MenuCardData(
      id: 'drink_iced_tea',
      name: 'Iced Tea',
      price: 181.51,
      image: 'lib/images/Iced-Tea.jpeg',
      description: 'Freshly brewed iced tea with lemon.',
      allergens: 'None',
      choices: [
        ChoiceGroup(
          title: 'Add-ons (Optional) — Select up to 3',
          options: ['Extra Lemon', 'Mint Leaves', 'Peach Flavor'],
        ),
        ChoiceGroup(
          title: 'Sweetness',
          singleSelect: true,
          options: ['Unsweetened', 'Lightly Sweet', 'Sweet'],
        ),
      ],
    ),
    const MenuCardData(
      id: 'drink_smoothie',
      name: 'Tropical Smoothie',
      price: 317.98,
      image: 'lib/images/Tropical-Smoothie.jpeg',
      description: 'Mango, pineapple and coconut smoothie.',
      allergens: 'Dairy',
      choices: [
        ChoiceGroup(
          title: 'Add-ons (Optional) — Select up to 3',
          options: ['Extra Coconut', 'Protein Powder', 'Chia Seeds'],
        ),
        ChoiceGroup(
          title: 'Size',
          singleSelect: true,
          options: ['Regular', 'Large'],
        ),
      ],
    ),
    const MenuCardData(
      id: 'drink_beer',
      name: 'Craft Beer',
      price: 363.47,
      image: 'lib/images/Craft-Beer.jpeg',
      description: 'Selection of local craft beers.',
      allergens: 'Gluten',
      choices: [
        ChoiceGroup(
          title: 'Add-ons (Optional) — Select up to 3',
          options: ['Chilled Glass', 'Lemon Wedge', 'Salt Rim'],
        ),
      ],
    ),
    const MenuCardData(
      id: 'drink_wine',
      name: 'House Wine',
      price: 408.96,
      image: 'lib/images/House-Wine.jpeg',
      description: 'Glass of red or white house wine.',
      allergens: 'None',
      choices: [
        ChoiceGroup(
          title: 'Wine Type',
          singleSelect: true,
          options: ['Red', 'White', 'Rosé'],
        ),
      ],
    ),
    const MenuCardData(
      id: 'drink_mocktail',
      name: 'Ocean Breeze Mocktail',
      price: 272.49,
      image: 'lib/images/Ocean-Breeze-Mocktail.jpeg',
      description: 'Pineapple, cranberry and lime blend.',
      allergens: 'None',
      choices: [
        ChoiceGroup(
          title: 'Add-ons (Optional) — Select up to 3',
          options: ['Extra Fruit', 'Mint Garnish', 'Sugar Rim'],
        ),
        ChoiceGroup(
          title: 'Size',
          singleSelect: true,
          options: ['Regular', 'Large'],
        ),
      ],
    ),
  ]),
  MenuSectionData('Desserts', [
    const MenuCardData(
      id: 'dessert_key_lime',
      name: 'Key Lime Pie',
      price: 363.47,
      image: 'lib/images/Key-Lime-Pie.jpg',
      description: 'Tangy key lime pie with graham crust.',
      allergens: 'Dairy, Gluten',
      choices: [
        ChoiceGroup(
          title: 'Add-ons (Optional) — Select up to 3',
          options: ['Whipped Cream', 'Lime Zest', 'Extra Crust'],
        ),
      ],
    ),
    const MenuCardData(
      id: 'dessert_lava',
      name: 'Chocolate Lava Cake',
      price: 408.96,
      image: 'lib/images/Chocolate-Lava-Cake.jpeg',
      description: 'Warm cake with molten center and ice cream.',
      allergens: 'Dairy, Gluten, Eggs',
      choices: [
        ChoiceGroup(
          title: 'Add-ons (Optional) — Select up to 3',
          options: ['Extra Ice Cream', 'Chocolate Sauce', 'Fresh Berries'],
        ),
      ],
    ),
    const MenuCardData(
      id: 'dessert_cheesecake',
      name: 'New York Cheesecake',
      price: 386.21,
      image: 'lib/images/Newyork-Cheesecake.jpeg',
      description: 'Classic cheesecake with berry compote.',
      allergens: 'Dairy, Gluten',
      choices: [
        ChoiceGroup(
          title: 'Add-ons (Optional) — Select up to 3',
          options: [
            'Extra Berry Compote',
            'Whipped Cream',
            'Chocolate Drizzle',
          ],
        ),
      ],
    ),
    const MenuCardData(
      id: 'dessert_creme_brulee',
      name: 'Crème Brûlée',
      price: 340.72,
      image: 'lib/images/Crème-Brûlée.jpeg',
      description: 'Vanilla custard with caramelized sugar top.',
      allergens: 'Dairy, Eggs',
      choices: [
        ChoiceGroup(
          title: 'Add-ons (Optional) — Select up to 3',
          options: ['Extra Caramelized Top', 'Fresh Berries', 'Mint Garnish'],
        ),
      ],
    ),
    const MenuCardData(
      id: 'dessert_sorbet',
      name: 'Sorbet Trio',
      price: 317.98,
      image: 'lib/images/Sorbet-Trio.jpeg',
      description: 'Mango, raspberry and lemon sorbets.',
      allergens: 'None',
      choices: [
        ChoiceGroup(
          title: 'Add-ons (Optional) — Select up to 3',
          options: ['Extra Scoop', 'Fresh Fruit', 'Mint Garnish'],
        ),
      ],
    ),
    const MenuCardData(
      id: 'dessert_sundae',
      name: 'Ice Cream Sundae',
      price: 363.47,
      image: 'lib/images/Ice-Cream-Sundae.jpeg',
      description: 'Vanilla ice cream with chocolate sauce & toppings.',
      allergens: 'Dairy',
      choices: [
        ChoiceGroup(
          title: 'Add-ons (Optional) — Select up to 3',
          options: ['Extra Toppings', 'Whipped Cream', 'Cherry on Top'],
        ),
      ],
    ),
  ]),
];

double _adaptiveCardHeight(BuildContext context) {
  final h = MediaQuery.of(context).size.height;
  final proposed = h * 0.95;
  const minH = 600.0;
  const maxH = 780.0;
  return proposed.clamp(minH, maxH);
}

MenuSectionData _byTitle(String title) =>
    _sections.firstWhere((s) => s.title == title);

/* ---------- Menu Screen ---------- */

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    final tableCode = context.watch<TableSessionProvider>().tableCode;

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: kAqua,
        appBar: AppBar(
          backgroundColor: kAqua,
          centerTitle: true,
          title: Text('SeaFeast ${loc.menu}'),
        ),
        bottomNavigationBar: AppBottomBar(activeIndex: 0),
        body: Column(
          children: [
            Material(
              color: kAqua,
              child: TabBar(
                isScrollable: false,
                labelPadding: EdgeInsets.zero,
                labelStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
                unselectedLabelStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                labelColor: kDeepBlue,
                unselectedLabelColor: const Color(0xFF2B5B66),
                indicatorColor: kDeepBlue,
                indicatorWeight: 3,
                tabs: [
                  Tab(text: loc.starters),
                  Tab(text: loc.mainCourses),
                  Tab(text: loc.drinks),
                  Tab(text: loc.desserts),
                ],
              ),
            ),
            if (tableCode != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.table_restaurant),
                      const SizedBox(width: 10),
                      Text('Table: $tableCode',
                          style: const TextStyle(fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
              ),
            const Expanded(
              child: TabBarView(
                children: [
                  _SectionView(sectionTitle: 'Starters'),
                  _SectionView(sectionTitle: 'Main Courses'),
                  _SectionView(sectionTitle: 'Drinks'),
                  _SectionView(sectionTitle: 'Desserts'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* ---------- Section View ---------- */

class _SectionView extends StatelessWidget {
  final String sectionTitle;
  const _SectionView({required this.sectionTitle});

  @override
  Widget build(BuildContext context) {
    final section = _sections.firstWhere(
      (s) => s.title == sectionTitle,
      orElse: () => MenuSectionData(sectionTitle, []),
    );

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        BestSellingDishesSection(),
        Container(
          padding: const EdgeInsets.only(bottom: 8),
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: kDeepBlue, width: 2)),
          ),
          child: Text(
            section.title,
            style: const TextStyle(
              color: kDeepBlue,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 14),
        LayoutBuilder(
          builder: (context, c) {
            final w = c.maxWidth;
            final cross = w >= 980 ? 3 : (w >= 660 ? 2 : 1);
            final cardWidth = w / cross - 16 * (cross - 1) / cross; // spacing
            final cardHeight = _adaptiveCardHeight(context);
            final aspectRatio = cardWidth / cardHeight;

            if (cross == 1) {
              // Single column: use ListView
              return ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: section.items.length,
                itemBuilder: (_, i) => _MenuCard(section.items[i]),
              );
            }

            // Multi-column: GridView
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: cross,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: aspectRatio, // adjust slightly to look good
              ),
              itemCount: section.items.length,
              itemBuilder: (_, i) => _MenuCard(section.items[i]),
            );
          },
        ),
        const SizedBox(height: 18),
      ],
    );
  }
}

/* ---------- Menu Card ---------- */

class _MenuCard extends StatefulWidget {
  final MenuCardData data;
  const _MenuCard(this.data);

  @override
  State<_MenuCard> createState() => _MenuCardState();
}

class _MenuCardState extends State<_MenuCard> {
  int qty = 1;
  final Map<String, Set<String>> multi = {};
  final Map<String, String> single = {};

  @override
  void initState() {
    super.initState();
    for (final g in widget.data.choices) {
      if (g.singleSelect) {
        single[g.title] = g.options.first;
      } else {
        multi[g.title] = <String>{};
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    final d = widget.data;

    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _MenuImage(pathOrUrl: d.image),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Text(
                    d.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                ),
                Text(
                  'Rs ${d.price.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF34495e),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              d.description,
              style: const TextStyle(color: Colors.black87, fontSize: 13.5),
            ),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF3E6), // very light orange background
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFFFFD8B5), // soft orange border
                  width: 1,
                ),
              ),
              child: RichText(
                text: TextSpan(
                  style: const TextStyle(fontSize: 12.5),
                  children: [
                    const TextSpan(
                      text: 'Allergens: ',
                      style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Color(0xFFE65100)),
                    ),
                    TextSpan(
                      text: d.allergens,
                      style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          color: Color(0xFFE65100)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            for (final g in d.choices) ...[
              RichText(
                text: TextSpan(
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                  children: g.title.contains('—')
                      ? [
                          TextSpan(
                            text: '${g.title.split('—').first.trim()} ',
                            style: const TextStyle(color: Colors.black),
                          ),
                          TextSpan(
                            text: '— ${g.title.split('—').last.trim()}',
                            style: const TextStyle(color: kDeepBlue),
                          ),
                        ]
                      : [
                          TextSpan(
                            text: g.title,
                            style: const TextStyle(color: Colors.black),
                          ),
                        ],
                ),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: g.singleSelect
                    ? g.options.map((o) {
                        final selected = single[g.title] == o;
                        return ChoiceChip(
                          label: Text(o),
                          selected: selected,
                          onSelected: (_) =>
                              setState(() => single[g.title] = o),
                        );
                      }).toList()
                    : g.options.map((o) {
                        final set = multi[g.title]!;
                        final selected = set.contains(o);

                        return GestureDetector(
                          onTap: () => setState(() {
                            if (selected) {
                              set.remove(o);
                            } else {
                              set.add(o);
                            }
                          }),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: selected
                                  ? kDeepBlue.withOpacity(0.08)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                color:
                                    selected ? kDeepBlue : Colors.grey.shade400,
                                width: 1,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Checkbox(
                                  value: selected,
                                  activeColor: kDeepBlue,
                                  visualDensity: VisualDensity.compact,
                                  onChanged: (val) => setState(() {
                                    if (val == true) {
                                      set.add(o);
                                    } else {
                                      set.remove(o);
                                    }
                                  }),
                                ),
                                Text(
                                  o,
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
              ),
              const SizedBox(height: 10),
            ],
            Row(
              children: [
                Text(
                  loc.quantity,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(width: 12),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF2F6F7), // light grey background
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: Colors.grey.shade300,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Minus Button
                      InkWell(
                        onTap: () {
                          setState(() {
                            if (qty > 1) qty--;
                          });
                        },
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(
                                0xFFFDFDFD), // slightly stronger white
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.08),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                            border: Border.all(
                              color: Colors.grey.shade300,
                              width: 1,
                            ),
                          ),
                          child: const Icon(
                            Icons.remove,
                            size: 18,
                          ),
                        ),
                      ),

                      const SizedBox(width: 14),

                      // Quantity Number
                      Text(
                        '$qty',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(width: 23),

                      // Plus Button
                      InkWell(
                        onTap: () {
                          setState(() => qty++);
                        },
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: kDeepBlue, // teal button like image
                          ),
                          child: const Icon(
                            Icons.add,
                            size: 18,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
              ],
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  final selected = <String>[
                    for (final e in multi.entries) ...e.value,
                    for (final e in single.entries) '${e.key}: ${e.value}',
                  ];

                  final addedQty = qty;

                  context.read<CartProvider>().add(
                        MenuItem(
                          id: d.id,
                          name: d.name,
                          price: d.price,
                          imageUrl: d.image,
                          category: '',
                          options: const [],
                        ),
                        qty: addedQty,
                        selected: selected,
                      );

                  setState(() => qty = 1);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        '${d.name} ×$addedQty ${loc.itemAddedToCart}',
                      ),
                    ),
                  );
                },
                style: FilledButton.styleFrom(
                  backgroundColor: kDeepBlue,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: Text(loc.addToCart),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuImage extends StatelessWidget {
  final String pathOrUrl;
  const _MenuImage({required this.pathOrUrl});

  @override
  Widget build(BuildContext context) {
    final isHttp = pathOrUrl.startsWith('http');

    return Container(
      height: 180,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFB9D6F0),
        borderRadius: BorderRadius.circular(6),
      ),
      clipBehavior: Clip.antiAlias,
      child: Center(
        child: isHttp
            ? Image.network(
                pathOrUrl,
                fit: BoxFit.contain,
                width: double.infinity,
                height: double.infinity,
              )
            : Image.asset(
                pathOrUrl,
                fit: BoxFit.contain,
                width: double.infinity,
                height: double.infinity,
                errorBuilder: (_, __, ___) => const Text('Image not found'),
              ),
      ),
    );
  }
}
