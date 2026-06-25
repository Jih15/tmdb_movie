import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'package:get/get.dart';
import 'package:tmdb_movie/app/widget/custom_button.dart';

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
            child: Obx(() => Row(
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
          // const Gap(8),
          Gap(240),
          SizedBox(
            height: 220,
            child: Image.asset('assets/images/empty.png'),
          ),
          Gap(24),
          Text(
            'Watchlistmu masih kosong.\n Yuk, tambahkan yang ingin kamu tonton!',
            style: TextStyle(
              fontSize: 14,
              color: Color.fromRGBO(113, 116, 125, 1),
            ),
            textAlign: TextAlign.center,
          ),
          // List
          // Expanded(
          //   child: ListView.separated(
          //     padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          //     itemCount: 5,
          //     separatorBuilder: (_, __) => const Gap(16),
          //     itemBuilder: (context, index) => _buildCard(),
          //   ),
          // ),
        ],
      ),

    );
  }
}
