import 'package:material_ui/material_ui.dart';

class PageProfil extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mon Profil'),
      ),
      body: Center(
        child: Text('Contenu de la page de profil'),
      ),
    );
  }
}
