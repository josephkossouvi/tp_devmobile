import 'package:material_ui/material_ui.dart';
import 'package:tp_devmobile/pages/page_accueil.dart';
import 'package:tp_devmobile/pages/page_404.dart';
import 'package:tp_devmobile/pages/page_compteur.dart';
import 'package:tp_devmobile/pages/page_parametre.dart';
import 'package:tp_devmobile/pages/page_profil.dart';

void main() {
  runApp(const MonApplicationDeTest());
}

class MonApplicationDeTest extends StatelessWidget {
  const MonApplicationDeTest({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mon Application de Test',
      onUnknownRoute: (RouteSettings settings) {
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => Page404(nom: settings.name),
        );
      },
      home: PageAccueil(),
      routes: {
        '/page-accueil': (context) => PageAccueil(),
        '/page-profil': (context) => PageProfil(),
        '/page-parametres': (context) => PageParametre(),
        '/page-compteur': (context) => PageCompteur(),
      },
    );
  }
}
