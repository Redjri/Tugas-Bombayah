import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tugas1/controller.dart';

class soal2 extends StatelessWidget {
  const soal2({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(soalcontroller());
    return Scaffold(
      appBar: AppBar(
        title: Text("Soal 2"),
      ),
      body: Column(
        children: [
          Text("Sebuah toko menjual 8 bungkus permen. Setiap bungkus berisi 12 permen. Berapa jumlah total permen yang dijual?",
            style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 25
            ),),
          TextField(
            controller: controller.tamb4,
            decoration: InputDecoration(
                hint: Text("Bungkus Permen")
            ),
          ),
          TextField(
            controller: controller.tamb5,
            decoration: InputDecoration(
                hint: Text("Setiap bungkus berisi")
            ),
          ),
          ElevatedButton(onPressed: () {
            controller.tambah2();
          }, child: Text("Hitung")),
          Obx(() => Text("Total permen: ${controller.hasil2.value}"))
        ],
      ),
    );
  }
}
