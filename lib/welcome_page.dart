import 'package:flutter/material.dart';

class WelcomePage extends StatelessWidget {
  final List<Map<String, String>> gatos = [
    {
      'imagen': 'assets/images/gato1.jpg',
      'info': 'Gatito juguetón de 2 meses',
    },
    {
      'imagen': 'assets/images/gato2.jpg',
      'info': 'Gatita curiosa de 4 meses',
    },
    {
      'imagen': 'assets/images/gato3.jpg',
      'info': 'Gato dormilón de 1 año',
    },
    {
      'imagen': 'assets/images/gato4.jpg',
      'info': 'Gatita mimosa de 3 años',
    },
  ];

  void _confirmarAdopcion(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text('Confirmar adopción'),
          content: Text('¿Seguro que quiere adoptar este gatito?'),
          actions: [
            TextButton(
              child: Text('No'),
              onPressed: () {
                Navigator.of(dialogContext).pop(); // Cerrar diálogo
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Gatito rechazado'),
                    duration: Duration(seconds: 4),
                  ),
                );
              },
            ),
            ElevatedButton(
              child: Text('Sí'),
              onPressed: () {
                Navigator.of(dialogContext).pop(); // Cerrar diálogo
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('¡Has adoptado a este gatito!'),
                    duration: Duration(seconds: 4),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bienvenido'),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Menú',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text('Cerrar sesión'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/');
              },
            ),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: GridView.builder(
          itemCount: gatos.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.6,
          ),
          itemBuilder: (context, index) {
            return Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                    child: Image.asset(
                      gatos[index]['imagen']!,
                      height: 120,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      gatos[index]['info']!,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Spacer(),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      height: 36,
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => _confirmarAdopcion(context),
                        child: Text('Adóptame'),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
