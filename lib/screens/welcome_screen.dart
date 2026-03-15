import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../common/Tcolor.dart';
import '../widgets/round_button.dart';
import 'on_board_screen.dart';
import 'sign_in_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xffffffff),
      body: Stack(
        children: [
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color.fromARGB(255, 198, 174, 40).withOpacity(0.1),
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // const SizedBox(height: 20),

                  // 2. Main Visual Identity
                  Image.asset("assets/images/main_logo.png", width: 200),
                  const SizedBox(height: 10),
                  Text(
                    "SolarFusion AI",
                    style: TextStyle(
                      color: TColor.primaryText,
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 40),

                  _buildFeatureItem(
                    Icons.bolt,
                    "Consumption Analysis",
                    "Track and optimize your home's power usage in real-time.",
                  ),
                  const SizedBox(height: 25),
                  _buildFeatureItem(
                    Icons.bar_chart_rounded,
                    "Panel Statistics",
                    "Monitor solar yield and efficiency based on your roof area.",
                  ),
                  const SizedBox(height: 25),
                  _buildFeatureItem(
                    Icons.account_balance_wallet_rounded,
                    "ROI Calculator",
                    "See exactly how much you save on energy bills every month.",
                  ),

                  const Spacer(),

                  RoundButton(
                    title: "Get Started",
                    onTap: () => Get.to(() => OnBoardScreen()),
                  ),
                  const SizedBox(height: 15),

                  GestureDetector(
                    onTap: () => Get.to(() => const SignInScreen()),
                    child: RichText(
                      text: TextSpan(
                        style: TextStyle(
                          color: TColor.secondaryText,
                          fontSize: 15,
                        ),
                        children: [
                          const TextSpan(text: "Already a member? "),
                          TextSpan(
                            text: "Sign In",
                            style: TextStyle(
                              color: TColor.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // UX Helper: Feature Item with Icon and Subtext
  Widget _buildFeatureItem(IconData icon, String title, String subTitle) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: TColor.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: TColor.primary, size: 28),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: TColor.primaryText,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subTitle,
                style: TextStyle(
                  color: TColor.secondaryText,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
