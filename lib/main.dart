import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const XylophoneApp());
}

class XylophoneApp extends StatefulWidget {
  const XylophoneApp({super.key});

  @override
  State<XylophoneApp> createState() => _XylophoneAppState();
}

class _XylophoneAppState extends State<XylophoneApp> {
  void playsound(int soundNumber) async {
    final player = AudioPlayer();
    await player.play(AssetSource('note$soundNumber.wav'));
  }

  Expanded buildkey({required int SoundNumber,required Color color }){
    return Expanded(
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.zero,
          ),

        ),

        onPressed: () {
           playsound(SoundNumber);
        },

        child: Text('Click me'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
             buildkey(color: Colors.red,SoundNumber : 1,),
              buildkey(color: Colors.orange,SoundNumber : 2,),
              buildkey(color: Colors.yellow,SoundNumber : 3,),
              buildkey(color: Colors.green,SoundNumber : 4,),
              buildkey(color: Colors.teal,SoundNumber : 5,),
              buildkey(color: Colors.blue,SoundNumber : 6,),
              buildkey(color: Colors.purple,SoundNumber : 7,),

            ],
          ),
        ),
      ),
    );
  }
}
