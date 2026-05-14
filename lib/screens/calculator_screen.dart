import 'package:flutter/material.dart';
import '../data/appliance_data.dart';
import '../widgets/modern_card.dart';
import '../widgets/premium_slider.dart';
import '../widgets/fade_in.dart';
import '../theme/app_theme.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final TextEditingController _applianceController = TextEditingController();
  double _hours = 4.0;
  Map<String, dynamic>? _result;

  void _calculate() {
    final applianceInput = _applianceController.text.toLowerCase().trim();

    if (applianceInput.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, informe o nome do aparelho.')),
      );
      return;
    }

    double? power = ApplianceData.appliancePower[applianceInput];

    if (power == null) {
      for (var entry in ApplianceData.appliancePower.entries) {
        if (applianceInput.contains(entry.key) ||
            entry.key.contains(applianceInput)) {
          power = entry.value;
          break;
        }
      }
    }

    power ??= 0.5; // Default 500W

    final consumption = power * _hours;
    final cost = consumption * ApplianceData.costPerKwh;

    setState(() {
      _result = {
        'kwh': consumption,
        'cost': cost,
        'appliance': applianceInput,
        'hours': _hours,
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(context),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  FadeIn(
                    delay: const Duration(milliseconds: 200),
                    child: ModernCard(
                      child: Column(
                        children: [
                          TextField(
                            controller: _applianceController,
                            decoration: InputDecoration(
                              labelText: 'Aparelho',
                              prefixIcon: const Icon(
                                Icons.power_rounded,
                                color: AppTheme.primaryGreen,
                              ),
                              hintText: 'Ex: Ar-condicionado, TV...',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide.none,
                              ),
                              filled: true,
                              fillColor: Theme.of(
                                context,
                              ).scaffoldBackgroundColor,
                            ),
                          ),
                          const SizedBox(height: 24),
                          PremiumSlider(
                            label: 'Horas de uso por dia',
                            value: _hours,
                            min: 1,
                            max: 24,
                            unit: 'hrs',
                            onChanged: (val) => setState(() => _hours = val),
                          ),
                          const SizedBox(height: 32),
                          ElevatedButton(
                            onPressed: _calculate,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.primaryGreen,
                              foregroundColor: Colors.white,
                              minimumSize: const Size(double.infinity, 60),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              elevation: 0,
                            ),
                            child: const Text(
                              'Calcular Consumo',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (_result != null) ...[
                    const SizedBox(height: 32),
                    FadeIn(child: _buildResultCard(context)),
                  ],
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 60, 24, 40),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primaryGreen.withOpacity(0.1),
            AppTheme.primaryGreen.withOpacity(0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Calculadora',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryGreen,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Descubra o consumo individual de cada dispositivo.',
            style: TextStyle(color: Colors.grey, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildResultCard(BuildContext context) {
    return ModernCard(
      color: AppTheme.primaryGreen,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.auto_graph_rounded, color: Colors.white),
              SizedBox(width: 12),
              Text(
                'Estimativa de Gasto',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              _buildResultItem(
                'Consumo',
                '${_result!['kwh'].toStringAsFixed(2)} kWh',
              ),
              const SizedBox(width: 24),
              _buildResultItem(
                'Custo',
                'R\$ ${_result!['cost'].toStringAsFixed(2)}',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildResultItem(String label, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 14,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
