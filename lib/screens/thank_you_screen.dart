import 'package:flutter/material.dart';
import 'package:get/get.dart';


class ThankYouScreen extends StatelessWidget {
  const ThankYouScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.sizeOf(context);
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.fromLTRB(15, 20, 15, 0),
      width: media.width,
      decoration: BoxDecoration(
        color: colorScheme.surface, // Dynamic surface color
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
                    const SizedBox(height: 15),

           Text(
            "Thank You!",
            style: TextStyle(
              color: colorScheme.primary, // Using primary for emphasis
              fontSize: 25,
              fontWeight: FontWeight.w700,
            ),
          ),
                              const SizedBox(height: 5),

          Image.asset(
            "assets/images/thank_you.png",
            width: media.width * 0.7,
          ),
         
         
          const SizedBox(height: 20),
          Text(
            "Your request has been sent to our engineers, \n an Email has been sent to you with all the details",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: colorScheme.onSurface.withOpacity(0.8), 
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 35),
          ElevatedButton(
            child: Text("Continue", style: TextStyle(fontWeight: FontWeight.w600),),
            onPressed: () {
              Get.back();
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}