import 'package:flutter/material.dart';

class EnergyColors extends ThemeExtension<EnergyColors> {
  final Color solar;
  final Color battery;
  final Color grid;
  final Color ev;
  final Color co2;

  const EnergyColors({
    required this.solar,
    required this.battery,
    required this.grid,
    required this.ev,
    required this.co2,
  });

  @override
  EnergyColors copyWith({
    Color? solar,
    Color? battery,
    Color? grid,
    Color? ev,
    Color? co2,
  }) {
    return EnergyColors(
      solar: solar ?? this.solar,
      battery: battery ?? this.battery,
      grid: grid ?? this.grid,
      ev: ev ?? this.ev,
      co2: co2 ?? this.co2,
    );
  }

  @override
  EnergyColors lerp(ThemeExtension<EnergyColors>? other, double t) {
    if (other is! EnergyColors) return this;
    return EnergyColors(
      solar: Color.lerp(solar, other.solar, t)!,
      battery: Color.lerp(battery, other.battery, t)!,
      grid: Color.lerp(grid, other.grid, t)!,
      ev: Color.lerp(ev, other.ev, t)!,
      co2: Color.lerp(co2, other.co2, t)!,
    );
  }

  static const light = EnergyColors(
    solar: Color(0xFFD97706),   // Deep amber
    battery: Color(0xFF0284C7), // Strong blue
    grid: Color(0xFF16A34A),    // Solid green
    ev: Color(0xFF7C3AED),      // Purple — distinct from grid
    co2: Color(0xFF0891B2),     // Cyan/teal
  );

  static const dark = EnergyColors(
    solar: Color(0xFFFBBF24),   // Bright yellow
    battery: Color(0xFF38BDF8), // Sky blue
    grid: Color(0xFF4ADE80),    // Mint green
    ev: Color(0xFFA78BFA),      // Soft violet
    co2: Color(0xFF2DD4BF),     // Teal
  );
}