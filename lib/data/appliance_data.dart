import 'package:flutter/material.dart';

class ApplianceData {
  static const Map<String, double> appliancePower = {
    'tv': 0.15,
    'televisão': 0.15,
    'televisao': 0.15,
    'geladeira': 0.35,
    'refrigerador': 0.35,
    'ar-condicionado': 2.5,
    'ar condicionado': 2.5,
    'arcondicionado': 2.5,
    'micro-ondas': 1.2,
    'microondas': 1.2,
    'chuveiro': 5.5,
    'chuveiro elétrico': 5.5,
    'chuveiro eletrico': 5.5,
    'ferro de passar': 1.8,
    'ferro': 1.8,
    'lâmpada': 0.015,
    'lampada': 0.015,
    'lâmpada led': 0.009,
    'lampada led': 0.009,
    'notebook': 0.065,
    'computador': 0.4,
    'ventilador': 0.12,
    'aspirador': 1.6,
    'secador': 2.1,
    'liquidificador': 0.6,
    'torradeira': 1.4,
    'máquina de lavar': 2.2,
    'maquina de lavar': 2.2,
    'fogão elétrico': 3.5,
    'fogao eletrico': 3.5,
    'freezer': 0.45,
    'aquecedor': 2.0,
    'cafeteira': 1.0,
    'sanduicheira': 0.75,
    'panela elétrica': 1.5,
    'impressora': 0.3,
  };

  static const double costPerKwh = 0.95;

  static const Map<String, dynamic> environmentalData = {
    'co2PerKwh': 0.63,
    'waterPerKwh': 850,
    'potentialReduction': 25,
    'co2Per100Kwh': 63,
  };

  static const List<Map<String, dynamic>> environmentalImpacts = [
    {
      'title': "Aquecimento Global",
      'description':
          "O uso excessivo de energia contribui para o aumento das emissões de gases do efeito estufa, intensificando o aquecimento global.",
      'details':
          "A geração de energia elétrica, especialmente por termelétricas, libera grandes quantidades de CO₂ na atmosfera.",
      'impact': "Aumento de 1.1°C na temperatura global desde 1880",
      'color': Colors.red,
    },
    {
      'title': "Emissão de CO₂",
      'description':
          "Cada kWh consumido gera aproximadamente 0.63 kg de CO₂ na atmosfera, aumentando a poluição do ar.",
      'details':
          "No Brasil, cerca de 30% da energia vem de termelétricas que queimam combustíveis fósseis.",
      'impact': "36.3 bilhões de toneladas de CO₂ emitidas globalmente em 2021",
      'color': Colors.orange,
    },
    {
      'title': "Consumo de Água",
      'description':
          "O consumo excessivo esgota recursos naturais como água e combustíveis fósseis utilizados na geração de energia.",
      'details':
          "Usinas hidrelétricas alteram ecossistemas aquáticos e termelétricas consomem água para resfriamento.",
      'impact': "850 litros de água necessários para gerar 1 kWh",
      'color': Colors.blue,
    },
    {
      'title': "Desmatamento",
      'description':
          "Construção de hidrelétricas e extração de combustíveis fósseis causam desmatamento e perda de biodiversidade.",
      'details':
          "Grandes barragens inundam vastas áreas de floresta, destruindo habitats naturais.",
      'impact': "10.6 milhões de hectares desmatados anualmente",
      'color': Colors.green,
    },
    {
      'title': "Poluição do Ar",
      'description':
          "Termelétricas emitem não apenas CO₂, mas também óxidos de nitrogênio, enxofre e material particulado.",
      'details':
          "Estes poluentes causam chuva ácida, smog urbano e problemas respiratórios na população.",
      'impact': "7 milhões de mortes anuais por poluição do ar",
      'color': Colors.purple,
    },
    {
      'title': "Esgotamento de Recursos",
      'description':
          "O uso intensivo de combustíveis fósseis acelera o esgotamento de recursos não-renováveis.",
      'details':
          "Carvão, petróleo e gás natural levaram milhões de anos para se formar e estão sendo consumidos rapidamente.",
      'impact': "Reservas de petróleo podem se esgotar em 50 anos",
      'color': Colors.amber,
    },
  ];

