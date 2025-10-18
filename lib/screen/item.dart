import 'package:flutter/material.dart';
import '../models/foodmenu.dart';
import 'addform.dart';

class Item extends StatefulWidget {
  const Item({super.key});

  @override
  State<Item> createState() => _ItemState();
}

class _ItemState extends State<Item> {
  // ใช้ Map เพื่อเก็บจำนวนของแต่ละรายการแยกกัน
  Map<String, int> quantities = {};

  // Method สำหรับเพิ่มจำนวน
  void addQty(String menuName) {
    setState(() {
      quantities[menuName] = (quantities[menuName] ?? 1) + 1;
    });
  }

  // Method สำหรับลดจำนวน (ไม่ให้ต่ำกว่า 1)
  void subQty(String menuName) {
    setState(() {
      int currentQty = quantities[menuName] ?? 1;
      if (currentQty > 1) {
        quantities[menuName] = currentQty - 1;
      }
    });
  }

  // Method สำหรับดึงจำนวนของรายการนั้นๆ
  int getQty(String menuName) {
    return quantities[menuName] ?? 1;
  }

  // Method สำหรับเปลี่ยนสีพื้นหลังตามประเภทอาหาร
  Color getBackgroundColor(String type) {
    switch (type) {
      case 'อาหารไทย':
        return const Color.fromARGB(255, 216, 255, 165);
      case 'อาหารจีน':
        return const Color.fromARGB(255, 171, 240, 231);
      case 'อาหารญี่ปุ่น':
        return const Color.fromARGB(255, 248, 193, 236);
      case 'อาหารเกาหลี':
        return const Color.fromARGB(255, 188, 240, 253);
      case 'อาหารฝรั่ง':
        return const Color.fromARGB(255, 243, 199, 177);
      case 'ของหวาน':
        return const Color.fromARGB(255, 240, 140, 140);
      default:
        return Colors.grey.shade50;
    }
  }

  // Method สำหรับเปลี่ยนสี border ตามประเภทอาหาร
  Color getBorderColor(String type) {
    switch (type) {
      case 'อาหารไทย':
        return Colors.green.shade300;
      case 'อาหารจีน':
        return Colors.orange.shade300;
      case 'อาหารญี่ปุ่น':
        return Colors.pink.shade300;
      case 'อาหารเกาหลี':
        return Colors.purple.shade300;
      case 'อาหารฝรั่ง':
        return Colors.brown.shade300;
      case 'ของหวาน':
        return Colors.yellow.shade300;
      default:
        return Colors.grey.shade300;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          // รายการอาหาร
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: emp.map((menu) => Card(
                      elevation: 3,
                      margin: const EdgeInsets.only(bottom: 12.0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: getBorderColor(menu.type),
                          width: 1,
                        ),
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(16.0),
                        decoration: BoxDecoration(
                          color: getBackgroundColor(menu.type),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            // รูปภาพอาหาร
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                menu.img,
                                width: 90,
                                height: 90,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    width: 90,
                                    height: 90,
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade300,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const Icon(
                                      Icons.image_not_supported,
                                      size: 40,
                                      color: Colors.grey,
                                    ),
                                  );
                                },
                                loadingBuilder: (context, child, loadingProgress) {
                                  if (loadingProgress == null) return child;
                                  return Container(
                                    width: 90,
                                    height: 90,
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade200,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const Center(
                                      child: CircularProgressIndicator(strokeWidth: 2),
                                    ),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(width: 16),
                            // ข้อมูลอาหาร
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    menu.name,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: getBorderColor(menu.type),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      menu.type,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    menu.component,
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.grey.shade700,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    '฿${menu.price.toStringAsFixed(0)}',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green.shade600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // ปุ่มเพิ่ม/ลด จำนวน
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(25),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.2),
                                    spreadRadius: 1,
                                    blurRadius: 3,
                                    offset: const Offset(0, 1),
                                  ),
                                ],
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      borderRadius: const BorderRadius.only(
                                        topLeft: Radius.circular(25),
                                        topRight: Radius.circular(25),
                                      ),
                                      onTap: () => addQty(menu.name),
                                      child: Container(
                                        padding: const EdgeInsets.all(8),
                                        child: Icon(
                                          Icons.add,
                                          color: Colors.green.shade600,
                                          size: 20,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 4,
                                    ),
                                    child: Text(
                                      '${getQty(menu.name)}',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ),
                                  Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      borderRadius: const BorderRadius.only(
                                        bottomLeft: Radius.circular(25),
                                        bottomRight: Radius.circular(25),
                                      ),
                                      onTap: () => subQty(menu.name),
                                      child: Container(
                                        padding: const EdgeInsets.all(8),
                                        child: Icon(
                                          Icons.remove,
                                          color: Colors.red.shade600,
                                          size: 20,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    )).toList(),
              ),
            ),
          ),
          
          // ปุ่มเพิ่มข้อมูล
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddForm()),
              );
            },
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.blue.shade600,
                borderRadius: BorderRadius.circular(50),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.3),
                    spreadRadius: 3,
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: const Icon(
                Icons.add,
                color: Colors.white,
                size: 40,
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}