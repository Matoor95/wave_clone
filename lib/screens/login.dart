import 'package:flutter/material.dart';

class WaveLoginPage extends StatefulWidget {
  const WaveLoginPage({Key? key}) : super(key: key);

  @override
  _WaveLoginPageState createState() => _WaveLoginPageState();
}

class _WaveLoginPageState extends State<WaveLoginPage> {
  String pin = "";

  void _addDigit(String digit) {
    if (pin.length < 4) {
      setState(() {
        pin += digit;
      });
    }
  }

  void _deleteDigit() {
    if (pin.isNotEmpty) {
      setState(() {
        pin = pin.substring(0, pin.length - 1);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Logo Pingouin
                    const SizedBox(height: 100), // Ajustez la hauteur selon vos besoins

          Padding(
            padding: const EdgeInsets.only(bottom: 40.0),
            child: Image.asset(
              "assets/wave_logo.png",
              width: 100,
              height: 100,
            ),
          ),
          // Indicateurs pour le PIN
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              4,
              (index) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 8.0),
                width: 15,
                height: 15,
                decoration: BoxDecoration(
                  color:
                      index < pin.length ? Colors.lightBlue : Colors.grey[300],
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          const SizedBox(height: 40),
          // Clavier numérique
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 60),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 1.5,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
              ),
              itemCount: 12,
              itemBuilder: (context, index) {
                if (index == 9) {
                  return const SizedBox.shrink();
                } else if (index == 10) {
                  return GestureDetector(
                    onTap: () => _addDigit("0"),
                    child: CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.grey[200],
                      child: const Text(
                        "0",
                        style: TextStyle(
                            fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                    ),
                  );
                } else if (index == 11) {
                  return GestureDetector(
                    onTap: _deleteDigit,
                    child: CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.grey[200],
                      child: const Icon(Icons.backspace, size: 24),
                    ),
                  );
                } else {
                  return GestureDetector(
                    onTap: () => _addDigit((index + 1).toString()),
                    child: CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.grey[200],
                      child: Text(
                        "${index + 1}",
                        style: const TextStyle(
                            fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                    ),
                  );
                }
              },
            ),
          ),
          // Lien pour mot de passe oublié
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20.0),
            child: TextButton(
              onPressed: () {
                // Ajoutez votre logique pour le mot de passe oublié
              },
              child: const Text(
                "Oublié votre code secret?",
                style: TextStyle(color: Colors.lightBlue),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
