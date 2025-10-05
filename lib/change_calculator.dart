// change_calculator.dart
// ฟังก์ชันคำนวณรายละเอียดเงินทอน

Map<String, int> calculateChangeDetail(double change) {
  int baht = change.floor();// .floor() ปัดเศษทิ้ง
  int satang = ((change - baht) * 100).round();
  Map<String, int> result = {};

  // ธนบัตรและเหรียญบาท
  result["แบงค์ 1000"] = baht ~/ 1000;
  baht %= 1000;
  result["แบงค์ 500"] = baht ~/ 500;
  baht %= 500;
  result["แบงค์ 100"] = baht ~/ 100;
  baht %= 100;
  result["แบงค์ 50"] = baht ~/ 50;
  baht %= 50;
  result["แบงค์ 20"] = baht ~/ 20;
  baht %= 20;
  result["เหรียญ 10"] = baht ~/ 10;
  baht %= 10;
  result["เหรียญ 5"] = baht ~/ 5;
  baht %= 5;
  result["เหรียญ 2"] = baht ~/ 2;
  baht %= 2;
  result["เหรียญ 1"] = baht;

  // เหรียญสตางค์
  result["เหรียญ 50 สตางค์"] = satang ~/ 50;
  satang %= 50;
  result["เหรียญ 25 สตางค์"] = satang ~/ 25;
  satang %= 25;

  return result;
}
