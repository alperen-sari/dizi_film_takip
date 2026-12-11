import 'package:material_ui/material_ui.dart';

class ListsScreen extends StatelessWidget {
  const ListsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Şimdilik sabit örnek listeler. İleride veritabanından gelecek.
    const lists = [
      ('İzleniyor', Icons.play_circle_outline),
      ('İzlenecek', Icons.watch_later_outlined),
      ('Tamamlandı', Icons.check_circle_outline),
      ('Bırakıldı', Icons.cancel_outlined),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Listelerim')),
      body: ListView(
        children: [
          for (final (name, icon) in lists)
            ListTile(
              leading: Icon(icon),
              title: Text(name),
              subtitle: const Text('0 içerik'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {},
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Liste oluşturma yakında!')),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Yeni Liste'),
      ),
    );
  }
}
