import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:tmdb_movie/app/data/models/movie_detail_model.dart';
import '../controllers/detail_controller.dart';

class DetailView extends GetView<DetailController> {
  const DetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        final movie = controller.movie.value;
        if (movie == null) {
          return const Center(child: Text('Data tidak ditemukan'));
        }
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildCover(movie),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Gambaran Umum',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                    const Gap(8),
                    Text(
                      movie.overview.isNotEmpty ? movie.overview : 'Tidak ada deskripsi.',
                      style: const TextStyle(
                          fontSize: 13, fontWeight: FontWeight.w400,
                          color: Color.fromRGBO(113, 116, 125, 1)),
                    ),
                    const Gap(8),
                    const Divider(),
                    GridView.count(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      childAspectRatio: 3,
                      children: controller.keyCrew
                          .map((c) => CrewItem(job: c.job, name: c.name))
                          .toList(),
                    ),
                  ],
                ),
              ),
              Container(
                color: Colors.grey.shade50,
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Pemeran & Kru',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                        const Text('Lihat Semua',
                            style: TextStyle(
                                color: Color.fromRGBO(63, 85, 198, 1), fontWeight: FontWeight.w500)),
                      ],
                    ),
                    const Gap(16),
                    SizedBox(
                      height: 180,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: controller.cast.length,
                        separatorBuilder: (_, __) => const Gap(12),
                        itemBuilder: (_, i) {
                          final c = controller.cast[i];
                          return SizedBox(
                            width: 130,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: c.profileUrl.isNotEmpty
                                      ? Image.network(c.profileUrl,
                                          width: 130, height: 130, fit: BoxFit.cover,
                                          errorBuilder: (_, __, ___) => Container(
                                              width: 130, height: 130, color: Colors.grey.shade200))
                                      : Container(width: 130, height: 130, color: Colors.grey.shade200),
                                ),
                                const Gap(6),
                                Text(c.name, maxLines: 1, overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                                Text(c.character, maxLines: 1, overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(fontSize: 12, color: Color.fromRGBO(113, 116, 125, 1))),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(child: _InfoTile(label: 'Status', value: movie.status)),
                        Expanded(child: _InfoTile(label: 'Bahasa Ucapan', value: movie.originalLanguage.toUpperCase())),
                      ],
                    ),
                    const Gap(16),
                    Row(
                      children: [
                        Expanded(child: _InfoTile(label: 'Anggaran', value: movie.budgetLabel)),
                        Expanded(child: _InfoTile(label: 'Pemasukan', value: movie.revenueLabel)),
                      ],
                    ),
                    const Gap(24),
                    const Text('Ulasan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                    const Gap(12),
                    if (controller.reviews.isEmpty)
                      const Text('Belum ada ulasan.',
                          style: TextStyle(color: Color.fromRGBO(113, 116, 125, 1)))
                    else
                      ...controller.reviews.take(5).map((r) => _ReviewCard(review: r)),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildCover(MovieDetailModel movie) {
    return Stack(
      children: [
        movie.backdropUrl.isNotEmpty
            ? Image.network(movie.backdropUrl, width: double.infinity, fit: BoxFit.cover)
            : Container(width: double.infinity, height: 300, color: Colors.grey.shade300),
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
              ),
            ),
          ),
        ),
        Positioned(
          top: 16,
          left: 16,
          child: SafeArea(
            child: GestureDetector(
              onTap: () => Get.back(),
              child: Container(
                width: 40, height: 40,
                decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.black.withOpacity(0.3)),
                child: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
              ),
            ),
          ),
        ),
        Positioned(
          left: 0, right: 0, bottom: 0,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(movie.title,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: Colors.white)),
                Text(movie.genres.join(', '),
                    style: const TextStyle(fontSize: 13, color: Colors.white)),
                const Gap(4),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('${movie.year}', style: const TextStyle(fontSize: 13, color: Colors.white)),
                    const Gap(8),
                    const Icon(Icons.circle, size: 8, color: Colors.white),
                    const Gap(8),
                    Text(movie.runtimeLabel, style: const TextStyle(fontSize: 13, color: Colors.white)),
                  ],
                ),
                const Gap(8),
                Row(
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromRGBO(63, 85, 198, 1), elevation: 0),
                      onPressed: () {},
                      child: const Row(children: [
                        Icon(Icons.play_arrow_rounded, color: Colors.white),
                        Gap(4),
                        Text('Lihat Trailer', style: TextStyle(color: Colors.white)),
                      ]),
                    ),
                    const Gap(8),
                    Obx(() => ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.white38, elevation: 0),
                          onPressed: controller.toggleWishlist,
                          child: Row(children: [
                            Icon(controller.isWishlisted ? Icons.check : Icons.add, color: Colors.white),
                            const Gap(4),
                            const Text('Watchlist', style: TextStyle(color: Colors.white)),
                          ]),
                        )),
                    const Gap(8),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromRGBO(250, 204, 21, 1), elevation: 0),
                      onPressed: () {},
                      child: Row(children: [
                        const Icon(Icons.star, color: Color.fromRGBO(113, 63, 18, 1)),
                        const Gap(4),
                        Text(movie.votePercent,
                            style: const TextStyle(color: Color.fromRGBO(113, 63, 18, 1))),
                      ]),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class CrewItem extends StatelessWidget {
  final String job;
  final String name;
  const CrewItem({super.key, required this.job, required this.name});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(job, style: const TextStyle(fontSize: 12, color: Color.fromRGBO(113, 116, 125, 1))),
        Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
      ],
    );
  }
}

class _InfoTile extends StatelessWidget {
  final String label;
  final String value;
  const _InfoTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 13, color: Color.fromRGBO(113, 116, 125, 1))),
        Text(value.isEmpty ? '-' : value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
      ],
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final dynamic review;
  const _ReviewCard({required this.review});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: const Color.fromRGBO(63, 85, 198, 0.1)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: const Color.fromRGBO(63, 85, 198, 1),
                child: Text(review.author.isNotEmpty ? review.author[0].toUpperCase() : '?',
                    style: const TextStyle(color: Colors.white)),
              ),
              const Gap(8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(review.author, style: const TextStyle(fontWeight: FontWeight.w600)),
                    Text(review.dateLabel,
                        style: const TextStyle(fontSize: 12, color: Color.fromRGBO(113, 116, 125, 1))),
                  ],
                ),
              ),
              if (review.rating > 0)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(250, 204, 21, 1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(children: [
                    const Icon(Icons.star, size: 12, color: Colors.black),
                    const Gap(4),
                    Text(review.rating.toStringAsFixed(1),
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                  ]),
                ),
            ],
          ),
          const Gap(12),
          Text(review.content,
              maxLines: 6,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 13, color: Color.fromRGBO(113, 116, 125, 1))),
        ],
      ),
    );
  }
}