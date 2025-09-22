import 'package:flutter/material.dart';
import 'item_component.dart';
import 'change_calculator.dart';
import 'booklist.dart';
import 'menu_logic.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  double paidMoney = 0;
  void _showDialog(String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("สถานะการชำระเงิน"),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("ตกลง"),
          )
        ],
      ),
    );
  }
  // ตัวแปรควบคุมช่องกรอกเงิน
  final TextEditingController moneyController = TextEditingController();
  // ตัวแปรเก็บข้อมูลสินค้า (import จาก booklist.dart)
  final Map<String, Map<String, dynamic>> menu = bookList;

  // ฟังก์ชันคำนวณราคารวมทั้งหมด menu_logic
  double get totalPrice => getTotalPrice(menu);

  // ฟังก์ชันเพิ่มจำนวนสินค้าแต่ละชิ้น menu_logic
  void _increaseQty(String item) {
    setState(() {
      increaseQty(menu, item, () {});
    });
  }

  // ฟังก์ชันลดจำนวนสินค้าแต่ละชิ้น menu_logic
  void _decreaseQty(String item) {
    setState(() {
      decreaseQty(menu, item, () {});
    });
  }

  // ฟังก์ชันหลักสำหรับการชำระเงิน
  void _pay() {
    // ถ้ายังไม่เลือกสินค้าเลย
    if (totalPrice == 0) {
      _showDialog("กรุณาเลือกสินค้าอย่างน้อย 1 ชิ้น");
      return;
    }
    // แปลงค่าที่กรอกเป็น double
    double? money = double.tryParse(moneyController.text);
    if (money == null) {
      _showDialog("กรุณากรอกจำนวนเงินให้ถูกต้อง");
      return;
    }
    // เพิ่มยอดเงินที่จ่ายสะสม และล้างช่องกรอกเงิน (setState เพื่อให้ UI อัปเดต)
    setState(() {
      paidMoney += money;
      moneyController.clear();
    });
    // ถ้าเงินสะสมยังไม่พอ แสดง dialog ให้เลือกจ่ายเพิ่มหรือคืนเงิน
    if (paidMoney < totalPrice) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("ยอดเงินไม่พอ"),
          content: Text(
            "คุณจ่ายมาแล้ว: ${paidMoney.toStringAsFixed(2)} บาท\n" +
            "ต้องการเพิ่มอีก ${(totalPrice - paidMoney).toStringAsFixed(2)} บาท\n" +
            "คุณต้องการจ่ายเพิ่มหรือคืนเงิน?"
          ),
          actions: [
            // ปุ่มจ่ายเพิ่ม (ไม่ล้าง paidMoney)
            TextButton(
              onPressed: () {
                Navigator.pop(context); // ปิด dialog
              },
              child: const Text("จ่ายเพิ่ม"),
            ),
            // ปุ่มคืนเงิน (รีเซ็ต paidMoney และอัปเดต UI)
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  paidMoney = 0;
                });
              },
              child: const Text("คืนเงิน"),
            ),
          ],
        ),
      );
      return;
    }
    // ถ้าเงินพอหรือเกิน
    double change = paidMoney - totalPrice;
    setState(() {
      // หักสต๊อกและรีเซ็ตจำนวนที่เลือก
      menu.forEach((key, item) {
        item["stock"] = (item["stock"]) - (item["qty"]);
        item["qty"] = 0; // reset cart
      });
    });
    // ถ้ามีเงินทอน แสดงรายละเอียดเงินทอน
    if (change > 0) {
      Map<String, int> changeDetail = calculateChangeDetail(change);
      StringBuffer message = StringBuffer("ชำระเงินสำเร็จ!\n");
      message.write("เงินทอน: ${change.toStringAsFixed(2)} บาท\n");
      message.write("รายละเอียดเงินทอน:\n");
      changeDetail.forEach((key, value) {
        if (value > 0) {
          message.write("$key: $value\n");
        }
      });
      _showDialog(message.toString());
    } else {
      // ถ้าไม่มีเงินทอน
      _showDialog("ชำระเงินสำเร็จ!");
    }
    // รีเซ็ตยอดเงินสะสมหลังจบธุรกรรม
    paidMoney = 0;
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: const Text("ตู้กดหนังสือการ์ตูน")), backgroundColor: const Color.fromARGB(255, 233, 162, 185)),
      backgroundColor: const Color.fromARGB(255, 211, 189, 189),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
               child: GridView.count(
                 crossAxisCount: 2,
                 childAspectRatio: 0.54,//คือการกำหนดอัตราส่วนระหว่างความกว้างและความสูงของแต่ละการ์ดใน GridView
                 crossAxisSpacing: 12,//ระยะห่างแนวนอนระหว่างการ์ดแต่ละใบ
                 children: menu.keys.map((item) {
                   return ItemComponent(
                     name: item,
                     price: menu[item]!["price"] ,
                     stock: menu[item]!["stock"],
                     qty: menu[item]!["qty"],
                     image: menu[item]!["image"],
                     onIncrease: () => _increaseQty(item),
                     onDecrease: () => _decreaseQty(item),
                   );
                 }).toList(),
               ),
            ),
      Text("รวมทั้งหมด: ${totalPrice.toStringAsFixed(2)} บาท",
        style: const TextStyle(fontSize: 18)),
      Text("เงินที่จ่ายมาแล้ว: ${paidMoney.toStringAsFixed(2)} บาท",
        style: const TextStyle(fontSize: 16, color: Colors.blueGrey)),
            const SizedBox(height: 10),
            TextField(
              controller: moneyController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "กรอกจำนวนเงิน",
                labelStyle: TextStyle(color: Colors.blueGrey),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _pay,
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.all(16)),
                child: const Text("จ่ายเงิน", style: TextStyle(fontSize: 20)),
              ),
            )
          ],
        ),
      ),
    );
  }
}
