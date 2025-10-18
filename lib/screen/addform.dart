import 'package:flutter/material.dart';
import '../models/foodmenu.dart';
import '../main.dart';

class AddForm extends StatefulWidget {
  const AddForm({super.key});

  @override
  State<AddForm> createState() => _AddFormState();
}

class _AddFormState extends State<AddForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  
  // ตัวแปรสำหรับเก็บค่า State
  String _name = '';
  String _component = '';
  String _price = '';
  String _imageUrl = '';
  FoodType? _foodType;
  FoodPic? _foodpic;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'เพิ่มข้อมูล',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'เพิ่มข้อมูล',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          backgroundColor: Colors.blue.shade600,
          elevation: 0,
        ),
        body: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // ชื่ออาหาร
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'ชื่ออาหาร',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.restaurant),
                    ),
                    style: const TextStyle(fontSize: 20),
                    maxLength: 50,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'กรุณากรอกชื่ออาหาร';
                      }
                      return null;
                    },
                    onSaved: (value) {
                      _name = value!;
                    },
                  ),
                  // URL รูปภาพ
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'URL รูปภาพ',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.link),
                      hintText: 'https://example.com/image.jpg',
                    ),
                    style: const TextStyle(fontSize: 20),
                    maxLines: 2,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'กรุณาใส่ URL รูปภาพ';
                      }
                      if (!Uri.tryParse(value)!.hasAbsolutePath) {
                        return 'กรุณาใส่ URL ที่ถูกต้อง';
                      }
                      return null;
                    },
                    onSaved: (value) {
                      _imageUrl = value!;
                    },
                  ),
                  const SizedBox(height: 16),
                  
                  // ส่วนประกอบสำคัญ
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'ส่วนประกอบสำคัญ',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.list),
                    ),
                    style: const TextStyle(fontSize: 20),
                    maxLength: 100,
                    maxLines: 3,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'กรุณากรอกส่วนประกอบสำคัญ';
                      }
                      return null;
                    },
                    onSaved: (value) {
                      _component = value!;
                    },
                  ),
                  const SizedBox(height: 16),
                  
                  // ราคา
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'ราคา (บาท)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.attach_money),
                    ),
                    style: const TextStyle(fontSize: 20),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'กรุณากรอกราคา';
                      }
                      if (double.tryParse(value) == null) {
                        return 'กรุณากรอกราคาที่ถูกต้อง';
                      }
                      return null;
                    },
                    onSaved: (value) {
                      _price = value!;
                    },
                  ),
                  const SizedBox(height: 16),
                  
                  // ประเภทอาหาร (Dropdown)
                  DropdownButtonFormField<FoodType>(
                    value: _foodType,
                    decoration: const InputDecoration(
                      labelText: 'ประเภทอาหาร',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.category),
                    ),
                    items: FoodType.values.map((FoodType type) {
                      return DropdownMenuItem<FoodType>(
                        value: type,
                        child: Text(type.type),
                      );
                    }).toList(),
                    onChanged: (FoodType? value) {
                      setState(() {
                        _foodType = value;
                      });
                    },
                    validator: (value) {
                      if (value == null) {
                        return 'กรุณาเลือกประเภทอาหาร';
                      }
                      return null;
                    },
                    onSaved: (value) {
                      _foodType = value;
                    },
                  ),
                  const SizedBox(height: 16),
                  
                  // เลือกอิโมจิอาหาร (Dropdown) 
                  DropdownButtonFormField<FoodPic>(
                    value: _foodpic,
                    decoration: const InputDecoration(
                      labelText: 'เลือกอิโมจิอาหาร',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.emoji_emotions),
                    ),
                    items: FoodPic.values.map((FoodPic pic) {
                      return DropdownMenuItem<FoodPic>(
                        value: pic,
                        child: Row(
                          children: [
                            Text(pic.namefood),
                            const SizedBox(width: 10),
                            // แสดงอิโมจิ
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade50,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: Colors.grey.shade300,
                                  width: 1,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  pic.image,
                                  style: const TextStyle(fontSize: 24),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                    onChanged: (FoodPic? value) {
                      setState(() {
                        _foodpic = value;
                      });
                    },
                    onSaved: (value) {
                      _foodpic = value;
                    },
                  ),
                  const SizedBox(height: 20),
                  
                  // ปุ่มบันทึก
                  FilledButton(
                    onPressed: () {
                      if (_formKey.currentState != null && 
                          _formKey.currentState!.validate()) {
                        // บันทึก State
                        _formKey.currentState!.save();
                        
                        // เพิ่มข้อมูลลงใน List emp
                        emp.add(FoodMenu(
                          name: _name,
                          type: _foodType!.type,
                          component: _component,
                          price: double.parse(_price),
                          img: _imageUrl, // ใช้ URL ที่ผู้ใช้ใส่
                          foodpic: _foodpic, // บันทึกอิโมจิที่เลือก
                        ));
                        
                        // ล้าง State ออกจากฟอร์ม
                        _formKey.currentState!.reset();
                        setState(() {
                          _foodType = null;
                          _foodpic = null;
                          _name = '';
                          _component = '';
                          _price = '';
                          _imageUrl = '';
                        });
                        
                        // แสดงข้อความแจ้งเตือน
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('บันทึกข้อมูลเรียบร้อยแล้ว'),
                            backgroundColor: Colors.green,
                          ),
                        );
                        
                        // กลับไปหน้าแสดงข้อมูล
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (context) => const MyApp(),
                          ),
                        );
                      }
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text(
                      'บันทึกข้อมูล',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // แสดงจำนวนข้อมูลปัจจุบัน
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        'จำนวนข้อมูลปัจจุบัน: ${emp.length} รายการ',
                        style: const TextStyle(fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}