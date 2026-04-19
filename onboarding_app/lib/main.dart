import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: OnboardingPage(),
    );
  }
}

class OnboardingPage extends StatefulWidget {
  @override
  _OnboardingPageState createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  PageController _controller = PageController();
  int currentPage = 0;

  List<Map<String, String>> pages = [
    {
      "title": "Bienvenido",
      "content": "Esta es una aplicación de ejemplo con PageView.",
    },
    {
      "title": "Funciones",
      "content": "Puedes deslizar para navegar entre páginas.",
    },
    {"title": "Comenzar", "content": "Presiona el botón para iniciar."},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Onboarding App")),
      body: Column(
        children: [
          // Progress Bar
          LinearProgressIndicator(value: (currentPage + 1) / pages.length),

          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: pages.length,
              onPageChanged: (index) {
                setState(() {
                  currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        pages[index]['title']!,
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 20),
                      Text(
                        pages[index]['content']!,
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // Botón siguiente
          ElevatedButton(
            onPressed: () {
              if (currentPage < pages.length - 1) {
                _controller.nextPage(
                  duration: Duration(milliseconds: 300),
                  curve: Curves.ease,
                );
              }
            },
            child: Text("Siguiente"),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
