import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tugas1/controller.dart';

class soal3 extends StatelessWidget {
  const soal3({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(soalcontroller());
    return Scaffold(
      appBar: AppBar(
        title: Text("Soal 3"),
      ),
      body: Column(
        children: [
          Text("Ibu memiliki 60 kue. Kue-kue tersebut ingin dibagikan kepada 5 orang anak secara merata. Berapa banyak kue yang diterima setiap anak?",
            style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 25
            ),),
          TextField(
            controller: controller.tamb6,
            decoration: InputDecoration(
                hint: Text("Kue yang dimiliki Ibu")
            ),
          ),
          TextField(
            controller: controller.tamb7,
            decoration: InputDecoration(
                hint: Text("Jumlah anak yang diberikan")
            ),
          ),
          ElevatedButton(onPressed: () {
            controller.tambah3();
          }, child: Text("Hitung")),
          Obx(() => Text("Total banyak kue yang diterima: ${controller.hasil3.value}"))
        ],
      ),
    );
  }
}
