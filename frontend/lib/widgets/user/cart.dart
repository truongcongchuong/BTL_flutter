import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:frontend/providers/cart_provider.dart';
import 'package:frontend/screens/user/food_detail_screen.dart';
import 'package:frontend/config/app_config.dart';
import "package:frontend/models/bill_model.dart";

class CartContent extends StatefulWidget {
  const CartContent({super.key});

  @override
  State<CartContent> createState() => _CartContentState();
}

class _CartContentState extends State<CartContent> {
  Set<int> selectedItems = {}; // lưu id các món được chọn

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cart, _) {
        if (cart.isEmpty) {
          return const Center(
            child: Text(
              'Giỏ hàng trống',
              style: TextStyle(fontSize: 16),
            ),
          );
        }

        return Column(
          children: [
            // GRIDVIEW: danh sách món trong giỏ
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(10),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.7,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: cart.items.length,
                itemBuilder: (context, index) {
                  final cartItem = cart.items[index];
                  final food = cartItem.food;

                  final isSelected = selectedItems.contains(food.id);

                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => FoodDetailScreen(food: food),
                        ),
                      );
                    },
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(10),
                                  ),
                                  child: Image.network(
                                    "$baseUrl$pathImage${food.imageUrl}",
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                // DELETE
                                Positioned(
                                  top: 6,
                                  left: 6,
                                  child: CircleAvatar(
                                    backgroundColor: Colors.black54,
                                    radius: 18,
                                    child: IconButton(
                                      padding: EdgeInsets.zero,
                                      icon: const Icon(
                                        Icons.delete,
                                        size: 18,
                                        color: Colors.white,
                                      ),
                                      onPressed: () {
                                        cart.removeFood(food.id!);
                                        setState(() {
                                          selectedItems.remove(food.id);
                                        });
                                      },
                                    ),
                                  ),
                                ),
                                // CHECKBOX
                                Positioned(
                                  bottom: 6,
                                  right: 6,
                                  child: Checkbox(
                                    value: isSelected,
                                    onChanged: (value) {
                                      setState(() {
                                        if (value == true) {
                                          selectedItems.add(food.id!);
                                        } else {
                                          selectedItems.remove(food.id);
                                        }
                                      });
                                    },
                                    activeColor: Colors.red,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  food.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${food.price} VNĐ',
                                  style: const TextStyle(color: Colors.red),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Số lượng: ${cartItem.quantity}',
                                  style: const TextStyle(fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // NÚT “ĐẶT MÓN” bên dưới
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                onPressed: () {
                    
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BillPreviewScreen(billItems: selectedBillItems),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'ĐẶT MÓN',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

}
