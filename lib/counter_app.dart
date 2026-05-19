import 'package:counter_app_using_getx/counter_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/state_manager.dart';
import 'package:google_fonts/google_fonts.dart';

class Mycounter extends StatelessWidget {
  final CounterController getcount = Get.put(CounterController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color.fromARGB(255, 97, 186, 137),
              const Color.fromARGB(255, 36, 167, 66),
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Counter App",
                style: GoogleFonts.alanSans(
                  fontSize: 45,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Obx(
                  () =>
                      Text("${getcount.count}", style: TextStyle(fontSize: 35)),
                ),
              ),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.black,
                  backgroundColor: const Color.fromARGB(255, 23, 155, 76),
                ),
                onPressed: () {
                  getcount.increment();
                },
                child: Text("INCREMENT"),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  foregroundColor: const Color.fromARGB(255, 23, 155, 76),
                  backgroundColor: Colors.black,
                ),

                onPressed: () {
                  getcount.decrement();
                },
                child: Text("DECREMENT"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
