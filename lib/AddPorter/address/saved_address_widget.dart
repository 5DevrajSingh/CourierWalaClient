import 'package:courierwala/model/AddressModel.dart';
import 'package:flutter/material.dart';


class SavedAddressWidget extends StatelessWidget {
  final AddressModel item;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const SavedAddressWidget({
    super.key,
    required this.item,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// 🔹 TOP ROW
          Row(
            children: [
              Container(
                height: 45,
                width: 45,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  item.type == "Home"
                      ? Icons.home
                      : item.type == "Shop"
                      ? Icons.store
                      : Icons.favorite,
                  color: Colors.black,
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.type,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      "${item.city} • ${item.pincode}",
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),

              /// ⭐ DEFAULT TAG (optional UI)
              if (item.isDefault == 1)
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text(
                    "Default",
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.green,
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 12),

          /// 🔹 ADDRESS BOX
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(item.addressLine),
          ),

          const SizedBox(height: 12),

          /// 🔹 ACTIONS
          Row(
            children: [

              /// Edit
              Expanded(
                child: InkWell(
                  onTap: onEdit,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.edit, size: 18, color: Colors.blue),
                      SizedBox(width: 6),
                      Text("Edit", style: TextStyle(color: Colors.blue)),
                    ],
                  ),
                ),
              ),

              Container(
                height: 20,
                width: 1,
                color: Colors.grey.shade300,
              ),

              /// Delete
              Expanded(
                child: InkWell(
                  onTap: onDelete,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.delete, size: 18, color: Colors.blue),
                      SizedBox(width: 6),
                      Text("Delete", style: TextStyle(color: Colors.blue)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}