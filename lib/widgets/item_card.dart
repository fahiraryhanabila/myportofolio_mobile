import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/screens/education_form.dart';
import 'package:myportofolio_mobile/screens/education_list_screen.dart';
import 'package:myportofolio_mobile/screens/experience_form.dart';
import 'package:myportofolio_mobile/screens/experience_list_screen.dart';
import 'package:myportofolio_mobile/screens/login_screen.dart';
import 'package:myportofolio_mobile/screens/menu.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:provider/provider.dart';

class ItemCard extends StatelessWidget {
  final ItemHomepage item;

  const ItemCard(this.item, {super.key});

  Future<void> _handleTap(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final auth = context.read<AuthState>();

    switch (item.name) {
      case "Tambah Experience":
        if (!await ensureLoggedIn(context)) return;
        navigator.push(
          MaterialPageRoute(builder: (context) => const ExperienceFormPage()),
        );
      case "Tambah Education":
        if (!await ensureLoggedIn(context)) return;
        navigator.push(
          MaterialPageRoute(builder: (context) => const EducationFormPage()),
        );
      case "Lihat Experience":
        navigator.push(
          MaterialPageRoute(builder: (context) => const ExperienceListScreen()),
        );
      case "Lihat Education":
        navigator.push(
          MaterialPageRoute(builder: (context) => const EducationListScreen()),
        );
      case "Login":
        navigator.push(
          MaterialPageRoute(builder: (context) => const LoginScreen()),
        );
      case "Logout":
        if (!auth.isLoggedIn) {
          messenger
            ..hideCurrentSnackBar()
            ..showSnackBar(const SnackBar(content: Text("Kamu belum login.")));
          return;
        }
        await auth.logout();
        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(const SnackBar(content: Text("Berhasil logout.")));
      default:
        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(content: Text("Kamu telah menekan tombol ${item.name}!")),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: item.color,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: () => _handleTap(context),
        child: Container(
          padding: const EdgeInsets.all(8),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(item.icon, color: Colors.white, size: 30.0),
                const Padding(padding: EdgeInsets.all(3)),
                Text(
                  item.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
