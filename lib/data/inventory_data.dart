import '../models/inventory_item.dart';

Map<String, Map<String, List<InventoryItem>>> inventoryData = {
  "Living Room": {
    "Sofas": [
      InventoryItem(
        name: "Sectional Sofa",
        description: "Comfortable L-shaped sofa",
        price: 45999,
        imageUrl: "https://via.placeholder.com/120",
      ),
      InventoryItem(
        name: "Recliner Sofa",
        description: "Relaxing recliner sofa",
        price: 38999,
        imageUrl: "https://via.placeholder.com/120",
      ),
    ],
  },
};
