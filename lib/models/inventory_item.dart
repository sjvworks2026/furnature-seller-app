class InventoryItem {
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  bool isRemoved;

  InventoryItem({
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    this.isRemoved = false,
  });
}
