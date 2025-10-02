import 'package:flutter/material.dart';

import '../hotels.dart';
import '../models/hotel_model.dart';

class HotelWidget extends StatelessWidget {
  HotelModel hotel;
  int? index;
  bool? isDetailsScreen;
  HotelWidget({required this.hotel, this.index,this.isDetailsScreen=false});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          flex : 2,
          child: Stack(
            children: [
              Positioned.fill(
                child:   Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
                  elevation: 4,
                  child: Hero(
                      tag: 'hotel_${hotel.name}',
                      child: Image.asset(hotel.image,fit: BoxFit.fill,)),
                ),
              ),
              isDetailsScreen! ? Positioned(
                  top: 40,
                  left: 10,
                  child: IconButton(onPressed: (){
                    Navigator.pop(context);
                  }, icon: CircleAvatar(
                      backgroundColor: Colors.black54,
                      radius: 20,
                      child: Icon(Icons.arrow_back,color: Colors.white,)))) : Positioned(
                  child: Container(
                    padding : EdgeInsets.symmetric(horizontal : 10, vertical : 5),
                    decoration : BoxDecoration(color: Colors.black54,borderRadius: BorderRadius.circular(15)),
                    child: Row(
                      children: [
                        Icon(Icons.location_on,color: Colors.white,size: 15,),
                        SizedBox(width: 2,),
                        Text(hotel.town, style: TextStyle(
                            fontSize: 13, fontWeight: FontWeight.w600,color: Colors.white
                        ),),
                      ],
                    ),
                  ),
                  right: 10,top: 10)
            ],
          ),
        ),
        isDetailsScreen! ? SizedBox(height: 0,) : SizedBox(height: 50,child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(hotels.length, (i){
            return Padding(
              padding: const EdgeInsets.all(3.0),
              child: CircleAvatar(backgroundColor: index == i ? Colors.orange : Colors.white,radius: index == i ? 4 : 2,),
            );
          }),
        ),),
        Expanded(
          flex: 6,
          child: Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(hotel.name, style: TextStyle(
                      fontSize: 25, fontWeight: FontWeight.w500
                  ),),
                  SizedBox(height: 20,),
                  Row(
                    children: [
                      Icon(Icons.location_on,size: 15,),
                      SizedBox(width: 2,),
                      Text("${hotel.country} (${hotel.town})", style: TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w600,
                      ),),
                    ],
                  ),
                  SizedBox(height: 20,),
                  Expanded(
                    flex: 6,
                    child: Text(hotel.description,
                      textAlign: TextAlign.justify,
                      maxLines: 10,
                      style: TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w400,
                        color: Colors.black,
                        overflow: TextOverflow.ellipsis,
                        height: 1.5,

                      ),),
                  ),
                  isDetailsScreen! ? Column(
                    children: [
                      MaterialButton(
                          elevation: 1,
                          height: 42,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          color: Colors.blue,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.call,color: Colors.white,),
                              SizedBox(width: 10,),
                              Text('Contacter', style: TextStyle(
                                  fontSize: 15, fontWeight: FontWeight.w700,color: Colors.white
                              ),),
                            ],
                          ),
                          onPressed: (){

                          }),
                      SizedBox(height: 30,),
                    ],
                  ) : Spacer(),
                  Row(
                    children: [
                      Text(hotel.likes.toString(), style: TextStyle(
                          fontSize: 14, fontWeight: FontWeight.w600
                      ),),
                      SizedBox(width: 3,),
                      Icon(Icons.favorite,color: Colors.red,),
                      Spacer(),
                      Text(hotel.stars.toString(), style: TextStyle(
                          fontSize: 14, fontWeight: FontWeight.w600
                      ),),
                      SizedBox(width: 3,),
                      Icon(Icons.star,color: Colors.amber[700],),
                    ],
                  )
                ],
              ),
            ),
          ),
        )
      ],
    );
  }
}
