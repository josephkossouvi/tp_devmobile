import 'package:material_ui/material_ui.dart';

class PageParametre extends StatefulWidget {
  const PageParametre({super.key});

  @override
  State<PageParametre> createState() => _PageParametreState();
}

class _PageParametreState extends State<PageParametre> {
  bool _notifications = true;
  bool _modeSombre = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Paramètres'),
        backgroundColor: Colors.blue[900],
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Column(
        children: [
          SwitchListTile(
            title: Text("Notifications"),
            subtitle: Text("Recevoir les alertes"),
            secondary: Icon(Icons.notifications, color: Colors.blue[900]),
            value: _notifications,
            onChanged: (valeur) {
              setState(() {
                _notifications = valeur;
              });
              debugPrint("Notifications : $_notifications");
            },
          ),
          SwitchListTile(
            title: Text("Mode sombre"),
            subtitle: Text("Changer l'apparence"),
            secondary: Icon(Icons.dark_mode, color: Colors.blue[900]),
            value: _modeSombre,
            onChanged: (valeur) {
              setState(() {
                _modeSombre = valeur;
              });
              debugPrint("Mode sombre : $_modeSombre");
            },
          ),
          ListTile(
            leading: Icon(Icons.language, color: Colors.blue[900]),
            title: Text("Langue"),
            trailing: Text("Français"),
          ),
        ],
      ),
    );
  }
}
