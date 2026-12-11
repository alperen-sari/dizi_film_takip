import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('İzleTakip')),
      body: ListView(
        children: const [
          _Section(title: 'İzlemeye Devam Et'),
          _Section(title: 'Trend Filmler'),
          _Section(title: 'Popüler Diziler'),
          _Section(title: 'Popüler Animeler'),
        ],
      ),
    );
  }
}

/// Başlık + yatay kaydırılabilir poster yer tutucuları.
/// İleride buraya API'den gelen gerçek posterler konulacak.
class _Section extends StatelessWidget {
  const _Section({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(title, style: Theme.of(context).textTheme.titleLarge),
        ),
        SizedBox(
          height: 180,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: 6,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) => Container(
              width: 120,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.movie_outlined, size: 40),
            ),
          ),
        ),
      ],
    );
  }
}
