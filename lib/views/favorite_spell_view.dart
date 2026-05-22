import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../controllers/spell_controller.dart';

class FavoriteSpellView extends StatelessWidget {
  const FavoriteSpellView({super.key});

  @override
  Widget build(BuildContext context) {
    final SpellController controller = Get.find<SpellController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite Spell'),
        backgroundColor: const Color(0xFF1A237E),
        foregroundColor: Colors.white,
        elevation: 2,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Obx(() {
        if (controller.favorites.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.favorite_border, size: 64, color: Colors.grey),
                SizedBox(height: 16),
                Text(
                  'Belum ada spell favorit',
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
                SizedBox(height: 8),
                Text(
                  'Tambahkan spell favorit dari halaman Spells',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          );
        }
        return ListView.builder(
          itemCount: controller.favorites.length,
          itemBuilder: (context, index) {
            final spell = controller.favorites[index];
            return ListTile(
              leading: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(4),
                ),
                child: spell.image.isNotEmpty
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: CachedNetworkImage(
                          imageUrl: spell.image,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => const Icon(
                              Icons.auto_fix_high,
                              color: Colors.grey),
                          errorWidget: (context, url, error) => const Icon(
                              Icons.auto_fix_high,
                              color: Colors.grey),
                        ),
                      )
                    : const Icon(Icons.auto_fix_high, color: Colors.grey),
              ),
              title: Text(
                spell.spell,
                style:
                    const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),
              subtitle: Text(
                spell.use,
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => controller.removeFavorite(spell),
              ),
            );
          },
        );
      }),
    );
  }
}
