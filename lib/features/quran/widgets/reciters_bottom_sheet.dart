import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';

class RecitersBottomSheet extends StatefulWidget {
  const RecitersBottomSheet({super.key});

  @override
  State<RecitersBottomSheet> createState() => _RecitersBottomSheetState();
}

class _RecitersBottomSheetState extends State<RecitersBottomSheet> {
  String _searchQuery = '';

  final List<Map<String, String>> _reciters = [
    {
      'name': 'محمود خليل الحصري',
      'riwayah': 'حفص عن عاصم',
      'image': 'https://www.mp3quran.net/upload/photos/husr.jpg'
    },
    {
      'name': 'مشاري بن راشد العفاسي',
      'riwayah': 'حفص عن عاصم',
      'image': 'https://www.mp3quran.net/upload/photos/afs.jpg'
    },
    {
      'name': 'عبد الرحمن السديس',
      'riwayah': 'حفص عن عاصم',
      'image': 'https://www.mp3quran.net/upload/photos/sds.jpg'
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filteredReciters = _reciters
        .where((r) => r['name']!.contains(_searchQuery) || r['riwayah']!.contains(_searchQuery))
        .toList();

    return DraggableScrollableSheet(
      initialChildSize: 0.75,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor.withOpacity(0.9),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 20,
                spreadRadius: 5,
              )
            ],
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  onChanged: (value) => setState(() => _searchQuery = value),
                  decoration: InputDecoration(
                    hintText: 'ابحث عن القارئ أو الرواية...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    filled: true,
                    fillColor: Theme.of(context).cardColor,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  itemCount: filteredReciters.length,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemBuilder: (context, index) {
                    final reciter = filteredReciters[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(10),
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(30),
                          child: CachedNetworkImage(
                            imageUrl: reciter['image']!,
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Shimmer.fromColors(
                              baseColor: Colors.grey.shade300,
                              highlightColor: Colors.grey.shade100,
                              child: Container(width: 60, height: 60, color: Colors.white),
                            ),
                            errorWidget: (context, url, error) => const CircleAvatar(
                              radius: 30,
                              child: Icon(Icons.person_rounded),
                            ),
                          ),
                        ),
                        title: Text(
                          reciter['name']!,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        subtitle: Text(
                          reciter['riwayah']!,
                          style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.play_arrow_rounded, color: Color(0xFF0F766E)),
                          onPressed: () {},
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
