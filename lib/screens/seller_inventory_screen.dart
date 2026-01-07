import 'dart:ui';
import 'package:flutter/material.dart';
import '../models/inventory_item.dart';
import '../data/inventory_data.dart';

class SellerInventoryScreen extends StatefulWidget {
  const SellerInventoryScreen({super.key});

  @override
  State<SellerInventoryScreen> createState() =>
      _SellerInventoryScreenState();
}

class _SellerInventoryScreenState extends State<SellerInventoryScreen> {
  int selectedCategoryIndex = 0;
  String selectedSubCategory = "Sofas";
  bool showAddCategoryOverlay = false;

  late Map<String, Map<String, List<InventoryItem>>> inventory;
  late List<String> categories;

  @override
  void initState() {
    super.initState();
    inventory = inventoryData;
    categories = inventory.keys.toList();
  }

  @override
  Widget build(BuildContext context) {
    final selectedCategory = categories[selectedCategoryIndex];
    final items =
        inventory[selectedCategory]![selectedSubCategory] ?? [];

    final activeItems = items.where((e) => !e.isRemoved).toList();
    final removedItems = items.where((e) => e.isRemoved).toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Inventory Management")),
      body: Stack(
        children: [
          Row(
            children: [
              /// LEFT CATEGORY COLUMN
              Container(
                width: 130,
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 6,
                      color: Colors.black.withOpacity(0.1),
                    ),
                  ],
                ),
                child: ListView.builder(
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final isSelected = index == selectedCategoryIndex;
                    return InkWell(
                      onTap: () {
                        setState(() {
                          selectedCategoryIndex = index;
                          selectedSubCategory =
                              inventory[categories[index]]!.keys.first;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        color:
                        isSelected ? Colors.grey.shade200 : Colors.white,
                        child: Text(
                          categories[index],
                          style: TextStyle(
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              /// RIGHT ITEMS COLUMN
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(12),
                  children: [
                    ...activeItems.map(_buildItemCard),

                    if (removedItems.isNotEmpty) ...[
                      const SizedBox(height: 24),
                      const Text(
                        "Removed Items",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      ...removedItems.map(_buildRemovedItemCard),
                    ],
                  ],
                ),
              ),
            ],
          ),

          /// ADD CATEGORY BUTTON
          Positioned(
            right: 16,
            bottom: 16,
            child: FloatingActionButton(
              onPressed: () {
                setState(() => showAddCategoryOverlay = true);
              },
              child: const Icon(Icons.add),
            ),
          ),

          /// ADD CATEGORY OVERLAY
          if (showAddCategoryOverlay) _buildAddCategoryOverlay(),
        ],
      ),
    );
  }

  /// ITEM CARD
  Widget _buildItemCard(InventoryItem item) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.name,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(item.description),
                  const SizedBox(height: 6),
                  Text("₹${item.price}",
                      style: const TextStyle(
                          fontWeight: FontWeight.bold)),
                  TextButton(
                    onPressed: () {
                      setState(() => item.isRemoved = true);
                    },
                    child: const Text("Remove Item"),
                  ),
                ],
              ),
            ),
            Image.network(item.imageUrl, width: 100),
          ],
        ),
      ),
    );
  }

  /// REMOVED ITEM CARD
  Widget _buildRemovedItemCard(InventoryItem item) {
    return Card(
      color: Colors.grey.shade200,
      child: ListTile(
        title: Text(item.name),
        trailing: TextButton(
          onPressed: () {
            setState(() => item.isRemoved = false);
          },
          child: const Text("Keep Item"),
        ),
      ),
    );
  }

  /// ADD CATEGORY OVERLAY
  Widget _buildAddCategoryOverlay() {
    final categoryController = TextEditingController();
    final subCategoryController = TextEditingController();
    final descriptionController = TextEditingController();

    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
      child: Container(
        color: Colors.black45,
        child: Center(
          child: Card(
            margin: const EdgeInsets.all(24),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Add Category",
                    style:
                    TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  TextField(
                    controller: categoryController,
                    decoration:
                    const InputDecoration(labelText: "Category Name"),
                  ),
                  TextField(
                    controller: subCategoryController,
                    decoration:
                    const InputDecoration(labelText: "Sub Category"),
                  ),
                  TextField(
                    controller: descriptionController,
                    decoration:
                    const InputDecoration(labelText: "Description"),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      final category = categoryController.text.trim();
                      final subCategory =
                      subCategoryController.text.trim();

                      if (category.isEmpty || subCategory.isEmpty) return;

                      setState(() {
                        inventory.putIfAbsent(
                            category, () => {subCategory: []});
                        categories = inventory.keys.toList();
                        showAddCategoryOverlay = false;
                      });
                    },
                    child: const Text("Add"),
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