  static const List<Map<String, dynamic>> energyTips = [
    {
      'id': 1,
      'icon': Icons.lightbulb_outline,
      'title': "Troque por LED",
      'description':
          "Substitua lâmpadas incandescentes por LED. Consomem até 80% menos energia e duram 25x mais tempo.",
      'savings': 80,
      'color': Colors.green,
      'category': "Iluminação",
    },
    {
      'id': 2,
      'icon': Icons.power_off,
      'title': "Desligue da Tomada",
      'description':
          "Retire aparelhos da tomada quando não estiver usando. O modo standby pode consumir até 12% da energia total.",
      'savings': 15,
      'color': Colors.blue,
      'category': "Eletrônicos",
    },
    {
      'id': 3,
      'icon': Icons.ac_unit,
      'title': "Ar-Condicionado Consciente",
      'description':
          "Use temperatura entre 23-24°C. Cada grau a menos aumenta o consumo em 8%. Limpe filtros mensalmente.",
      'savings': 30,
      'color': Colors.purple,
      'category': "Climatização",
    },
    {
      'id': 4,
      'icon': Icons.wb_sunny_outlined,
      'title': "Aproveite a Luz Natural",
      'description':
          "Abra cortinas e janelas durante o dia. Pinte paredes com cores claras para refletir mais luz.",
      'savings': 25,
      'color': Colors.orange,
      'category': "Iluminação",
    },
    {
      'id': 5,
      'icon': Icons.kitchen,
      'title': "Geladeira Eficiente",
      'description':
          "Mantenha temperatura ideal (2-8°C). Não coloque alimentos quentes dentro e verifique vedação das portas.",
      'savings': 20,
      'color': Colors.green,
      'category': "Eletrodomésticos",
    },
    {
      'id': 6,
      'icon': Icons.water_drop_outlined,
      'title': "Banhos Mais Curtos",
      'description':
          "Reduza 2 minutos no banho para economizar até 35%. Use chuveiro elétrico em temperatura morna, não quente.",
      'savings': 35,
      'color': Colors.blue,
      'category': "Aquecimento",
    },
    {
      'id': 7,
      'icon': Icons.mode_fan_off_outlined,
      'title': "Ventilação Natural",
      'description':
          "Use ventiladores de teto em vez de ar-condicionado quando possível. Consomem 98% menos energia.",
      'savings': 60,
      'color': Colors.cyan,
      'category': "Climatização",
    },
    {
      'id': 8,
      'icon': Icons.checkroom,
      'title': "Seque Roupas Naturalmente",
      'description':
          "Evite secadoras elétricas. Use varal ao sol ou em área ventilada. Seque roupas similares juntas.",
      'savings': 40,
      'color': Colors.yellow,
      'category': "Eletrodomésticos",
    },
    {
      'id': 9,
      'icon': Icons.timer_outlined,
      'title': "Use Timer e Sensores",
      'description':
          "Instale timers em aquecedores e sensores de presença em áreas pouco utilizadas.",
      'savings': 25,
      'color': Colors.indigo,
      'category': "Automação",
    },
    {
      'id': 10,
      'icon': Icons.bolt,
      'title': "Equipamentos Eficientes",
      'description':
          "Prefira eletrodomésticos com selo Procel A. Consomem até 40% menos energia que modelos antigos.",
      'savings': 40,
      'color': Colors.teal,
      'category': "Eletrodomésticos",
    },
    {
      'id': 11,
      'icon': Icons.home_outlined,
      'title': "Isolamento Térmico",
      'description':
          "Melhore o isolamento de janelas e portas. Use cortinas térmicas e vedações para manter temperatura.",
      'savings': 20,
      'color': Colors.blueGrey,
      'category': "Infraestrutura",
    },
    {
      'id': 12,
      'icon': Icons.restaurant,
      'title': "Cozinha Eficiente",
      'description':
          "Use panela de pressão, tampe panelas ao cozinhar e prefira forno elétrico apenas para grandes quantidades.",
      'savings': 30,
      'color': Colors.red,
      'category': "Cozinha",
    },
  ];

  static const Map<String, dynamic> tariffData = {
    'verde': {
      'name': "Bandeira Verde",
      'cost': 0.95,
      'description': "Condições favoráveis de geração de energia",
      'color': Colors.green,
    },
    'amarela': {
      'name': "Bandeira Amarela",
      'cost': 1.13,
      'description': "Condições menos favoráveis (+RS 0,18/100kWh)",
      'color': Colors.yellow,
    },
    'vermelha1': {
      'name': "Bandeira Vermelha - Patamar 1",
      'cost': 1.48,
      'description': "Condições mais custosas (+RS 0,53/100kWh)",
      'color': Colors.red,
    },
    'vermelha2': {
      'name': "Bandeira Vermelha - Patamar 2",
      'cost': 1.78,
      'description': "Condições muito custosas (+RS 0,83/100kWh)",
      'color': Colors.red,
    },
  };
}
