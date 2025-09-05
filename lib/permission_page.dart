import 'package:draggable_home/draggable_home.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:test/camera_preview.dart';
import 'package:test/nav_bar.dart';
import 'package:test/home_page.dart';

const Color d_green = Color(0xFF00A651);

const Map<String, int> permissionTypes = {
  'Mariage du travailleur': 4,
  'Mariage d\'un de ses enfants, d\'un frère, d\'une soeur': 2,
  'Décès du conjoint': 5,
  'Décès d\'un enfant, du père, de la mère du travailleur': 5,
  'Décès d\'un frère ou d\'une soeur': 2,
  'Décès d\'un beau père ou d\'une belle mère': 2,
  'Naissance d\'un enfant': 2,
  'Baptême d\'un enfant': 1,
  'Première communion d\'un enfant': 1,
  'Déménagement': 1,
};

class Permission {
  String nomPermission;
  DateTime debut;
  DateTime fin;
  String statut;
  String? pieceJointe;

  Permission({
    required this.nomPermission,
    required this.debut,
    required this.fin,
    required this.statut,
    this.pieceJointe,
  });
}

class PermissionPage extends StatefulWidget {
  @override
  _PermissionPageState createState() => _PermissionPageState();
}

class _PermissionPageState extends State<PermissionPage> {
  final _formKey = GlobalKey<FormState>();
  String _nomPermission = '';
  DateTime _debut = DateTime.now();
  DateTime _fin = DateTime.now().add(Duration(days: 1));
  String? _pieceJointe;
  List<Permission> _permissions = [];
  Permission? permissionToEdit;

