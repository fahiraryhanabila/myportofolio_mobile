import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/config.dart';
import 'package:myportofolio_mobile/models/education.dart';

class EducationDetailScreen extends StatelessWidget {
  const EducationDetailScreen({super.key, required this.education});

  final Education education;

  @override
  Widget build(BuildContext context) {
    final thumbnail = education.thumbnail;
    final skills = education.skillList;

    return Scaffold(
      appBar: AppBar(title: Text(education.title)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (thumbnail != null && thumbnail.isNotEmpty) ...[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: AspectRatio(
                      aspectRatio: 16 / 9,
                      child: Image.network(
                        resolveImageUrl(thumbnail),
                        width: double.infinity,
                        fit: BoxFit.cover,
                        webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
                        errorBuilder: (context, error, stackTrace) =>
                            const Center(
                              child: Icon(
                                Icons.broken_image_outlined,
                                size: 48,
                              ),
                            ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
                Text(
                  education.title,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Chip(label: Text(education.levelLabel)),
                const SizedBox(height: 16),
                Text(education.description),
                const SizedBox(height: 16),
                Text('Tahun mulai: ${education.startYear}'),
                Text(
                  education.isOngoing
                      ? 'Status: Masih berlangsung'
                      : 'Tahun selesai: ${education.endYear ?? '-'}',
                ),
                const SizedBox(height: 16),
                Text('Skills', style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: 8),
                if (skills.isEmpty)
                  const Text('-')
                else
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: skills.map((s) => Chip(label: Text(s))).toList(),
                  ),
                const SizedBox(height: 16),
                Text('Bintang: ${education.starCount}'),
                Text(
                  'Diberi bintang oleh: '
                  '${education.starredByNames.isEmpty ? '-' : education.starredByNames}',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
