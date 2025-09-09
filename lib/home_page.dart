import 'package:flutter/material.dart';
import 'package:test2jovo/profil_page.dart';

// =============================
// PAGE PRINCIPALE (HomePage)
// =============================
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        elevation: 0,
        title: const Row(
          children: [
            Text(
              'JOVO',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
            SizedBox(width: 8),
            Icon(Icons.location_pin, color: Colors.grey),
            Text('Position', style: TextStyle(color: Colors.white70)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.menu, color: Colors.black),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfilePage()),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            children: [
              // Bouton Livraison
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const LivraisonPage()),
                  );
                },
                child: const IconLabel(
                  icon: Icons.local_shipping,
                  label: "Expédition",
                ),
              ),

              // Bouton Réservation
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ReservationPage()),
                  );
                },
                child: const IconLabel(
                  icon: Icons.directions_car,
                  label: "Réservation",
                ),
              ),

              // Bouton Navigateur
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const NavigateurPage()),
                  );
                },
                child: const IconLabel(
                  icon: Icons.navigation,
                  label: "Navigateur",
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            'Où allons-nous ?',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          const LocationTile(
            title: "Gagnoa Gare",
            subtitle: "Autoroute d’Abobo, Abidjan",
            time: "12 min",
          ),
          const LocationTile(
            title: "Avenue Souleymane Cissoko",
            subtitle: "La commune d’Abobo, Abidjan",
            time: "12 min",
          ),
        ],
      ),
    );
  }
}

// =============================
// COMPOSANTS
// =============================
class IconLabel extends StatelessWidget {
  final IconData icon;
  final String label;

  const IconLabel({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: Colors.black,
          child: Icon(icon, color: Colors.white),
        ),
        const SizedBox(height: 6),
        Text(label, textAlign: TextAlign.center),
      ],
    );
  }
}

class LocationTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String time;

  const LocationTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.location_on, color: Colors.black),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Text(time),
    );
  }
}

// =============================
// PAGE RÉSERVATION
// =============================
class ReservationPage extends StatefulWidget {
  const ReservationPage({super.key});

  @override
  State<ReservationPage> createState() => _ReservationPageState();
}

