import 'package:flutter/material.dart';

class ItemComponent extends StatelessWidget {
  final String name;
  final double price;
  final int stock;
  final int qty;
  final String image;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;

  const ItemComponent({
    super.key,
    required this.name,
    required this.price,
    required this.stock,
    required this.qty,
    required this.image,
    required this.onIncrease,
    required this.onDecrease,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 5),//ระยะห่างแนวตั้งระหว่างการ์ดแต่ละใบ
      elevation: 3,//เงาของการ์ด
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              flex: 6,
              child: Image.asset(
                image,
                width: double.infinity,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 2),
            Expanded(
              flex: 4,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    "ราคา: ${price.toStringAsFixed(2)} บาท",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text(
                    "คงเหลือ: $stock",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  //const SizedBox(height: 2),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        onPressed: onDecrease,
                        icon: const Icon(Icons.remove_circle),
                        color: Colors.red,
                        iconSize: 40,
                      ),
                      Text("$qty", style: const TextStyle(fontSize: 18)),
                      IconButton(
                        onPressed: onIncrease,
                        icon: const Icon(Icons.add_circle),
                        color: Colors.green,
                        iconSize: 40,
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
