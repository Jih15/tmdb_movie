import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'package:get/get.dart';
import 'package:tmdb_movie/app/data/models/movie_model.dart';
import 'package:tmdb_movie/app/routes/app_pages.dart';

import '../controllers/watchlist_controller.dart';

class WatchlistView extends GetView<WatchlistController> {
  const WatchlistView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        shadowColor: Colors.transparent,
        surfaceTintColor: Colors.white,
        elevation: 0,
        titleSpacing: 0,
        title: Row(
          children: [
            Gap(16),
            SizedBox(width: 24, child: Image.asset('assets/icon/eyes.png')),
            const SizedBox(width: 8),
            const Text('Watchlist', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
      body: Column(
        children: [
          // Filter chips
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Obx(() => 
              Row(
                children: List.generate(controller.filters.length, (index) {
                  final isSelected = controller.selectedFilter.value == index;
                  return Padding(
                    padding: EdgeInsets.only(
                      right: index < controller.filters.length - 1 ? 8 : 0,
                    ),
                    child: GestureDetector(
                      onTap: () => controller.changeFilter(index),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color.fromRGBO(63, 85, 198, 1)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: const Color.fromRGBO(63, 85, 198, 0.2),
                          ),
                        ),
                        child: Text(
                          controller.filters[index],
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: isSelected ? Colors.white : Colors.black87,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
          const Gap(8),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return _buildSkeletonList();
              }

              final items = controller.displayedItems;

              if (items.isEmpty) {
                return _buildEmptyState(); 
              }

              return ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                itemCount: items.length,
                separatorBuilder: (_, __) => const Gap(16),
                itemBuilder: (_, i) => _buildCard(items[i]),
              );
            }),
          ),
        ],
      ),

    );
  }

Widget _buildSkeletonList() {
  return ListView.separated(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
    itemCount: 4,
    separatorBuilder: (_, __) => const Gap(16),
    itemBuilder: (_, __) => Container(
      height: 280,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(16),
      ),
    ),
  );
}

Widget _buildEmptyState() {
  return Center(
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 220,
            child: Image.asset('assets/images/empty.png'),
          ),
          const Gap(24),
          const Text(
            'Watchlistmu masih kosong.\n Yuk, tambahkan yang ingin kamu tonton!',
            style: TextStyle(
              fontSize: 14,
              color: Color.fromRGBO(113, 116, 125, 1),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    ),
  );
}

  Widget _buildCard(MovieModel movie) {
    return GestureDetector(
      onTap: () => Get.toNamed(
        Routes.DETAIL,
        arguments: {'id': movie.id, 'mediaType': movie.mediaType},
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color.fromRGBO(63, 85, 198, 0.1)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Backdrop image
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    height: 200,
                    child: movie.backdropUrl.isNotEmpty
                        ? Image.network(
                            movie.backdropUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => _placeholderImage(),
                          )
                        : _placeholderImage(),
                  ),
                ),
                // Vote badge
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(250, 204, 21, 1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.star, size: 12, color: Colors.black),
                        const Gap(4),
                        Text(
                          movie.votePercent,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // TV badge
                if (movie.mediaType == 'tv')
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color.fromRGBO(63, 85, 198, 1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'TV',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                // Remove button (khusus watchlist)
                Positioned(
                  bottom: 12,
                  right: 12,
                  child: GestureDetector(
                    onTap: () => controller.removeFromWishlist(movie),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: Colors.black54,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.delete_outline,
                        size: 18,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // Info
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          movie.title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (movie.year.isNotEmpty) ...[
                        const Gap(8),
                        Text(
                          movie.year,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color.fromRGBO(113, 116, 125, 1),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const Gap(4),
                  Text(
                    movie.overview.isNotEmpty
                        ? movie.overview
                        : 'Tidak ada deskripsi.',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: Color.fromRGBO(113, 116, 125, 1),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _placeholderImage() {
    return Container(
      width: double.infinity,
      height: 200,
      color: const Color.fromRGBO(63, 85, 198, 0.08),
      child: const Icon(
        Icons.movie_outlined,
        color: Color.fromRGBO(63, 85, 198, 0.3),
        size: 48,
      ),
    );
  }
}