  Future<void> _selectDate(BuildContext context, bool isDebut) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: isDebut ? _debut : _fin,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      setState(() {
        if (isDebut) {
          _debut = picked;
          if (_nomPermission.isNotEmpty) {
            _fin = _debut.add(Duration(days: permissionTypes[_nomPermission]!));
          }
        } else {
          _fin = picked;
        }
      });
    }
  }

  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      _formKey.currentState?.save();
      setState(() {
        if (permissionToEdit != null) {
          permissionToEdit!.nomPermission = _nomPermission;
          permissionToEdit!.debut = _debut;
          permissionToEdit!.fin = _fin;
          permissionToEdit!.pieceJointe = _pieceJointe;
        } else {
          _permissions.add(Permission(
            nomPermission: _nomPermission,
            debut: _debut,
            fin: _fin,
            statut: 'En attente',
            pieceJointe: _pieceJointe,
          ));
        }
      });
      _formKey.currentState?.reset();
      _nomPermission = '';
      _debut = DateTime.now();
      _fin = DateTime.now().add(Duration(days: 1));
      _pieceJointe = null;
      permissionToEdit = null;
    }
  }

  void _showForm({Permission? permissionToEdit}) {
    this.permissionToEdit = permissionToEdit;
    if (permissionToEdit != null) {
      _nomPermission = permissionToEdit.nomPermission;
      _debut = permissionToEdit.debut;
      _fin = permissionToEdit.fin;
      _pieceJointe = permissionToEdit.pieceJointe;
    }
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(permissionToEdit == null
              ? "Ajouter une Permission"
              : "Modifier la Permission"),
          content: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  value: _nomPermission.isNotEmpty ? _nomPermission : null,
                  hint: Text('Type de Permission'),
                  onChanged: (newValue) {
                    setState(() {
                      _nomPermission = newValue!;
                      _fin = _debut.add(
                          Duration(days: permissionTypes[_nomPermission]!));
                    });
                  },
                  items: permissionTypes.keys.map((type) {
                    return DropdownMenuItem(
                      value: type,
                      child: Text(
                        type.length > 20 ? type.substring(0, 20) + '...' : type,
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  }).toList(),
                ),
                ListTile(
                  title: Text("Date de début: ${_debut.toLocal()}"),
                  trailing: Icon(Icons.calendar_today),
                  onTap: () => _selectDate(context, true),
                ),
                ListTile(
                  title: Text("Date de fin: ${_fin.toLocal()}"),
                  trailing: Icon(Icons.calendar_today),
                ),
                TextFormField(
                  initialValue: _pieceJointe,
                  decoration:
                      InputDecoration(labelText: 'URL de la pièce jointe'),
                  onSaved: (value) {
                    _pieceJointe = value;
                  },
                  validator: (value) {
                    if (value != null &&
                        value.isNotEmpty &&
                        !Uri.parse(value).isAbsolute) {
                      return 'Veuillez entrer une URL valide';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    _submitForm();
                    Navigator.of(context).pop();
                  },
                  child: Text('Enregistrer'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: d_green,
                    padding: EdgeInsets.symmetric(vertical: 15),
                    textStyle: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _deletePermission(int index) async {
    final permission = _permissions[index];
    if (permission.statut != 'En attente') {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('Vous ne pouvez pas supprimer cette permission')));
      return;
    }

    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Confirmer la suppression'),
          content:
              Text('Êtes-vous sûr de vouloir supprimer cette permission ?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text('Supprimer'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text('Annuler'),
            ),
          ],
        );
      },
    );

    if (shouldDelete == true) {
      setState(() {
        _permissions.removeAt(index);
      });
    }
  }

  void _transferPermission(int index) {
    setState(() {
      _permissions[index].statut = 'En cours';
    });
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Permission transférée en cours')));
  }

  @override
  Widget build(BuildContext context) {
    return DraggableHome(
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back,
          color: d_green,
          size: 20,
        ),
        onPressed: () {
          Navigator.push(
              context, MaterialPageRoute(builder: (context) => HomePage()));
        },
      ),
      title: Text(
        "Gestion des Permissions",
        style: GoogleFonts.poppins(
          color: d_green,
          fontSize: 25,
          fontWeight: FontWeight.w700,
        ),
      ),
      headerWidget: headerWidget(context),
      body: [
        _buildPermissionList(),
      ],
      fullyStretchable: true,
      expandedBody: CameraPreview(),
      backgroundColor: Colors.white,
      appBarColor: Colors.white,
      drawer: NavBar(),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: 'backToTop',
            onPressed: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (context) => HomePage()));
            },
            backgroundColor: d_green,
            child: Icon(Icons.arrow_back, color: Colors.white),
          ),
          SizedBox(height: 16),
          FloatingActionButton(
            heroTag: 'addPermission',
            onPressed: () => _showForm(),
            backgroundColor: d_green,
            child: Icon(Icons.add, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget headerWidget(BuildContext context) {
    return Container(
      color: d_green,
      child: Center(
        child: Text(
          "G-Permissions",
          style: Theme.of(context)
              .textTheme
              .displayMedium!
              .copyWith(color: Colors.white70),
        ),
      ),
    );
  }

  Widget _buildPermissionList() {
    if (_permissions.isEmpty) {
      return Center(
        child: Text(
          "Aucune permission demandée",
          style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(top: 0),
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _permissions.length,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        final permission = _permissions[index];
        return Card(
          color: Colors.white70,
          child: ListTile(
            leading: CircleAvatar(
              child: Text("${index + 1}"),
            ),
            title: Text(permission.nomPermission),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Statut: ${permission.statut}"),
                Text(
                    "Début: ${permission.debut.toLocal().toString().split(' ')[0]}"),
                Text(
                    "Fin: ${permission.fin.toLocal().toString().split(' ')[0]}"),
                if (permission.pieceJointe != null)
                  Text("URL: ${permission.pieceJointe}"),
              ],
            ),
            trailing: permission.statut == 'En attente'
                ? Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.edit, color: Colors.green),
                        onPressed: () =>
                            _showForm(permissionToEdit: permission),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _deletePermission(index),
                      ),
                      IconButton(
                        icon: Icon(Icons.send, color: Colors.blue),
                        onPressed: () => _transferPermission(index),
                      ),
                    ],
                  )
                : null,
          ),
        );
      },
    );
  }
}
