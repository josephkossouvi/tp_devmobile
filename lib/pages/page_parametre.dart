import 'package:material_ui/material_ui.dart';

class PageParametre extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Paramètres'),
      ),
      body: Center(
        child: Text('Contenu de la page de paramètres'),
      ),
    );
  }
}
