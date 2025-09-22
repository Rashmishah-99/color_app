import 'package:color_app/controllers/counter_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CounterScreen extends StatelessWidget {
  CounterScreen({super.key});
  CounterController controller = Get.put(CounterController());
  List colors = [Colors.red, Colors.yellow, Colors.green, Colors.blue];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          for (int i = 0; i < 4; i++)
            Obx(
              () => Container(
                height: MediaQuery.of(context).size.height * 0.2,
                color: colors[(controller.count.value + i) % colors.length],
              ),
            ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    controller.increment();
                  },
                  child: Icon(Icons.arrow_upward, size: 50),
                ),
                ElevatedButton(
                  onPressed: () {
                    controller.decrement();
                  },
                  child: Icon(Icons.arrow_downward, size: 50),
                ),
                ElevatedButton(
                  onPressed: () {
                    controller.rest();
                  },
                  child: Icon(Icons.reset_tv, size: 50),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
