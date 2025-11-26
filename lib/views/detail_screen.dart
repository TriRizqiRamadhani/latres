import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/amiibo_controller.dart';
import '../models/amiibo.dart';

class DetailScreen extends StatelessWidget {
  final Amiibo amiibo;

  const DetailScreen({Key? key, required this.amiibo}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<AmiiboController>();
    final isFav = controller.isFavorite(amiibo);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Amiibo Details'),
        actions: [
          IconButton(
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: Colors.pinkAccent,
            ),
            onPressed: () => controller.toggleFavorite(amiibo),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.pinkAccent, width: 2),
              ),
              padding: const EdgeInsets.all(12),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.network(
                  amiibo.image,
                  height: 180,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              amiibo.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            Text(
              amiibo.gameSeries,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 24),
            _buildInfoRow('Character', amiibo.character),
            _buildInfoRow('Amiibo Series', amiibo.amiiboSeries),
            _buildInfoRow('Type', amiibo.type),
            const SizedBox(height: 12),
            if (amiibo.release != null) ...[
              const Divider(),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Release Dates',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                ),
              ),
              const SizedBox(height: 8),
              _buildInfoRow('AU', amiibo.release?['au'] ?? '-'),
              _buildInfoRow('EU', amiibo.release?['eu'] ?? '-'),
              _buildInfoRow('JP', amiibo.release?['jp'] ?? '-'),
              _buildInfoRow('NA', amiibo.release?['na'] ?? '-'),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(flex: 5, child: Text(value)),
        ],
      ),
    );
  }
}
