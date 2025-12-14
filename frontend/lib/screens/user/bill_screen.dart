import 'package:flutter/material.dart';
import 'package:frontend/models/food_model.dart';

class BillPreviewScreen extends StatelessWidget {
  final List<FoodItemInBill> billItems;

  const BillPreviewScreen({super.key, required this.billItems});

  @override
  Widget build(BuildContext context) {
    double total = billItems.fold(
        0, (sum, item) => sum + item.food.price * item.quantity);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bill Preview'),
        backgroundColor: Colors.red,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: billItems.length,
                itemBuilder: (context, index) {
                  final item = billItems[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: ListTile(
                      title: Text(item.food.name,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text('Số lượng: ${item.quantity}'),
                      trailing: Text(
                        '${item.food.price * item.quantity} VNĐ',
                        style: const TextStyle(
                            color: Colors.red, fontWeight: FontWeight.bold),
                      ),
                    ),
                  );
                },
              ),
            ),

            // Tổng tiền
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Tổng cộng:',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '$total VNĐ',
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.red),
                  ),
                ],
              ),
            ),

            // Nút gửi đơn hàng
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  // TODO: Gọi API gửi bill
                  debugPrint('Gửi bill với ${billItems.length} món');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Xác nhận đặt món',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

// Model helper để giữ thông tin món và số lượng trong bill
class FoodItemInBill {
  final Food food;
  final int quantity;

  FoodItemInBill({required this.food, required this.quantity});
}
