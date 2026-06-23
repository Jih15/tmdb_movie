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
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Row(
                children: [
                  CustomButton(
                    label: 'Semua', 
                    onPressed: (){}, 
                    borderColor: Colors.transparent,
                  ),
                  Gap(8),
                  CustomButton(
                    label: 'Film', 
                    onPressed: (){}, 
                    backgroundColor: Color.fromRGBO(229, 233, 250, 1),
                    borderColor: const Color.fromARGB(0, 224, 236, 255),
                    textColor: Color.fromRGBO(63, 85, 198, 1),
                  ),
                  Gap(8),
                  CustomButton(
                    label: 'Serial TV', 
                    onPressed: (){}, 
                    backgroundColor: Color.fromRGBO(229, 233, 250, 1),
                    borderColor: const Color.fromARGB(0, 224, 236, 255),
                    textColor: Color.fromRGBO(63, 85, 198, 1),
                  ),
                ],
              ),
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
              )
            ],
          ),
        ),
      ),
    );
  }
}
