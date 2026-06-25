import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'package:get/get.dart';
import 'package:tmdb_movie/app/widget/custom_button.dart';

import '../controllers/detail_controller.dart';

class DetailView extends GetView<DetailController> {
  const DetailView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: const Text('DetailView'),
      //   centerTitle: true,
      // ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: .start,
          children: [
            _buildCover(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    'Gambaran Umum',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700
                    ),
                  ),
                  Gap(8),
                  Text(
                    'While struggling with his dual identity, Arthur Fleck not only stumbles upon true love, but also finds the music thats always been inside him.',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: Color.fromRGBO(113, 116, 125, 1)
                    ),
                  ),
                  Gap(8),
                  Divider(
                  ),
                  GridView.count(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    childAspectRatio: 3,
                    crossAxisSpacing: 0,
                    mainAxisSpacing: 0,
                    children: [
                      CrewItem(
                        job: 'Director, Writer',
                        name: 'Todd Phillips',
                      ),
                      CrewItem(
                        job: 'Characters',
                        name: 'Bob Kane',
                      ),
                      CrewItem(
                        job: 'Characters',
                        name: 'Bill Finger',
                      ),
                      CrewItem(
                        job: 'Characters',
                        name: 'Bruce Timm',
                      ),
                      CrewItem(
                        job: 'Characters',
                        name: 'Paul Dini',
                      ),
                      CrewItem(
                        job: 'Characters',
                        name: 'Jerry Robinson',
                      ),
                      CrewItem(
                        job: 'Writer',
                        name: 'Scott Silver',
                      ),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildCover() {
    return Stack(
      children: [
        Image.asset(
          'assets/images/detail.png',
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        // gradient biar teks putih tetap terbaca di atas gambar terang
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withOpacity(0.7),
                ],
              ),
            ),
          ),
        ),
        // Tombol back
        Positioned(
          top: 16,
          left: 16,
          child: SafeArea(
            child: GestureDetector(
              onTap: () => Get.back(),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.black.withOpacity(0.3),
                ),
                child: const Icon(
                  Icons.arrow_back,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Joker: Folie à Deux',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const Text(
                  'Drama, Kejahatan, Cerita Seru',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: Colors.white,
                  ),
                ),
                const Gap(4),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 16,
                      child: Image.asset('assets/icon/certification.png'),
                    ),
                    const Gap(4),
                    const Text(
                      '15/12/2023 (ID)',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: Colors.white,
                      ),
                    ),
                    const Gap(8),
                    const Icon(
                      Icons.circle,
                      size: 8,
                      color: Colors.white,
                    ),
                    const Gap(8),
                    const Text(
                      '2 jam 18 menit',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const Gap(8),
                Row(
                  children: [
                    SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromRGBO(63, 85, 198, 1),
                          elevation: 0,
                        ),
                        onPressed: () {},
                        child: const Row(
                          children: [
                            Icon(
                              Icons.play_arrow_rounded,
                              size: 24,
                              color: Colors.white,
                            ),
                            Gap(4),
                            Text(
                              'Lihat Trailer',
                              style: TextStyle(fontSize: 13, color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Gap(8),
                    SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white38,
                          elevation: 0,
                        ),
                        onPressed: () {},
                        child: const Row(
                          children: [
                            Icon(
                              Icons.add,
                              size: 24,
                              color: Colors.white,
                            ),
                            Gap(4),
                            Text(
                              'Watchlist',
                              style: TextStyle(fontSize: 13, color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Gap(8),
                    SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromRGBO(250, 204, 21, 1),
                          elevation: 0,
                        ),
                        onPressed: () {},
                        child: const Row(
                          children: [
                            Icon(
                              Icons.star,
                              size: 24,
                              color: Color.fromRGBO(113, 63, 18, 1),
                            ),
                            Gap(4),
                            Text(
                              '58%',
                              style: TextStyle(
                                fontSize: 13,
                                color: Color.fromRGBO(113, 63, 18, 1),
                              ),
                            ),
                          ],
                        ),
                      ),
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

  const CrewItem({
    super.key,
    required this.job,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          job,
          style: const TextStyle(
            fontSize: 12,
            color: Color.fromRGBO(113, 116, 125, 1),
          ),
        ),
        const Gap(0),
        Text(
          name,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}