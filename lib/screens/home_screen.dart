import 'dart:developer';

import 'package:cities_challenge/hotels.dart';
import 'package:cities_challenge/models/hotel_model.dart';
import 'package:cities_challenge/widgets/hotel_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:vector_math/vector_math.dart' as vector;

import '../widgets/search_field_widget.dart';
import 'hotel_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  PageController pageViewController = PageController(viewportFraction: 0.85);
  double page = 0.0;
  AnimationController? animationController;

  _listenController(){
    setState(() {
      page = pageViewController.page!;
    });
  }

  @override
  void initState() {
    pageViewController.addListener(_listenController);
    animationController = AnimationController(vsync: this,duration: Duration(milliseconds: 700),
        reverseDuration: Duration(milliseconds: 1500),
    );
    super.initState();
  }

  @override
  void dispose() {
    pageViewController.removeListener(_listenController);
    pageViewController.dispose();
    animationController!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context)!.size;

    return SafeArea(
      child: Stack(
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
            body: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                    SearchFieldWidget(animation: animationController!,),
                    SizedBox(height: 20,),
                    Expanded(child: PageView.builder(
                        itemCount : hotels.length,
                        controller: pageViewController,
                        itemBuilder: (context,index){
                          double percent = (index -  page).abs();
                          double factor = pageViewController.position.userScrollDirection == ScrollDirection.forward ? 1.0 : -1.0;
                          double opacity = (1- percent).clamp(0.7, 1.0);

                          return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5.0),
                        child: Transform(
                          transform: Matrix4.identity()..setEntry(3, 2,0.001)..rotateY( vector.radians(factor * 45 * percent)),
                          child: Opacity(
                            opacity: opacity,
                            child: GestureDetector(
                                onVerticalDragUpdate: (details){
                                  if(details.primaryDelta! < -7.0){
                                    swipeToDetailsPage(hotels[index]);
                                  }
                                },
                                child: HotelWidget(hotel : hotels[index],index: index,)),
                          ),
                        ),
                      );
                    }))
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void swipeToDetailsPage(HotelModel hotel) async {
    animationController!.forward();
    await Navigator.push(context, PageRouteBuilder(
      transitionDuration: Duration(milliseconds: 1500),
        reverseTransitionDuration: Duration(milliseconds: 1200),
        pageBuilder: (context,animation,_){
      return FadeTransition(
        opacity: animation,
      child: HotelDetailsScreen(hotel : hotel),);
    }));
    animationController!.reverse();
  }
}
