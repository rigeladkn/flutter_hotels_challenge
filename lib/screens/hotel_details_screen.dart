import 'package:hotels_challenge/models/hotel_model.dart';
import 'package:flutter/material.dart';

import '../widgets/hotel_widget.dart';

class HotelDetailsScreen extends StatelessWidget {
  HotelModel hotel;
  HotelDetailsScreen({required this.hotel});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context)!.size;

    return Stack(
      children: [
        Container(
          height: size.height,
          width: size.width,
          decoration: BoxDecoration(
              gradient: LinearGradient(
                  colors: [
                    Colors.blue.withValues(alpha: 0.4),
                    Colors.blueGrey.withValues(alpha: 0.85),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter
              )
          ),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          body: HotelWidget(hotel: hotel, isDetailsScreen : true, ),
        ),
      ],
    );
  }
}
