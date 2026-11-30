import 'package:material_ui/material_ui.dart';

import '../models/experience.dart';

class ExperienceDetailScreen extends StatelessWidget {
  const ExperienceDetailScreen({super.key, required this.experience});

  final Experience experience;

  String _formatDate(DateTime? date) {
    if (date == null) return '-';
    final local = date.toLocal();
    return '${local.day.toString().padLeft(2, '0')}/'
        '${local.month.toString().padLeft(2, '0')}/${local.year}';
  }

  @override
  Widget build(BuildContext context) {
    final category = experience.categoryDisplay.isEmpty
        ? experience.category
        : experience.categoryDisplay;

    return Scaffold(
      appBar: AppBar(title: const Text('Experience Detail')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (experience.thumbnail.isNotEmpty) ...[
              Image.network(
                experience.thumbnail,
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Text('Unable to load experience image.'),
              ),
              const SizedBox(height: 16),
            ],
            Text(
              experience.title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            // Field ID sengaja tidak ditampilkan di interface
            const SizedBox(height: 8),
            Text('Description: ${experience.description}'),
            const SizedBox(height: 8),
            Text('Category: ${experience.category}'),
            const SizedBox(height: 8),
            Text('Category Display: $category'),
            const SizedBox(height: 8),
            Text('Started At: ${_formatDate(experience.startedAt)}'),
            const SizedBox(height: 8),
            Text('Ended At: ${_formatDate(experience.endedAt)}'),
            const SizedBox(height: 8),
            Text('Status: ${experience.isOngoing ? 'On Going' : 'Completed'}'),
            const SizedBox(height: 8),
            Text('Star Count: ${experience.starCount}'),
            // Field ini sengaja tidak ditampilkan di interface
            // const SizedBox(height: 8),
            // Text('Is Starred: ${experience.isStarred ? 'Yes' : 'No'}'),
            const SizedBox(height: 8),
            Text(
              'Starred By: ${experience.starredByNames.isEmpty ? '-' : experience.starredByNames}',
            ),
          ],
        ),
      ),
    );
  }
}
