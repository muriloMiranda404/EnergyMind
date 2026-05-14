import 'package:flutter/material.dart';
import '../widgets/modern_card.dart';
import '../theme/app_theme.dart';

class TariffsScreen extends StatelessWidget {
  const TariffsScreen({super.key});

  final List<Map<String, dynamic>> _tariffs = const [
    {
      'name': 'Residencial B1',
      'price': 'R\$ 0,92 / kWh',
      'description': 'Tarifa padrão para residências urbanas.',
      'active': true,
    },
    {
      'name': 'Residencial Social',
      'price': 'R\$ 0,45 / kWh',
      'description': 'Tarifa para famílias de baixa renda.',
      'active': false,
    },
    {
      'name': 'Rural Residencial',
      'price': 'R\$ 0,68 / kWh',
      'description': 'Tarifa aplicada a propriedades rurais.',
      'active': false,
    },
  ];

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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Configuração de Tarifas',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _tariffs.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      final tariff = _tariffs[index];
                      return _buildTariffCard(context, tariff);
                    },
                  ),
                  const SizedBox(height: 32),
                  _buildCustomTariffCard(context),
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
        color: Colors.orange.withOpacity(0.05),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tarifas',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.orange,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Gerencie o custo do kWh na sua região.',
            style: TextStyle(color: Colors.grey, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildTariffCard(BuildContext context, Map<String, dynamic> tariff) {
    final isActive = tariff['active'] as bool;

    return ModernCard(
      color: isActive ? AppTheme.primaryGreen.withOpacity(0.05) : null,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tariff['name'],
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  tariff['description'],
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                ),
                const SizedBox(height: 12),
                Text(
                  tariff['price'],
                  style: const TextStyle(
                    color: AppTheme.primaryGreen,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          if (isActive)
            const Icon(
              Icons.check_circle_rounded,
              color: AppTheme.primaryGreen,
              size: 32,
            )
          else
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Ativar'),
            ),
        ],
      ),
    );
  }

  Widget _buildCustomTariffCard(BuildContext context) {
    return ModernCard(
      color: Colors.grey[200]?.withOpacity(0.5),
      child: InkWell(
        onTap: () {},
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_rounded, color: Colors.grey),
            SizedBox(width: 8),
            Text(
              'Adicionar Tarifa Personalizada',
              style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
