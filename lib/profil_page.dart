import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(color: Colors.black),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          const CircleAvatar(
            radius: 40,
            backgroundColor: Colors.blue,
            child: Icon(Icons.person, size: 40, color: Colors.white),
          ),
          const SizedBox(height: 10),

          Center(
            child: Column(
              children: const [
                Text(
                  '+2250586027671',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  '+225 0586027671',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          _buildTile(
            context,
            Icons.payment,
            "Modes de paiement",
            subtitle: "Espèces ou Mobile Money",
            page: const PaymentPage(),
          ),
          _buildTile(
            context,
            Icons.card_giftcard,
            "Réductions et Offres",
            subtitle: "Saisir un code promotionnel",
            page: const DiscountPage(),
          ),
          const SizedBox(height: 10),

          _buildTile(context, Icons.history, "Historique",
              page: const HistoryPage()),
          _buildTile(context, Icons.location_on, "Mes adresses",
              page: const AddressPage()),
          _buildTile(context, Icons.headphones, "Assistance",
              page: const AssistancePage()),
          _buildTile(context, Icons.security, "Sécurité",
              page: const SecurityPage()),
          const SizedBox(height: 10),

          _buildTile(
            context,
            Icons.directions_car,
            "Travaillez comme conducteur",
            page: const DriverPage(),
            color: Colors.black,
            iconBg: Colors.yellow,
          ),
          _buildTile(
            context,
            Icons.group,
            "Un compte pour votre équipe",
            page: const TeamPage(),
          ),
          const SizedBox(height: 10),

          _buildTile(context, Icons.settings, "Paramètres",
              page: const SettingsPage()),
          _buildTile(context, Icons.info, "Informations",
              page: const InfoPage()),
        ],
      ),
    );
  }

  static Widget _buildTile(
      BuildContext context,
      IconData icon,
      String title, {
        String? subtitle,
        Widget? page,
        Color color = Colors.black,
        Color iconBg = Colors.transparent,
      }) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor:
        iconBg == Colors.transparent ? Colors.grey.shade200 : iconBg,
        child: Icon(icon, color: color),
      ),
      title: Text(title),
      subtitle: subtitle != null && subtitle.isNotEmpty
          ? Text(subtitle, style: const TextStyle(color: Colors.grey))
          : null,
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        if (page != null) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          );
        }
      },
    );
  }
}

//
// ✅ Mode de paiement (style maquette)
//
class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mode de paiement"),
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _paymentTile(
            icon: Icons.credit_card,
            title: "Carte Bancaire",
            subtitle: "**** 1234",
            trailing: const Text("Par défaut",
                style: TextStyle(color: Colors.blue)),
          ),
          _paymentTile(
            icon: Icons.account_balance_wallet,
            title: "PayPal",
            subtitle: "exemple@mail.com",
            trailing: const Text("Définir par défaut",
                style: TextStyle(color: Colors.grey)),
          ),
          ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.black12,
              child: Icon(Icons.add, color: Colors.black),
            ),
            title: const Text("Ajouter un mode de paiement"),
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _paymentTile(
      {required IconData icon,
        required String title,
        String? subtitle,
        Widget? trailing}) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.black12,
          child: Icon(icon, color: Colors.black),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: subtitle != null ? Text(subtitle) : null,
        trailing: trailing,
      ),
    );
  }
}

//
// ✅ Réductions & Offres (style maquette)
//
class DiscountPage extends StatelessWidget {
  const DiscountPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Réductions & Offres"),
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _discountCard(
            icon: Icons.card_giftcard,
            color: Colors.pink,
            title: "10% de réduction sur votre prochaine commande",
            subtitle: "Valable jusqu’au 30/09/2025",
            code: "JOVO10",
          ),
          _discountCard(
            icon: Icons.local_shipping,
            color: Colors.pink,
            title: "Livraison gratuite dès 50€ d’achat",
            subtitle: "Valable jusqu’au 15/10/2025",
            code: "FREESHIP",
          ),
          Card(
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.black12,
                child: Icon(Icons.percent, color: Colors.black),
              ),
              title: const Text("De nouvelles offres arrivent bientôt !"),
            ),
          ),
        ],
      ),
    );
  }

  Widget _discountCard(
      {required IconData icon,
        required Color color,
        required String title,
        required String subtitle,
        required String code}) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(backgroundColor: color.withOpacity(0.2), child: Icon(icon, color: color)),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(title,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(subtitle, style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding:
                    const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(code,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    side: const BorderSide(color: Colors.grey),
                  ),
                  child: const Text("Utiliser"),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

//
// Autres pages (inchangées)
//
class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});
  @override
  Widget build(BuildContext context) {
    return _simplePage(context, "Historique");
  }
}

class AddressPage extends StatelessWidget {
  const AddressPage({super.key});
  @override
  Widget build(BuildContext context) {
    return _simplePage(context, "Mes adresses");
  }
}

class AssistancePage extends StatelessWidget {
  const AssistancePage({super.key});
  @override
  Widget build(BuildContext context) {
    return _simplePage(context, "Assistance");
  }
}

class SecurityPage extends StatelessWidget {
  const SecurityPage({super.key});
  @override
  Widget build(BuildContext context) {
    return _simplePage(context, "Sécurité");
  }
}

class DriverPage extends StatelessWidget {
  const DriverPage({super.key});
  @override
  Widget build(BuildContext context) {
    return _simplePage(context, "Travaillez comme conducteur");
  }
}

class TeamPage extends StatelessWidget {
  const TeamPage({super.key});
  @override
  Widget build(BuildContext context) {
    return _simplePage(context, "Un compte pour votre équipe");
  }
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return _simplePage(context, "Paramètres");
  }
}

class InfoPage extends StatelessWidget {
  const InfoPage({super.key});
  @override
  Widget build(BuildContext context) {
    return _simplePage(context, "Informations");
  }
}

Widget _simplePage(BuildContext context, String title) {
  return Scaffold(
    appBar: AppBar(
      title: Text(title),
      backgroundColor: Colors.black,
      centerTitle: true,
    ),
    body: Center(
      child: Text(
        "Page $title",
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    ),
  );
}
