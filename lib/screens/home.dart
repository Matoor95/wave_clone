import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF4A4FE0), // Couleur bleue
        elevation: 0,
        title: const Text('13:33', style: TextStyle(color: Colors.white)),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Carte avec le QR code et le solde
          Container(
            color: const Color(0xFF4A4FE0), // Couleur bleue
            padding: const EdgeInsets.symmetric(vertical: 20.0),
            child: Column(
              children: [
                Text(
                  "21.165F",
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                IconButton(
                  onPressed:
                      () {}, // Ajoutez l'action pour cacher/montrer le solde
                  icon: const Icon(
                    Icons.visibility_off,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.blue[100],
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    children: [
                      QrImageView(
                        // <-- Correction ici
                        data: "https://wave.com",
                        version: QrVersions.auto,
                        size: 120.0,
                        foregroundColor: Colors.black,
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "Scanner",
                        style: TextStyle(color: Colors.black),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // Boutons d'actions
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: GridView.count(
              shrinkWrap: true,
              crossAxisCount: 4,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: [
                _buildActionButton(Icons.person, "Transfert"),
                _buildActionButton(Icons.shopping_cart, "Paiements"),
                _buildActionButton(Icons.phone_iphone, "Crédit"),
                _buildActionButton(Icons.account_balance, "Banque"),
                _buildActionButton(Icons.card_giftcard, "Cadeaux"),
                _buildActionButton(Icons.directions_bus, "Transport"),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // Bannière promotionnelle
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.yellow[100],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  const Icon(Icons.local_taxi, size: 40, color: Colors.black),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Promo taxi",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          "Jusqu'au 15 février, paie ta course de taxi avec Wave et tente de te faire rembourser.",
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed:
                        () {}, // Ajoutez l'action pour fermer la bannière
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          // Liste des transactions
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              children: [
                _buildTransactionItem(
                    "Paiement DJAMO", "3 février 2025 à 22:33", "-7.000F"),
                _buildTransactionItem(
                    "Paiement DJAMO", "1 février 2025 à 23:23", "-5.000F"),
                _buildTransactionItem(
                    "Paiement DJAMO", "1 février 2025 à 23:18", "-5.000F"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget pour les boutons d'action
  Widget _buildActionButton(IconData icon, String label) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: Colors.grey[200],
          child: Icon(icon, color: Colors.blue, size: 30),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  // Widget pour les éléments de la liste des transactions
  Widget _buildTransactionItem(String title, String subtitle, String amount) {
    return Column(
      children: [
        ListTile(
          title: Text(title),
          subtitle: Text(subtitle),
          trailing: Text(
            amount,
            style: const TextStyle(
                fontWeight: FontWeight.bold, color: Colors.blue),
          ),
        ),
        const Divider(),
      ],
    );
  }
}
