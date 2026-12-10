import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile Card',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
        useMaterial3: true,
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon profil'),
        centerTitle: true,
      ),
  body: Row(
    children: [
      Expanded(
        child: Container(
          width: 300,
          height: 100,
          color: Colors.blue,
          child: const Text(
            'Voici un texte très long qui va provoquer un débordement de la ligne.',
          ),
        ),
      ),
      Expanded(
        child: Container(
          width: 300,
          height: 100,
          color: Colors.orange,
            ),
          )
        ],
      ),
    );
  }
}

class ProfileCard extends StatelessWidget {
  final String name;
  final String profession;
  final String description;

  const ProfileCard({
    super.key,
    required this.name,
    required this.profession,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(20),
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircleAvatar(
              radius: 45,
              child: Icon(
                Icons.person,
                size: 50,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              name,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              profession,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.blue,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              description,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {},
              child: const Text('Voir le profil'),
            ),
          ],
        ),
      ),
    );
  }
}
