import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:project/components/button.dart';
import 'package:project/models/shoe.dart';


import 'package:provider/provider.dart';
import '../models/cart.dart';

class CartPage extends StatefulWidget {
  const CartPage({Key? key});

  @override
  _CartPageState createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  int quantity = 1; // Initialize quantity

  double calculateTotalPrice(List<Shoe> cart) {
    double total = 0.0;
    for (var shoe in cart) {
      if (shoe.price != null && double.tryParse(shoe.price) != null) {
        double price = double.parse(shoe.price);
        total += price;
      }
    }
    return total;
  }

  void incrementQuantity() {
    setState(() {
      quantity++;
    });
  }

  void Success(BuildContext context, String ReferenceId) async {
    final cart = context.read<Cart>();

    if (cart.cart.isEmpty) {
      // ถ้าตะกร้าว่าง
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: Colors.black,
          content: const Text(
            'ไม่มีสินค้า',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
            textAlign: TextAlign.center,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // ปิด AlertDialog
              },
              child: Text(
                'OK',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
          ],
        ),
      );
    } else {
      try {
        QuerySnapshot querySnapshot = await FirebaseFirestore.instance
            .collection('cart')
            .where('referenceId', isEqualTo: ReferenceId)
            .get();
        querySnapshot.docs.forEach((doc) {
          doc.reference.delete();
        });

        // เรียกใช้งาน Firebase Authentication
        final user = FirebaseAuth.instance.currentUser;
        if (user != null) {
          // ลบข้อมูลสินค้าใน Firebase Firestore
          final cartCollection = FirebaseFirestore.instance.collection('cart');
          final querySnapshot =
              await cartCollection.where('userId', isEqualTo: user.uid).get();
          for (final doc in querySnapshot.docs) {
            await doc.reference.delete();
          }

          // ลบสินค้าทั้งหมดในตะกร้า
          cart.cart.clear();

          // อัปเดตราคาทั้งหมดให้เป็น 0
          setState(() {
            var total = 0.0;
          });

          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) => AlertDialog(
              backgroundColor: Color.fromARGB(255, 7, 150, 31),
              content: const Text(
                'ซื้อสินค้าสำเร็จ!!!',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
                textAlign: TextAlign.center,
              ),
              actions: [
                IconButton(
                  onPressed: () {
                    Navigator.of(context).pop(); // ปิด AlertDialog
                  },
                  icon: Icon(Icons.done),
                  color: Colors.white,
                  iconSize: 30,
                )
              ],
            ),
          );
        }
      } catch (error) {
        print('Error deleting cart data: $error');
      }
    }
  }

  void removeFromCart(BuildContext context, String productName) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          //title: Text('ต้องการลบสินค้านี้หรือไม่!!'),
          content: Text(
            'ต้องการลบสินค้านี้หรือไม่!!?',
            style: TextStyle(color: Colors.black, fontSize: 20),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text(
                'ไม่ต้องการลบ',
                style: TextStyle(color: Colors.green),
              ),
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
            ),
            TextButton(
              child: const Text('ยืนยันการลบ', style: TextStyle(color: Color.fromARGB(255, 255, 0, 0)),),
              onPressed: () async {
                try {
                  // ใช้ชื่อสินค้า (productName) เพื่อลบเอกสารที่มีชื่อสินค้าตรงกันใน Firestore
                  QuerySnapshot querySnapshot = await FirebaseFirestore.instance
                      .collection('cart')
                      .where('name', isEqualTo: productName)
                      .get();
                  querySnapshot.docs.forEach((doc) {
                    doc.reference.delete();
                  });

                  print('Document(s) successfully deleted');

                  Navigator.of(context).pop(); // Close the dialog
                } catch (e) {
                  print('Error deleting document: $e');
                  Navigator.of(context).pop(); // Close the dialog
                }
              },
            ),
          ],
        );
      },
    );
  }

  void showDeleteSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: Color.fromARGB(255, 243, 232, 232),
        content: const Text(
          'ทำการลบสินค้าสำเร็จ!!!',
          style: TextStyle(
            color: Color.fromARGB(255, 255, 0, 0),
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
          textAlign: TextAlign.center,
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).pop(); // ปิด AlertDialog
            },
            icon: Icon(Icons.done),
            color: const Color.fromARGB(255, 255, 0, 0),
            iconSize: 30,
          ),
        ],
      ),
    );
  }
  // ในส่วน initState หรือในตอนที่คุณต้องการดึงข้อมูลตะกร้า

  @override
  Widget build(BuildContext context) {
    return Consumer<Cart>(
      builder: (context, value, child) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 40),
                child: DrawerHeader(
                  child: Image.asset(
                    'lib/images/la.png',
                    height: 200,
                    width: 200,
                    color: const Color.fromARGB(255, 0, 0, 0),
                  ),
                ),
              ),
            ),
            Text(
              'ตะกร้าของฉัน',
              style: TextStyle(fontWeight: FontWeight.w400, fontSize: 24),
            ),
            const SizedBox(height: 20),
            _mainProductList(value),
            const SizedBox(height: 20),
            _bottomInfos(value.cart),
            SizedBox(
              height: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget _bottomInfos(List<Shoe> cart) {
    double total = calculateTotalPrice(cart);

    return SizedBox(
      child: Padding(
        padding: const EdgeInsets.only(right: 25.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total :',
                  style: TextStyle(
                    color: Color.fromARGB(255, 0, 0, 0),
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                Text(
                  '\฿${total.toStringAsFixed(2)}',
                  style: TextStyle(
                    color: const Color.fromARGB(255, 255, 0, 0),
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: MyBotton2(
                text: 'ซื้อสินค้า',
                onTap: () {
                  if (cart.isEmpty) {
                    // ถ้าตะกร้าว่าง
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        backgroundColor: Color.fromARGB(255, 253, 247, 247),
                        content: const Text(
                          'กรุณาเพิ่มสินค้า!!',
                          style: TextStyle(
                            color: Color.fromARGB(255, 255, 0, 0),
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            child: Text(
                              'OK',
                              style: TextStyle(
                                color: const Color.fromARGB(255, 255, 1, 1),
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  } else {
                    Success(
                        context,
                        cart[0]
                            .referenceId); // ใช้ referenceId จากอันแรกในตะกร้า
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _mainProductList(Cart value) {
    return SizedBox(
      width: 300,
      height: 250,
      child: SingleChildScrollView(
        child: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance.collection("cart").snapshots(),
          builder:
              (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
            if (snapshot.hasData) {
              final snap = snapshot.data!.docs;
              return ListView.builder(
                shrinkWrap: true,
                physics: BouncingScrollPhysics(),
                scrollDirection: Axis.vertical,
                itemCount: snap.length,
                itemBuilder: ((context, index) {
                  final shoe = snap[index]; // เก็บข้อมูลรอบ loop
                  final quantity =
                      shoe.get('quantity'); // ดึงค่าจำนวนสินค้าจาก Firestore

                  return Container(
                    height: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    margin: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      children: [
                        // รูปภาพ
                        Container(
                          padding: const EdgeInsets.all(8),
                          child: Image.asset(shoe.get('imagePath')),
                        ),
                        // ข้อมูล
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                shoe.get('name'),
                                style: TextStyle(
                                  fontWeight: FontWeight.w300,
                                  fontSize: 15,
                                ),
                              ),
                              Text(
                                '\฿ ${shoe.get('price')}',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                  color: Colors.green,
                                ),
                              ),
                              // เพิ่มข้อมูลอื่น ๆ ตามต้องการ
                              Row(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      String productName =
                                          shoe.get('name'); // รับชื่อสินค้า
                                      removeFromCart(context,
                                          productName); // เรียกใช้งานฟังก์ชันลบสินค้า
                                    },
                                    child: Container(
                                      width: 30,
                                      height: 30,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: Colors.grey[300],
                                      ),
                                      child: const Center(
                                        child: Icon(
                                          Icons.remove,
                                          size: 15,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10),
                                    child: Text(
                                      ' $quantity', // แสดงจำนวนสินค้าจาก Firestore
                                      style: TextStyle(color: Colors.black),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              );
            } else {
              return const SizedBox();
            }
          },
        ),
      ),
    );
  }
}
