import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/amiibo_controller.dart';
import '../models/amiibo.dart';
import 'detail_screen.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<AmiiboController>();
    final favorites = controller.favorites;

    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: favorites.isEmpty
          ? const Center(child: Text('Belum ada favorit.'))
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final Amiibo a = favorites[index];

                return Dismissible(
                  key: ValueKey(a.id),
                  direction: DismissDirection.horizontal,
                  background: Container(
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.only(left: 20),
                    color: Colors.redAccent,
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  secondaryBackground: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    color: Colors.redAccent,
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) {
                    controller.removeFavorite(a);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${a.name} removed from favorites'),
                      ),
                    );
                  },
                  child: Card(
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.network(
                          a.image,
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        ),
                      ),
                      title: Text(a.name),
                      subtitle: Text(a.gameSeries),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DetailScreen(amiibo: a),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
