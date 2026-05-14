import 'package:flutter/material.dart';
import '../widgets/modern_card.dart';
import '../theme/app_theme.dart';

class TipsScreen extends StatelessWidget {
  const TipsScreen({super.key});

  final List<Map<String, dynamic>> _tips = const [
    {
      'title': 'Use Lâmpadas LED',
      'desc': 'Consomem até 80% menos que as incandescentes.',
      'icon': Icons.lightbulb_rounded,
      'color': Colors.amber,
      'savings': 'R\$ 15/mês',
    },
    {
      'title': 'Chuveiro Elétrico',
      'desc': 'Evite banhos longos nos horários de pico (18h-21h).',
      'icon': Icons.shower_rounded,
      'color': Colors.blue,
      'savings': 'R\$ 45/mês',
    },
    {
      'title': 'Ar-condicionado',
      'desc': 'Mantenha em 23°C para equilíbrio entre conforto e economia.',
      'icon': Icons.ac_unit_rounded,
      'color': Colors.cyan,
      'savings': 'R\$ 30/mês',
    },
    {
      'title': 'Modo Stand-by',
      'desc': 'Retire da tomada aparelhos que não estão em uso.',
      'icon': Icons.power_off_rounded,
      'color': Colors.redAccent,
      'savings': 'R\$ 10/mês',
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
                    'Dicas Recomendadas',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _tips.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      final tip = _tips[index];
                      return _buildTipCard(context, tip);
                    },
                  ),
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
            'Dicas de Ouro',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: AppTheme.tealDetails,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Pequenas mudanças, grandes economias.',
            style: TextStyle(color: Colors.grey, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildTipCard(BuildContext context, Map<String, dynamic> tip) {
    return ModernCard(
      padding: const EdgeInsets.all(20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: (tip['color'] as Color).withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(tip['icon'], color: tip['color']),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tip['title'],
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  tip['desc'],
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryGreen.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'Economia: ${tip['savings']}',
                    style: const TextStyle(
                      color: AppTheme.primaryGreen,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
