import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const Color d_green = Color(0xFF00A651);

class NotificationPage extends StatefulWidget {
  @override
  _NotificationPageState createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  // Liste de toutes les notifications
  final List<NotificationTile> allNotifications = const [
    NotificationTile(
      title: "Demande en cours",
      subtitle: "Votre demande de congé est en cours de traitement",
      icon: Icons.hourglass_top,
      time: "Il y a 2 heures",
    ),
    NotificationTile(
      title: "Demande en attente",
      subtitle: "Votre demande de permission est en attente de validation",
      icon: Icons.pending,
      time: "Il y a 3 heures",
    ),
    NotificationTile(
      title: "Demande accordée",
      subtitle: "Votre demande de télétravail a été accordée",
      icon: Icons.check_circle,
      time: "Il y a 1 jour",
    ),
    NotificationTile(
      title: "Demande refusée",
      subtitle: "Votre demande de congé a été refusée",
      icon: Icons.cancel,
      time: "Il y a 2 jours",
    ),
    NotificationTile(
      title: "Demande en cours",
      subtitle: "Votre demande de sortie anticipée est en cours de traitement",
      icon: Icons.hourglass_top,
      time: "Il y a 5 heures",
    ),
    NotificationTile(
      title: "Demande en attente",
      subtitle: "Votre demande de remboursement est en attente de validation",
      icon: Icons.pending,
      time: "Il y a 6 heures",
    ),
    NotificationTile(
      title: "Demande accordée",
      subtitle: "Votre demande de congé parental a été accordée",
      icon: Icons.check_circle,
      time: "Il y a 2 jours",
    ),
    NotificationTile(
      title: "Demande refusée",
      subtitle: "Votre demande d'absence a été refusée",
      icon: Icons.cancel,
      time: "Il y a 3 jours",
    ),
    NotificationTile(
      title: "Demande en cours",
      subtitle:
          "Votre demande de changement d'horaire est en cours de traitement",
      icon: Icons.hourglass_top,
      time: "Il y a 4 heures",
    ),
    NotificationTile(
      title: "Demande en attente",
      subtitle: "Votre demande de congé maladie est en attente de validation",
      icon: Icons.pending,
      time: "Il y a 7 heures",
    ),
    NotificationTile(
      title: "Demande accordée",
      subtitle: "Votre demande de report de réunion a été accordée",
      icon: Icons.check_circle,
      time: "Il y a 3 jours",
    ),
    NotificationTile(
      title: "Demande refusée",
      subtitle: "Votre demande de télétravail a été refusée",
      icon: Icons.cancel,
      time: "Il y a 4 jours",
    ),
  ];

  // Liste des notifications filtrées selon la recherche
  List<NotificationTile> filteredNotifications = [];

  @override
  void initState() {
    super.initState();
    filteredNotifications =
        allNotifications; // Par défaut, afficher toutes les notifications
  }

  void filterNotifications(String query) {
    final filtered = allNotifications.where((notification) {
      final titleLower = notification.title.toLowerCase();
      final subtitleLower = notification.subtitle.toLowerCase();
      final searchLower = query.toLowerCase();

      return titleLower.contains(searchLower) ||
          subtitleLower.contains(searchLower);
    }).toList();

    setState(() {
      filteredNotifications = filtered;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white.withOpacity(0),
        title: Text(
          "Notifications",
          style: GoogleFonts.poppins(
            color: d_green,
            fontSize: 25,
            fontWeight: FontWeight.w700,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: d_green),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
            child: TextField(
              onChanged: (query) => filterNotifications(query),
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: "Rechercher une notification par statut",
                contentPadding: const EdgeInsets.all(16.0),
                fillColor: Colors.black12,
                filled: true,
                border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(16.0),
              children: filteredNotifications,
            ),
          ),
        ],
      ),
    );
  }
}

class NotificationTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final String time;

  const NotificationTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8.0),
      child: ListTile(
        leading: Icon(icon, color: d_green),
        title: Text(
          title,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          subtitle,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: Text(
          time,
          style: TextStyle(color: Colors.grey, fontSize: 12),
        ),
        onTap: () {
          // Action à effectuer lorsqu'une notification est sélectionnée
        },
      ),
    );
  }
}
