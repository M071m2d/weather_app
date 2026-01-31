import 'dart:async';
import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/widget_page.dart';
import 'package:http/http.dart' as http;



class Weatherapppage extends StatefulWidget {
  const Weatherapppage({super.key});

  @override
  State<Weatherapppage> createState() => _WeatherapppageState();
}

class _WeatherapppageState extends State<Weatherapppage> {
   
 
 
   Future<Map<String,dynamic>> getcurrentweather () async{
     try {
       //String city='London';
     final res = await http.get(
      Uri.parse(
        'https://api.openweathermap.org/data/2.5/forecast?q=London,uk&APPID=f1396b9cc6e9193eaa231c4985b7c1c8'
        ),
        );
      final data= jsonDecode(res.body);
           if(data['cod']!='200'){
            throw 'unxepected erreur occured';
           }
           return data;
        //temp=data['list'][0]['main']['temp'];
     }
      catch (e) {
       throw 'here';
     }
   }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          centerTitle:true,
          title: const Text('Weather App',style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),),
          actions: [
             IconButton(onPressed: (){
              setState(() { 
                
              });
             }, icon: Icon(Icons.refresh)),
          ],
        ),
        body:  FutureBuilder(
          future: getcurrentweather() ,
          builder: (context,snapshot) {
            if(snapshot.connectionState==ConnectionState.waiting){
              return const Center(child: CircularProgressIndicator.adaptive());
            }
            if(snapshot.hasError){
              return Text('an erreur has occcuered');
            }


            final data =snapshot.data!;
            final currenttemp=data['list'][0]['main']['temp'];
            final currentsky=data['list'][0]['weather'][0]['main'];
            final currentpresure=data['list'][0]['main']['pressure'];
            final currentwind=data['list'][0]['wind']['speed'];
            final currenthumidity=data['list'][0]['main']['humidity'];

            return Padding(
            padding: const EdgeInsets.only(
              left: 10,
              right: 10,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(15),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(
                      sigmaX: 200,
                      sigmaY: 200,),
                      child: Card(
                        //color: const Color.fromARGB(255, 68, 78, 83),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(10),
                        ),
                        elevation: 20,
                         child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              Text('$currenttemp° k ', style: TextStyle(fontWeight: FontWeight.bold , fontSize: 20,),),
                              SizedBox(height: 5,),
                              Icon(
                                currentsky=='Clouds' || currentsky=='Rain'? Icons.cloud : Icons.sunny
                               , size: 90,),
                              SizedBox(height: 5,),
                              Text('$currentsky',style: TextStyle(fontSize: 15),),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10,),
                Align(
                  alignment: Alignment.topLeft,
                  child: Text('Weather Forcast',style: TextStyle(fontSize: 20 , fontWeight: FontWeight.bold ))
                  ),
                  SizedBox(
                        height: 100,
                         child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: 7,
                          itemBuilder: (context,index){
                            final time=DateTime.parse(data['list'][index+1]['dt_txt']);
                             return WeatherForecast(
                              hour: DateFormat.j().format(time),
                              degree: data['list'][index+1]['main']['temp'].toString(),
                              icon: data['list'][index+1]['weather'][0]['main'].toString()=='Clouds'|| data['list'][1]['weather'][0]['main'].toString()=='Rain' ?Icons.cloud : Icons.sunny ,
                              );
                          }
                          ),
                          ),
                const SizedBox(height: 20,),
                Text('   Additional Informations ',style: TextStyle(fontWeight: FontWeight.bold , fontSize: 17),),
                Row(
                  children: [
                    AddInfo(
                    icon: Icons.water_drop,
                    txt: 'humidity',
                    num: '$currenthumidity',
                  ),
                  AddInfo(
                    icon: Icons.air,
                    txt: 'wind speed',
                    num: '$currentwind',
                  ),
                  AddInfo(
                    icon: Icons.beach_access,
                    txt: 'pressure',
                    num: '$currentpresure',
                  ),
                  ],
                ),
                    ],
            ),
          );
          },
        )
    );
  }
}