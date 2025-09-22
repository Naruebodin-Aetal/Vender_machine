// menu_logic.dart
// ฟังก์ชัน logic สำหรับจัดการสินค้าและการชำระเงิน
import 'package:flutter/material.dart';

// คำนวณราคารวม
 double getTotalPrice(Map<String, Map<String, dynamic>> menu) {
  double sum = 0;
  menu.forEach((key, item) {
    sum += (item["price"]) * (item["qty"]);
  });
  return sum;
}

// เพิ่มจำนวนสินค้า
void increaseQty(Map<String, Map<String, dynamic>> menu, String item, VoidCallback refresh) {
  if ((menu[item]!['qty']) < (menu[item]!['stock'])) {
    menu[item]!['qty'] = (menu[item]!['qty']) + 1;
    refresh();
  }
}

// ลดจำนวนสินค้า
void decreaseQty(Map<String, Map<String, dynamic>> menu, String item, VoidCallback refresh) {
  if ((menu[item]!['qty']) > 0) {
    menu[item]!['qty'] = (menu[item]!['qty']) - 1;
    refresh();
  }
}
