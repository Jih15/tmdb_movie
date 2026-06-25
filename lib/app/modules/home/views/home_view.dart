import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:tmdb_movie/app/data/models/movie_model.dart';
import 'package:tmdb_movie/app/routes/app_pages.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        shadowColor: Colors.transparent,
        surfaceTintColor: Colors.white,
        elevation: 0,
        titleSpacing: 0,
        title: Row(
          children: [
            const Gap(16),
            SizedBox(width: 40, child: Image.asset('assets/images/logo.png')),
            const SizedBox(width: 8),
            const Text('TMDB', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_outlined,
              color: Color.fromRGBO(63, 85, 198, 1),
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.search_outlined,
              color: Color.fromRGBO(63, 85, 198, 1),
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: controller.fetchAll,
        color: const Color.fromRGBO(63, 85, 198, 1),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Trending
              _SectionTitle(
                leading: 'Trending',
                subLeading: 'Hari ini',
                onPressed: () => Get.toNamed(Routes.TRENDING),
              ),
              const Gap(16),
              Obx(
                () => controller.isLoadingTrending.value
                    ? _buildCarouselSkeleton()
                    : SizedBox(
                        height: 272,
                        child: _buildCarousel(controller.trendingMovies),
                      ),
              ),
              const Gap(24),

              // Baru Rilis
              _SectionTitle(
                leading: 'Baru Rilis',
                subLeading: _currentMonthLabel(),
                onPressed: () => Get.toNamed(Routes.RELEASE),
              ),
              const Gap(16),
              Obx(
                () => controller.isLoadingNowPlaying.value
                    ? _buildHorizontalSkeleton()
                    : SizedBox(
                        height: 240,
                        child: _buildHorizontalListView(
                          controller.nowPlayingMovies,
                        ),
                      ),
              ),
              const Gap(24),

              // Rating Tertinggi
              _SectionTitle(leading: 'Rating Tertinggi', onPressed: () {}),
              const Gap(16),
              Obx(
                () => controller.isLoadingTopRated.value
                    ? _buildCarouselSkeleton()
                    : SizedBox(
                        height: 272,
                        child: _buildCarousel(controller.topRatedMovies),
                      ),
              ),
              const Gap(24),

              // Genre
              const _SectionTitle(leading: 'Jelajahi Film & Serial TV'),
              const Gap(16),
              Obx(
                () => controller.isLoadingGenres.value
                    ? const SizedBox(
                        height: 48,
                        child: Center(child: CircularProgressIndicator()),
                      )
                    : _buildGenre(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCarousel(List<MovieModel> movies) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      itemCount: movies.length,
      separatorBuilder: (_, __) => const Gap(12),
      itemBuilder: (_, i) {
        final movie = movies[i];
        return GestureDetector(
          onTap: () {
            Get.toNamed(
              Routes.DETAIL,
              arguments: {'id': movie.id, 'mediaType': movie.mediaType},
            );
          },
          child: Container(
            width: 320,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color.fromRGBO(63, 85, 198, 0.1)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Poster
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                  child: movie.backdropUrl.isNotEmpty
                      ? Image.network(
                          movie.backdropUrl,
                          width: double.infinity,
                          height: 180,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => _posterPlaceholder(),
                        )
                      : _posterPlaceholder(),
                ),
                // Info
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              movie.title,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const Gap(8),
                          _VoteBadge(percent: movie.votePercent),
                        ],
                      ),
                      const Gap(4),
                      Text(
                        movie.overview.isNotEmpty
                            ? movie.overview
                            : 'Tidak ada deskripsi',
                        style: const TextStyle(
                          fontSize: 11,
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
      },
    );
  }

  Widget _buildHorizontalListView(List<MovieModel> movies) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      itemCount: movies.length,
      separatorBuilder: (_, __) => const Gap(12),
      itemBuilder: (_, i) {
        final movie = movies[i];
        return GestureDetector(
          onTap: () {
            Get.toNamed(
              Routes.DETAIL,
              arguments: {'id': movie.id, 'mediaType': movie.mediaType},
            );
          },
          child: SizedBox(
            width: 160,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  movie.posterUrl.isNotEmpty
                      ? Image.network(
                          movie.posterUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => _posterPlaceholder(),
                        )
                      : _posterPlaceholder(),
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.6),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 12,
                    left: 12,
                    child: _VoteBadge(percent: movie.votePercent),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
  Widget _buildGenre() {
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: controller.genres.map((genre) {
          return GestureDetector(
            onTap: () {},
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color.fromRGBO(63, 85, 198, 0.2),
                ),
              ),
              child: Text(
                genre.name,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: Colors.black87,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildCarouselSkeleton() {
    return SizedBox(
      height: 272,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: 3,
        separatorBuilder: (_, __) => const Gap(12),
        itemBuilder: (_, __) => _SkeletonBox(width: 320, height: 272),
      ),
    );
  }

  Widget _buildHorizontalSkeleton() {
    return SizedBox(
      height: 240,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: 4,
        separatorBuilder: (_, __) => const Gap(12),
        itemBuilder: (_, __) => _SkeletonBox(width: 160, height: 240),
      ),
    );
  }

  Widget _posterPlaceholder() {
    return Container(
      width: double.infinity,
      height: 180,
      color: const Color.fromRGBO(63, 85, 198, 0.08),
      child: const Icon(
        Icons.movie_outlined,
        color: Color.fromRGBO(63, 85, 198, 0.3),
        size: 48,
      ),
    );
  }

  String _currentMonthLabel() {
    const months = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember',
    ];
    return months[DateTime.now().month - 1];
  }
}

class _SectionTitle extends StatelessWidget {
  final String leading;
  final String subLeading;
  final VoidCallback? onPressed;

  const _SectionTitle({
    required this.leading,
    this.subLeading = '',
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              leading,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            if (subLeading.isNotEmpty) ...[
              const Gap(4),
              Text(
                subLeading,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: Color.fromRGBO(113, 116, 125, 1),
                ),
              ),
            ],
          ],
        ),
        if (onPressed != null)
          GestureDetector(
            onTap: onPressed,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Text(
                  'Lihat Semua',
                  style: TextStyle(
                    color: Color.fromRGBO(63, 85, 198, 1),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Gap(4),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16,
                  color: Color.fromRGBO(63, 85, 198, 1),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _VoteBadge extends StatelessWidget {
  final String percent;
  const _VoteBadge({required this.percent});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color.fromRGBO(250, 204, 21, 1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        percent,
        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700),
      ),
    );
  }
}

class _SkeletonBox extends StatelessWidget {
  final double width;
  final double height;
  const _SkeletonBox({required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(16),
      ),
    );
  }
}
