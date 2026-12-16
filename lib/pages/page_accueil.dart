import 'package:material_ui/material_ui.dart';

class PageAccueil extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Accueil"),
        leading: Icon(Icons.search),
        actions: [
          IconButton(
            color: Colors.white,
            onPressed: (){
              // Toutes les actions du bouton
              debugPrint("Navigation vers la page de profil !");
              Navigator.pushNamed(context, '/page-profil');
            },
            icon: Icon(Icons.person, color: Colors.white),
            tooltip: "Voir le page de profil",
          ),
          IconButton(
            color: Colors.deepOrange,
            onPressed: (){
              // Toutes les actions du bouton
              debugPrint("Navigation vers la page de paramètres !");
              Navigator.pushNamed(context, '/page-parametres');
            },
            icon: Icon(Icons.settings, color: Colors.white),
            tooltip: "Voir les paramètres",
          ),
          IconButton(
            color: const Color.fromARGB(255, 227, 227, 227),
            onPressed: (){
              // Toutes les actions du bouton
              debugPrint("Navigation vers la page de compteur !");
              Navigator.pushNamed(context, '/page-compteur');
            },
            icon: Icon(Icons.add, color: Colors.white),
            tooltip: "Acceder à la page de compteur",
          ),
        ],
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Container(
            width: double.infinity,
            child: Column(
              spacing: 20,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Bienvenue sur l'application !"),
                Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.blue[300],
                    border: Border.all(color: Colors.grey),
                  ),
                ),
                Text(
                  "Cette application est fonctionnelle.",
                  textAlign: TextAlign.center,
                ),
                Container(
                  width: 200,
                  height: 800,
                  margin: const EdgeInsets.all(200),
                  decoration: BoxDecoration(
                    color: Colors.green.shade900,
                    border: Border.all(color: Colors.black),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/page-profil'),
                  child: const Text("Aller au profil"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
