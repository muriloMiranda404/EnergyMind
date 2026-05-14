import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/energy_provider.dart';
import '../widgets/modern_card.dart';
import '../widgets/premium_slider.dart';
import '../theme/app_theme.dart';

class ScenariosScreen extends StatefulWidget {
  const ScenariosScreen({super.key});

  @override
  State<ScenariosScreen> createState() => _ScenariosScreenState();
}

class _ScenariosScreenState extends State<ScenariosScreen> {
  double _simulationConsumption = 450.0;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<EnergyProvider>(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(context),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSimulationControl(context),
                  const SizedBox(height: 32),
                  const Text(
                    'Resultado da Simulação',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  _buildComparisonCards(context, provider),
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
        color: AppTheme.tealDetails.withOpacity(0.05),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Simulador',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: AppTheme.tealDetails,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Compare cenários e planeje sua economia.',
            style: TextStyle(color: Colors.grey, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildSimulationControl(BuildContext context) {
    return ModernCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Ajuste o Consumo Mensal',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          PremiumSlider(
            label: 'Consumo Simulado',
            value: _simulationConsumption,
            min: 50,
            max: 1000,
            unit: 'kWh',
            onChanged: (val) => setState(() => _simulationConsumption = val),
          ),
        ],
      ),
    );
  }

  Widget _buildComparisonCards(BuildContext context, EnergyProvider provider) {
    final currentCost = _simulationConsumption * 0.92; // Usando tarifa padrão
    final optimizedCost =
        _simulationConsumption * 0.75; // Simulação de otimização
    final savings = currentCost - optimizedCost;

    return Column(
      children: [
        _buildComparisonItem(
          context,
          'Cenário Atual',
          'R\$ ${currentCost.toStringAsFixed(2)}',
          Colors.orange,
          'Sem otimização',
        ),
        const SizedBox(height: 16),
        _buildComparisonItem(
          context,
          'Cenário Otimizado',
          'R\$ ${optimizedCost.toStringAsFixed(2)}',
          AppTheme.primaryGreen,
          'Com EnergyMind',
        ),
        const SizedBox(height: 32),
        ModernCard(
          color: AppTheme.primaryGreen,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Economia Potencial',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  Text(
                    'Total p/ Mês',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Text(
                'R\$ ${savings.toStringAsFixed(2)}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildComparisonItem(
    BuildContext context,
    String title,
    String value,
    Color color,
    String subtitle,
  ) {
    return ModernCard(
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                subtitle,
                style: TextStyle(color: Colors.grey[500], fontSize: 12),
              ),
            ],
          ),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
