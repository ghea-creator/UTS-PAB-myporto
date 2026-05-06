import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyPorto',
      initialRoute: '/',
      routes: {
        '/': (context) => const DashboardPage(),
        '/counter': (context) => const CounterPage(),
        '/widget': (context) => const WidgetPage(),
        '/input': (context) => const UserInputPage(),
        '/list': (context) => const DynamicListPage(),
        '/nav': (context) => const NavigasiPage(),
        '/grid': (context) => const GridPage(),
        '/tentang': (context) => const TentangPage(),
      },
    );
  }
}

//////////////////////////////////////
// DASHBOARD 
//////////////////////////////////////

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  String selectedButton = "";

  Widget buildButton(
      BuildContext context, String title, String route) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: selectedButton == title
              ? Colors.green
              : Colors.grey[300],
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        onPressed: () {
          setState(() {
            selectedButton = title;
          });
          Navigator.pushNamed(context, route);
        },
        child: SizedBox(
          width: double.infinity,
          child: Text(
            title,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  title: const Text('MyPorto'),
  backgroundColor: Colors.blue,
  foregroundColor: Colors.white,
),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: <Widget>[
            const Text('Cek hasil karyaku disini:'),
            const SizedBox(height: 10),
            buildButton(context, 'Counter', '/counter'),
            buildButton(context, 'Widget Bertingkat', '/widget'),
            buildButton(context, 'User Input Example', '/input'),
            buildButton(context, 'Dynamic List Example', '/list'),
            buildButton(context, 'Navigasi Sederhana', '/nav'),
            buildButton(context, 'Grid View', '/grid'),
            buildButton(context, 'Tentang Saya', '/tentang'),
          ],
        ),
      ),
    );
  }
}

//////////////////////////////////////
// COUNTER
//////////////////////////////////////

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  _CounterPageState createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  title: const Text('Counter Example'),
  backgroundColor: Colors.blue,
  foregroundColor: Colors.white,
),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('Counter:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        child: const Icon(Icons.add),
      ),
    );
  }
}

//////////////////////////////////////
// WIDGET BERTINGKAT
//////////////////////////////////////

class WidgetPage extends StatelessWidget {
  const WidgetPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Widget Bertingkat'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Image.asset(
              'assets/images/60.jpg',
              width: 150,
              height: 150,
            ),
            const SizedBox(height: 20),
            const Text(
              'Halo, saya Anggraeni Ghea Saputri',
              style: TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}

//////////////////////////////////////
// USER INPUT
//////////////////////////////////////

class UserInputPage extends StatefulWidget {
  const UserInputPage({super.key});

  @override
  _UserInputPageState createState() => _UserInputPageState();
}

class _UserInputPageState extends State<UserInputPage> {
  String _inputText = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Input Example'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            TextField(
              onChanged: (value) {
                setState(() {
                  _inputText = value;
                });
              },
              decoration: const InputDecoration(
                labelText: 'Enter some text',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            Text(_inputText),
          ],
        ),
      ),
    );
  }
}

//////////////////////////////////////
// DYNAMIC LIST
//////////////////////////////////////

class DynamicListPage extends StatefulWidget {
  const DynamicListPage({super.key});

  @override
  DynamicListPageState createState() => DynamicListPageState();
}

class DynamicListPageState extends State<DynamicListPage> {
  List<String> items = [
    'Bayam',
    'Kangkung',
    'Wortel',
    'Kubis',
    'Brokoli'
  ];

  TextEditingController textEditingController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dynamic List Example'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(items[index]),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: TextField(
                    controller: textEditingController,
                    decoration: const InputDecoration(
                      labelText: 'Add New Item',
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    setState(() {
                      items.add(textEditingController.text);
                      textEditingController.clear();
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

//////////////////////////////////////
// NAVIGASI
//////////////////////////////////////

class NavigasiPage extends StatelessWidget {
  const NavigasiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Navigasi'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ElevatedButton(
          child: const Text('Ke Halaman 2'),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const HalamanDua(),
              ),
            );
          },
        ),
      ),
    );
  }
}

class HalamanDua extends StatelessWidget {
  const HalamanDua({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman 2'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ElevatedButton(
          child: const Text('Kembali'),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
    );
  }
}

//////////////////////////////////////
// GRID VIEW
//////////////////////////////////////

//////////////////////////////////////
// GRID VIEW (HEWAN)
//////////////////////////////////////

class GridPage extends StatelessWidget {
  const GridPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Grid View'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: GridView.count(
        crossAxisCount: 2,
        crossAxisSpacing: 20.0,
        mainAxisSpacing: 20.0,
        padding: const EdgeInsets.all(20.0),
        children: [
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.pets),
            label: const Text('Kucing'),
          ),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.pets),
            label: const Text('Anjing'),
          ),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.agriculture),
            label: const Text('Sapi'),
          ),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.agriculture),
            label: const Text('Kerbau'),
          ),
        ],
      ),
    );
  }
}
//////////////////////////////////////
// TENTANG SAYA
//////////////////////////////////////

class TentangPage extends StatelessWidget {
  const TentangPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tentang Saya'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const <Widget>[
            CircleAvatar(
              radius: 50,
              backgroundImage:
                  AssetImage('assets/images/60.jpg'),
            ),
            SizedBox(height: 20),
            Text('NPM: 20241320002'),
            Text('Nama: Anggraeni Ghea Saputri'),
            Text(
                'Saya merupakan mahasiswi Sistem Informasi Angkatan 2024, semester 4 di Universitas Kebangsaan Republik Indonesia, berasal dari Pontianak, Kalimantan Barat'),
          ],
        ),
      ),
    );
  }
}