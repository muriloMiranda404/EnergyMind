import 'package:flutter/material.dart';

class EnergyProvider with ChangeNotifier {
  double _currentConsumption = 450.0; // kWh
  final double _optimizedConsumption = 320.0; // kWh
  final double _monthlySavings = 125.50; // R$
  final double _co2Reduction = 15.2; // kg
  
  double get currentConsumption => _currentConsumption;
  double get optimizedConsumption => _optimizedConsumption;
  double get monthlySavings => _monthlySavings;
  double get co2Reduction => _co2Reduction;
  
  double get efficiencyPercentage => (_optimizedConsumption / _currentConsumption) * 100;

  void updateConsumption(double newValue) {
    _currentConsumption = newValue;
    notifyListeners();
  }

  // Simular dados para o gráfico
  List<double> get weeklyConsumption => [42.0, 38.5, 45.0, 30.0, 52.0, 48.0, 44.0];
}
