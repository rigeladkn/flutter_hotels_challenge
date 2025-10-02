import 'dart:developer';

import 'package:flutter/material.dart';

class SearchFieldWidget extends AnimatedWidget{
  AnimationController animation;
  SearchFieldWidget({required this.animation}):super(listenable: animation);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context)!.size;
    double value = 1 - animation.value;
    log(value.toString());
    return Container(
        decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(20)
        ),
        padding: EdgeInsets.only(left: 15),
        height: 40,
        width: size.width * value,
        child: value < 0.5 ? SizedBox() :  Row(
          children: [
            Icon(Icons.search,color: Colors.white,size: 15,),
            Padding(
              padding: const EdgeInsets.only(left: 15.0),
              child: Text('Search hotel..', style: TextStyle(
                  fontSize: 13, fontWeight: FontWeight.w600,color: Colors.white
              ),),
            ),
          ],
        ));
  }

}