class _ReservationPageState extends State<ReservationPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController colisController = TextEditingController();

  List<Map<String, String>> communes = [
    {"commune": "Yopougon", "nombre": ""},
    {"commune": "Cocody", "nombre": ""},
  ];

  void addCommuneField() {
    setState(() {
      communes.add({"commune": "", "nombre": ""});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo,
      appBar: AppBar(
        title: const Text(
          "Commander un livreur",
          style: TextStyle(
              color: Colors.black87, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.indigo,
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Partie blanche arrondie
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("NOM & PRÉNOM"),
                    TextField(controller: nameController),
                    const SizedBox(height: 15),

                    const Text("NUMÉRO DE TÉLÉPHONE"),
                    TextField(
                        controller: phoneController,
                        keyboardType: TextInputType.phone),
                    const SizedBox(height: 15),

                    const Text("ADRESSE DE RÉCUPÉRATION DES COLIS"),
                    TextField(controller: addressController),
                    const SizedBox(height: 15),

                    const Text("NOMBRE TOTAL DE COLIS"),
                    TextField(
                        controller: colisController,
                        keyboardType: TextInputType.number),
                    const SizedBox(height: 20),

                    const Text("RÉPARTITION PAR COMMUNE"),
                    const SizedBox(height: 20),

                    // Liste dynamique des communes
                    ...communes.map((item) {
                      int index = communes.indexOf(item);
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: DropdownButtonFormField<String>(
                                value: item["commune"]!.isNotEmpty
                                    ? item["commune"]
                                    : null,
                                hint: const Text("Choisir une commune"),
                                items: [
                                  "Yopougon",
                                  "Cocody",
                                  "Plateau",
                                  "Adjamé",
                                  "Koumassi",
                                  "Marcory",
                                  "Abobo",
                                  "Songon",
                                  "Attécoubé",
                                  "Treichville",
                                  "Port-Bouët",
                                  "Bassam"
                                ]
                                    .map((e) =>
                                    DropdownMenuItem(value: e, child: Text(e)))
                                    .toList(),
                                onChanged: (value) {
                                  setState(() {
                                    communes[index]["commune"] = value!;
                                  });
                                },
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: TextField(
                                decoration: const InputDecoration(
                                  hintText: "Nb",
                                ),
                                keyboardType: TextInputType.number,
                                onChanged: (val) {
                                  communes[index]["nombre"] = val;
                                },
                              ),
                            ),
                          ],
                        ),
                      );
                    }),

                    // Bouton ajouter une autre commune
                    GestureDetector(
                      onTap: addCommuneField,
                      child: const Text(
                        "+ Ajouter une autre commune",
                        style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                            fontSize: 14),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Bouton Commander
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.indigo,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                        onPressed: () {
                          // Action à exécuter
                        },
                        child: const Text(
                          "Commander un livreur",
                          style: TextStyle(
                              color: Colors.black87,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =============================
// PAGE LIVRAISON
// =============================
class LivraisonPage extends StatefulWidget {
  const LivraisonPage({super.key});

  @override
  State<LivraisonPage> createState() => _LivraisonPageState();
}

class _LivraisonPageState extends State<LivraisonPage> {
  List<Map<String, String>> moyensDePaiement = [
    {"moyen": "", "nombre": ""}
  ];

  void addMoyenPaiementField() {
    setState(() {
      moyensDePaiement.add({"moyen": "", "nombre": ""});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo,
      appBar: AppBar(
        title: const Text(
          "Expédier des colis",
          style: TextStyle(
              color: Colors.black87, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.indigo,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Indiquez les informations nécessaires pour votre expédition",
              style: TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(
                children: [
                  TextField(
                      decoration: InputDecoration(
                          labelText: "Nom & Prénom du destinataire")),
                  TextField(
                      decoration: InputDecoration(
                          labelText: "Numéro de téléphone du destinataire")),
                  TextField(
                      decoration: InputDecoration(labelText: "Ville d'expédition")),
                  TextField(
                      decoration: InputDecoration(labelText: "Contenu du colis")),
                  TextField(
                      decoration: InputDecoration(
                          labelText: "Gare d’expédition (facultatif)")),
                  TextField(
                      decoration: InputDecoration(labelText: "Ville d’arrivée")),
                ],
              ),
            ),

            const SizedBox(height: 20),
            const Text("MOYEN DE PAIEMENT",
                style:
                TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 10),

            // Liste dynamique des moyens de paiement
            ...moyensDePaiement.map((item) {
              int index = moyensDePaiement.indexOf(item);
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: DropdownButtonFormField<String>(
                        value: item["moyen"]!.isNotEmpty ? item["moyen"] : null,
                        hint: const Text("Moyen de Paiement"),
                        items: [
                          "Wave",
                          "Orange Money",
                          "MTN Money",
                        ]
                            .map((e) =>
                            DropdownMenuItem(value: e, child: Text(e)))
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            moyensDePaiement[index]["moyen"] = value!;
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        decoration: const InputDecoration(
                          hintText: "Montant",
                        ),
                        keyboardType: TextInputType.number,
                        onChanged: (val) {
                          moyensDePaiement[index]["nombre"] = val;
                        },
                      ),
                    ),
                  ],
                ),
              );
            }),

            // Bouton ajouter un autre moyen de paiement
            GestureDetector(
              onTap: addMoyenPaiementField,
              child: const Text(
                "+ Ajouter un autre moyen de paiement",
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15),
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigoAccent,
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: () {},
                child: const Text(
                  "Expédier maintenant",
                  style: TextStyle(
                      color: Colors.black87,
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                )),
          ],
        ),
      ),
    );
  }
}

// =============================
// PAGE NAVIGATEUR
// =============================
class NavigateurPage extends StatelessWidget {
  const NavigateurPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Navigateur"),
        backgroundColor: Colors.indigo,
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(8),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Rechercher un lieu...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.grey.shade300,
              child: const Center(
                child: Text("🗺️ Carte ici"),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
