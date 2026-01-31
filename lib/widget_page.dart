import 'package:flutter/material.dart';


class WeatherForecast extends StatelessWidget {
      
      final String hour;
      final IconData icon;
      final String degree;

       const WeatherForecast({
        super.key,
        required this.hour,
        required this.degree,
        required this.icon,
       });
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      width: 90,
      child: Card(
        child: Column(
          children: [
            Text(hour,style: TextStyle(fontWeight: FontWeight.bold),),
            SizedBox(height: 5,),
            Icon(icon , size: 35,),
            SizedBox(height: 5,),
            Text(degree,style: TextStyle(fontWeight: FontWeight.w500),),
          ], 
        ),
      ),
    );
  }
}


class AddInfo extends StatelessWidget {
  final IconData icon;
  final String txt;
  final String num;
  
  const AddInfo({
    super.key,
    required this.icon,
    required this.num,
    required this.txt,
  });

  @override
  Widget build(BuildContext context) {
    return  
         Padding(
           padding: const EdgeInsets.only(
            left: 50,
            top: 40
           ),
           child: Container(
            child: Column(
                children: [
                  Icon(icon , size: 30,),
                  SizedBox(height: 7,),
                  Text(num,style: TextStyle(fontWeight: FontWeight.bold),),
                  SizedBox(height: 3,),
                  Text(txt , style: TextStyle(
                    fontWeight: FontWeight.w100,
                    color: Colors.grey,
                  ),)
                ],  
            ),
           ),
         );    
  }
}