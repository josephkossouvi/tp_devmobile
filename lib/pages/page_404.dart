import 'package:material_ui/material_ui.dart';

class Page404 extends StatelessWidget {
  const new({super.key, this.nom});

  final String? nom;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 106, 2, 2),
        foregroundColor: Colors.white,
        title: const Text("Page 404"),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(20),
          margin: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.red.shade900,
            borderRadius: BorderRadius.all(Radius.circular(10)),
            boxShadow: [
              BoxShadow(
                // ignore: deprecated_member_use
                color: Colors.grey.withOpacity(0.5),
                spreadRadius: 2,
                blurRadius: 5,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 12,
            children: [
              Text(
                'Page non trouvée',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              TextButton(
                child: Text('Retourner à l\'accueil'),
                onPressed: () => Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/page-accueil',
                  (predicate) => false,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
