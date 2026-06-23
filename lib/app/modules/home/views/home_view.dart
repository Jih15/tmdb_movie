import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'package:get/get.dart';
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
            Gap(16),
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
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              // Trending
              _buildTitle(
                leading: 'Trending',
                subLeading: 'Hari ini',
                onPressed: () {
                  Get.toNamed(Routes.TRENDING);
                },
              ),
              Gap(16),
              SizedBox(height: 272, child: _buildCarousel()),
              Gap(24),

              // Baru Rilis
              _buildTitle(
                leading: 'Baru Rilis',
                subLeading: 'Oktober',
                onPressed: () {
                  Get.toNamed(Routes.RELEASE);
                },
              ),
              Gap(16),
              SizedBox(height: 240, child: _buildHorizontalListView()),
              Gap(24),

              // Rating Tertinggi
              _buildTitle(leading: 'Rating Tertinggi', onPressed: () {}),
              Gap(16),
              SizedBox(height: 272, child: _buildCarousel()),
              Gap(24),

              // Kategori
              _buildTitle(
                leading: 'Jelajahi Film & Serial TV',
                onPressed: () {},
              ),
              Gap(16),
              _buildGenre(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCarousel() {
    return ListView(
      scrollDirection: Axis.horizontal,
      children: [
        Container(
          width: 320,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(16)),
            color: Colors.transparent,
            border: Border.all(color: Color.fromRGBO(63, 85, 198, 0.1)),
          ),
          child: Column(
            // mainAxisAlignment: .start,
            crossAxisAlignment: .start,
            children: [
              ClipRRect(
                borderRadius: BorderRadiusGeometry.all(Radius.circular(16)),
                child: SizedBox(
                  width: double.infinity,
                  child: Image.asset('assets/images/thumbnail.png'),
                ),
              ),
              Padding(
                padding: EdgeInsetsGeometry.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      'Joker: Folie à Deux',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'While struggling with his dual identity, Arthur Fleck not only stumbles upon true love, but also finds the...',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                        color: Color.fromRGBO(113, 116, 125, 1),
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      softWrap: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Gap(12),
        Container(width: 320, color: Colors.blue),
        Gap(12),
        Container(width: 320, color: Colors.green),
      ],
    );
  }

  Widget _buildHorizontalListView() {
    return ListView(
      scrollDirection: Axis.horizontal,
      children: [
        Container(
          width: 160,
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(16)),
            child: Stack(
              children: [
                Image.asset('assets/images/thumbnail2.png'),
                Positioned(
                  bottom: 12, // jarak dari bawah
                  left: 12, // jarak dari kiri
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(250, 204, 21, 1),
                      borderRadius: BorderRadius.all(Radius.circular(16)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      child: Text(
                        '65%',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Gap(12),
        Container(width: 160, color: Colors.blue),
        Gap(12),
        Container(width: 160, color: Colors.green),
      ],
    );
  }

  Widget _buildGenre() {
    final List<String> genres = [
      'Action',
      'Drama',
      'Comedy',
      'Thriller',
      'Sci-Fi',
      'Romance',
      'Horror',
      'Fantasy',
      'Animation',
      'Documentary',
      'Adventure',
      'Mystery',
    ];

    return SizedBox(
      width: double.infinity,
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        alignment: WrapAlignment.start,
        children: genres.map((genre) {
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
                genre,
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
}

class _buildTitle extends StatelessWidget {
  final String leading;
  final String subLeading;
  final VoidCallback onPressed;
  const _buildTitle({
    super.key,
    required this.leading,
    this.subLeading = '',
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Row(
          crossAxisAlignment: .end,
          children: [
            Text(
              leading,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            Gap(2),
            Text(
              subLeading,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: Color.fromRGBO(113, 116, 125, 1),
              ),
            ),
          ],
        ),
        GestureDetector(
          onTap: onPressed,
          child: Row(
            mainAxisSize: .min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Lihat Semua',
                style: TextStyle(
                  color: Color.fromRGBO(63, 85, 198, 1),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  height: 0.2,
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
