import 'package:flutter/material.dart';
import '../../theme/seller_colors.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  int selectedCategoryIndex = 0;

  /// MAIN CATEGORIES
  final List<String> categories = [
    'Living Room',
    'Bedroom',
    'Dining Room',
    'Kitchen',
    'Office / Study',
    'Outdoor',
    'Kids',
    'Bathroom',
    'Entryway / Hallway',
    'Storage & Utility',
  ];

  /// SUB-CATEGORIES (FULL LIST)
  final Map<String, List<String>> subCategories = {
    'Living Room': [
      'Sofas',
      'Sectional',
      'Recliner',
      'Sleeper',
      'Chesterfield',
      'Loveseat',
      'Modular',
      'Armchair',
      'Accent Chair',
      'Lounge Chair',
      'Rocking Chair',
      'Coffee Table',
      'Side Table',
      'End Table',
      'Nesting Tables',
      'Console Table',
      'TV Stand',
      'Entertainment Unit',
      'Wall-mounted Unit',
      'Bookshelf',
      'Display Cabinet',
      'Sideboard',
    ],

    'Bedroom': [
      'Single Bed',
      'Double Bed',
      'Queen Bed',
      'King Bed',
      'Bunk Bed',
      'Murphy Bed',
      'Storage Bed',
      'Hinged Wardrobe',
      'Sliding Wardrobe',
      'Walk-in Wardrobe',
      'Bedside Table',
      'Dressing Table',
      'Chest of Drawers',
      'Bedroom Chair',
      'Ottoman',
    ],

    'Dining Room': [
      '2-Seater Dining Table',
      '4-Seater Dining Table',
      '6-Seater Dining Table',
      '8-Seater Dining Table',
      'Extendable Table',
      'Dining Chairs',
      'Upholstered Chairs',
      'Wooden Chairs',
      'Bench Seating',
      'Crockery Unit',
      'Buffet Table',
      'Bar Cabinet',
    ],

    'Kitchen': [
      'Base Cabinets',
      'Wall Cabinets',
      'Tall Units',
      'Kitchen Island',
      'Breakfast Counter',
      'Pantry Unit',
      'Pull-out Drawers',
    ],

    'Office / Study': [
      'Study Desk',
      'Writing Desk',
      'Computer Desk',
      'Standing Desk',
      'Office Chair',
      'Ergonomic Chair',
      'Visitor Chair',
      'File Cabinet',
      'Book Rack',
    ],

    'Outdoor': [
      'Patio Chair',
      'Garden Bench',
      'Outdoor Sofa',
      'Patio Table',
      'Coffee Table',
      'Swing',
      'Hammock',
    ],

    'Kids': [
      'Crib',
      'Bunk Bed',
      'Themed Bed',
      'Toy Storage',
      'Kids Wardrobe',
      'Kids Desk',
      'Kids Chair',
    ],

    'Bathroom': [
      'Single Sink Vanity',
      'Double Sink Vanity',
      'Mirror Cabinet',
      'Under-sink Cabinet',
      'Shelf Unit',
    ],

    'Entryway / Hallway': [
      'Shoe Rack',
      'Shoe Cabinet',
      'Console Table',
      'Coat Rack',
      'Umbrella Stand',
    ],

    'Storage & Utility': [
      'Cabinets',
      'Shelving Units',
      'Drawers',
      'Multipurpose Racks',
    ],
  };

  @override
  Widget build(BuildContext context) {
    final selectedCategory = categories[selectedCategoryIndex];

    return Row(
      children: [
        /// LEFT CATEGORY COLUMN
        Container(
          width: 130,
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 8,
                offset: const Offset(2, 0),
              ),
            ],
          ),
          child: ListView.builder(
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final isSelected = index == selectedCategoryIndex;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedCategoryIndex = index;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 10,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? primaryGreen.withValues(alpha: 0.12)
                        : Colors.transparent,
                    border: isSelected
                        ? const Border(
                      left: BorderSide(
                        color: primaryGreen,
                        width: 3,
                      ),
                    )
                        : null,
                  ),
                  child: Text(
                    categories[index],
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight:
                      isSelected ? FontWeight.w600 : FontWeight.w500,
                      color:
                      isSelected ? primaryGreen : Colors.grey.shade700,
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        /// RIGHT PANEL (SUB-CATEGORIES + ITEMS)
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// SUB-CATEGORY CHIPS
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: subCategories[selectedCategory]!
                        .map(
                          (sub) => Container(
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color:
                              Colors.black.withValues(alpha: 0.05),
                              blurRadius: 6,
                            ),
                          ],
                        ),
                        child: Text(
                          sub,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    )
                        .toList(),
                  ),
                ),

                const SizedBox(height: 16),

                /// SAMPLE INVENTORY ITEMS
                const InventoryItemCard(
                  title: 'Wooden Sofa Set',
                  price: '₹45,000',
                  quantity: 5,
                  status: 'In Stock',
                ),
                const InventoryItemCard(
                  title: 'Coffee Table',
                  price: '₹12,000',
                  quantity: 0,
                  status: 'Out of Stock',
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// ------------------------------------------------------------------
/// INVENTORY ITEM CARD
/// ------------------------------------------------------------------

class InventoryItemCard extends StatelessWidget {
  final String title;
  final String price;
  final int quantity;
  final String status;

  const InventoryItemCard({
    super.key,
    required this.title,
    required this.price,
    required this.quantity,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final bool inStock = status == 'In Stock';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          /// DETAILS
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                price,
                style: TextStyle(
                  color: Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Available: $quantity',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),

          /// STOCK STATUS
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 4,
            ),
            decoration: BoxDecoration(
              color: inStock
                  ? Colors.green.withValues(alpha: 0.15)
                  : Colors.red.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              status,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: inStock ? Colors.green : Colors.red,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
