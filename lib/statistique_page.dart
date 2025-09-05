import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/delayed_animation.dart';

// Couleurs constantes pour l'application
const Color d_green = Color(0xFF00A651);
const Color d_blue = Color.fromARGB(255, 59, 194, 138);

class StatistiquePage extends StatefulWidget {
  StatistiquePage({Key? key}) : super(key: key);

  @override
  _StatistiquePageState createState() => _StatistiquePageState();
}

class _StatistiquePageState extends State<StatistiquePage> {
  String selectedPeriod = '2024';
  String selectedType = 'Toutes';
  
  // Liste des données pour chaque groupe de barres dans le graphique
  final List<BarChartGroupData> data = [
    BarChartGroupData(
      x: 1, // Mois représenté sur l'axe des x
      barRods: [
        BarChartRodData(
          toY: 12, // Nombre de permissions
          color: d_green,
          width: 16,
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    ),
    BarChartGroupData(
      x: 2,
      barRods: [
        BarChartRodData(
          toY: 8,
          color: d_green,
          width: 16,
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    ),
    BarChartGroupData(
      x: 3,
      barRods: [
        BarChartRodData(
          toY: 15,
          color: d_green,
          width: 16,
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    ),
    BarChartGroupData(
      x: 4,
      barRods: [
        BarChartRodData(
          toY: 6,
          color: d_green,
          width: 16,
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    ),
    BarChartGroupData(
      x: 5,
      barRods: [
        BarChartRodData(
          toY: 20,
          color: d_green,
          width: 16,
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    ),
    BarChartGroupData(
      x: 6,
      barRods: [
        BarChartRodData(
          toY: 18,
          color: d_green,
          width: 16,
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    ),
  ];
  
  final List<Map<String, dynamic>> statisticsCards = [
    {
      'title': 'Total Permissions',
      'value': '79',
      'icon': Icons.assignment,
      'color': d_green,
      'subtitle': 'Cette année'
    },
    {
      'title': 'En Attente',
      'value': '5',
      'icon': Icons.pending,
      'color': Colors.orange,
      'subtitle': 'À traiter'
    },
    {
      'title': 'Approuvées',
      'value': '68',
      'icon': Icons.check_circle,
      'color': Colors.green,
      'subtitle': 'Validées'
    },
    {
      'title': 'Rejetées',
      'value': '6',
      'icon': Icons.cancel,
      'color': Colors.red,
      'subtitle': 'Non approuvées'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: d_blue,
        centerTitle: true,
        title: Image.asset(
          'images/E de permission 7 v2.png',
          height: 40,
        ),
      ),
      body: Container(
        color: d_blue,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Section de profil avec animation
                DelayedAnimation(
                  animationDelay: 500,
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: d_green,
                        radius: 30,
                        child: Icon(
                          Icons.analytics,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                      SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Statistiques",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Analysez vos permissions",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 30),
                // Expanded Container pour s'étendre jusqu'en bas
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Section Statistics Page Title
                          DelayedAnimation(
                            animationDelay: 1000,
                            child: Row(
                              children: [
                                Icon(
                                  Icons.bar_chart,
                                  color: Colors.black,
                                  size: 30,
                                ),
                                SizedBox(width: 10),
                                Text(
                                  "Tableau de Bord",
                                  style: TextStyle(
                                    fontSize: 22,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 20),
                          
                          // Formulaire de filtres
                          DelayedAnimation(
                            animationDelay: 1500,
                            child: Container(
                              padding: EdgeInsets.all(15),
                              decoration: BoxDecoration(
                                color: d_green.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Filtres d'analyse",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                  ),
                                  SizedBox(height: 15),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Période",
                                              style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black87,
                                              ),
                                            ),
                                            SizedBox(height: 5),
                                            DropdownButtonFormField<String>(
                                              value: selectedPeriod,
                                              decoration: InputDecoration(
                                                border: OutlineInputBorder(
                                                  borderRadius: BorderRadius.circular(10),
                                                  borderSide: BorderSide(color: d_green),
                                                ),
                                                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                              ),
                                              items: ['2024', '2023', '2022'].map((String value) {
                                                return DropdownMenuItem<String>(
                                                  value: value,
                                                  child: Text(value),
                                                );
                                              }).toList(),
                                              onChanged: (String? newValue) {
                                                setState(() {
                                                  selectedPeriod = newValue!;
                                                });
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: 15),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Type",
                                              style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black87,
                                              ),
                                            ),
                                            SizedBox(height: 5),
                                            DropdownButtonFormField<String>(
                                              value: selectedType,
                                              decoration: InputDecoration(
                                                border: OutlineInputBorder(
                                                  borderRadius: BorderRadius.circular(10),
                                                  borderSide: BorderSide(color: d_green),
                                                ),
                                                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                              ),
                                              items: ['Toutes', 'Congés', 'Maladie', 'Personnel'].map((String value) {
                                                return DropdownMenuItem<String>(
                                                  value: value,
                                                  child: Text(value),
                                                );
                                              }).toList(),
                                              onChanged: (String? newValue) {
                                                setState(() {
                                                  selectedType = newValue!;
                                                });
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 20),
                          
                          // Cartes de statistiques
                          DelayedAnimation(
                            animationDelay: 2000,
                            child: GridView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                                childAspectRatio: 1.2,
                              ),
                              itemCount: statisticsCards.length,
                              itemBuilder: (context, index) {
                                final card = statisticsCards[index];
                                return _buildStatCard(
                                  card['icon'],
                                  card['title'],
                                  card['value'],
                                  card['subtitle'],
                                  card['color'],
                                );
                              },
                            ),
                          ),
                          SizedBox(height: 20),
                          
                          // Graphique
                          DelayedAnimation(
                            animationDelay: 2500,
                            child: Container(
                              padding: EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade50,
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(color: Colors.grey.shade200),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Évolution mensuelle - $selectedPeriod",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                  ),
                                  SizedBox(height: 20),
                                  Container(
                                    height: 200,
                                    child: BarChart(
                                      BarChartData(
                                        alignment: BarChartAlignment.spaceAround,
                                        maxY: 25,
                                        barGroups: data,
                                        titlesData: FlTitlesData(
                                          leftTitles: AxisTitles(
                                            sideTitles: SideTitles(
                                              showTitles: true,
                                              interval: 5,
                                              reservedSize: 40,
                                              getTitlesWidget: (value, _) {
                                                return Text(
                                                  value.toInt().toString(),
                                                  style: const TextStyle(
                                                    color: Colors.black54,
                                                    fontSize: 12,
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                          bottomTitles: AxisTitles(
                                            sideTitles: SideTitles(
                                              showTitles: true,
                                              reservedSize: 40,
                                              getTitlesWidget: (value, _) {
                                                const months = ['Jan', 'Fév', 'Mar', 'Avr', 'Mai', 'Jun'];
                                                if (value.toInt() > 0 && value.toInt() <= months.length) {
                                                  return Text(
                                                    months[value.toInt() - 1],
                                                    style: const TextStyle(
                                                      color: Colors.black54,
                                                      fontSize: 12,
                                                    ),
                                                  );
                                                }
                                                return Text('');
                                              },
                                            ),
                                          ),
                                          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                        ),
                                        borderData: FlBorderData(show: false),
                                        gridData: FlGridData(
                                          show: true,
                                          drawVerticalLine: false,
                                          horizontalInterval: 5,
                                          getDrawingHorizontalLine: (value) {
                                            return FlLine(
                                              color: Colors.grey.shade300,
                                              strokeWidth: 1,
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 20),
                          
                          // Section Options supplementaires
                          DelayedAnimation(
                            animationDelay: 3000,
                            child: Text(
                              "Options supplementaires",
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                          
                          // Cartes d'options
                          DelayedAnimation(
                            animationDelay: 3500,
                            child: Row(
                              children: [
                                Expanded(
                                  child: _buildFeatureCard(
                                    Icons.file_download,
                                    "Exporter",
                                    "Télécharger les données",
                                    context,
                                  ),
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: _buildFeatureCard(
                                    Icons.refresh,
                                    "Actualiser",
                                    "Mettre à jour",
                                    context,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  
  // Widget pour construire chaque carte de statistique
  Widget _buildStatCard(IconData icon, String title, String value, String subtitle, Color color) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(
                icon,
                color: color,
                size: 30,
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 24,
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
  
  // Widget pour construire chaque carte de fonctionnalité
  Widget _buildFeatureCard(IconData icon, String title, String subtitle, BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: d_green.withOpacity(0.2),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: d_green,
            size: 30,
          ),
          SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(
              fontSize: 14,
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 10,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}
