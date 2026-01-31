import 'package:flutter/material.dart';
import 'package:weather_app/WeatherAppPage.dart';


void main(){
 runApp(WeatherApp());
}

class  WeatherApp extends StatelessWidget {
    const WeatherApp({super.key});

     @override
      Widget build(BuildContext context){
        return MaterialApp(
          title: 'weather app',
          theme: ThemeData.light(useMaterial3: true) ,
          debugShowCheckedModeBanner: false,
           home: const Weatherapppage(),
        );
      }
}
