import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tugas1/controller.dart';

class Soal1 extends StatelessWidget {
  const Soal1({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(soalcontroller());
    return Scaffold(
      appBar: AppBar(
        title: Text("Soal 1"),
      ),
      body: Column(
        children: [
          Text("Siti memiliki 45 kelereng. Dia memberikan 12 kelereng kepada adiknya. Setelah itu, dia mendapatkan 18 kelereng lagi dari temannya. Berapa jumlah kelereng Siti sekarang?",
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 25
              )),
          TextField(
            controller: controller.tamb1,
            decoration: InputDecoration(
                hint: Text("Kelereng Siti")
            ),
          ),
          TextField(
            controller: controller.tamb2,
            decoration: InputDecoration(
                hint: Text("Pemberian Adik Siti")
            ),
          ),
          TextField(
            controller: controller.tamb3,
            decoration: InputDecoration(
                hint: Text("Pemberian Teman Siti")
            ),
          ),
          ElevatedButton(onPressed: () {
            controller.tambah1();
          }, child: Text("Hitung")),
          Obx(() => Text("Total Kelereng Siti: ${controller.hasil.value}"))
        ],
      ),
    );
  }
}
