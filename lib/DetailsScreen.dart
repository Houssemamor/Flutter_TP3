import 'package:flutter/material.dart';
import 'package:flutter_application_10/Movie.dart';

class Detailsscreen extends StatelessWidget {
  Movie mv ;
  Detailsscreen({super.key, required this.mv});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(title: Text(mv.title),
      centerTitle: true,),
      
        body: Column(
          children: [
            SizedBox(
              width: double.infinity,
              height: 300,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(mv.imageUrl,fit: BoxFit.cover,),
              ),
            ),
            SizedBox(height: 25,),
            Padding(padding: EdgeInsets.all(12),
            child: Text(mv.title,style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold
            ),),),
            SizedBox(height: 25,),
            Padding(padding: EdgeInsets.all(12),
            child: Text(mv.description,style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.normal
            ),),)
          ],
        ),
      
    );
  }
}