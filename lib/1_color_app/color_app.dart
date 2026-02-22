import 'package:flutter/material.dart';
import 'package:w4_practice/1_color_app/counter_model.dart';

enum CardType { red, blue }

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final _counterModel = ColorService();
  int _currentIndex = 0;
  //int redTapCount = 0;
  //int blueTapCount = 0;

  // void _incrementRedTapCount() {
  //   setState(() {
  //     redTapCount++;
  //   });
  // }

  // void _incrementBlueTapCount() {
  //   setState(() {
  //     blueTapCount++;
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _currentIndex == 0
          ? ColorTapsScreen(
              model: _counterModel,
              //redTapCount: redTapCount,
              //blueTapCount: blueTapCount,
              //onRedTap: _incrementRedTapCount,
              //onBlueTap: _incrementBlueTapCount,
            )
          : StatisticsScreen(
              model: _counterModel,
              //redTapCount: redTapCount,
              //blueTapCount: blueTapCount,
            ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.tap_and_play),
            label: 'Taps',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Statistics',
          ),
        ],
      ),
    );
  }
}

class ColorTapsScreen extends StatelessWidget {
  // final int redTapCount;
  // final int blueTapCount;
  // final VoidCallback onRedTap;
  // final VoidCallback onBlueTap;
  final ColorService model;

  const ColorTapsScreen({
    super.key,
    // required this.redTapCount,
    // required this.blueTapCount,
    // required this.onRedTap,
    // required this.onBlueTap,
    required this.model,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Color Taps')),
      body: Column(
        children: [
          // ColorTap(type: CardType.red, tapCount: redTapCount, onTap: onRedTap),
          // ColorTap(
          //   type: CardType.blue,
          //   tapCount: blueTapCount,
          //   onTap: onBlueTap,
          ColorTap(type: CardType.red, model: model),
          ColorTap(type: CardType.blue, model: model),
        ],
      ),
    );
  }
}

class ColorTap extends StatelessWidget {
  final CardType type;
  // final int tapCount;
  // final VoidCallback onTap;
  final ColorService service;
  const ColorTap({
    super.key,
    required this.type,
    // required this.tapCount,
    // required this.onTap,
    required this.service,
  });

  Color get backgroundColor => type == CardType.red ? Colors.red : Colors.blue;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      //onTap: onTap,
      onTap: () => service.increment(type),
      child: Container(
        margin: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(10),
        ),
        width: double.infinity,
        height: 100,
        child: Center(
          // child: Text(
          //   'Taps: $tapCount',
          //   style: TextStyle(fontSize: 24, color: Colors.white),
          // ),
          child: Center(
            child: ListenableBuilder(
              listenable: service,
              builder: (_, _) {
                final tapCount = type == CardType.red
                    ? service.redTapCount
                    : service.blueTapCount;
                return Text(
                  'Taps: $tapCount',
                  style: const TextStyle(fontSize: 24, color: Colors.white),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class StatisticsScreen extends StatelessWidget {
  // final int redTapCount;
  // final int blueTapCount;
  final ColorService model;

  const StatisticsScreen({
    super.key,
    //required this.redTapCount,
    //required this.blueTapCount,
    required this.model,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Statistics')),
      body: Center(
        // child: Column(
        //   mainAxisAlignment: MainAxisAlignment.center,
        //   children: [
        //     Text('Red Taps: $redTapCount', style: TextStyle(fontSize: 24)),
        //     Text('Blue Taps: $blueTapCount', style: TextStyle(fontSize: 24)),
        //   ],
        // ),
        child: ListenableBuilder(
          listenable: model,
          builder: (_, _) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Number of ColorType.red= ${model.redTapCount}',
                style: const TextStyle(fontSize: 24),
                ),
                Text('Number of ColorType.blue= ${model.blueTapCount}',
                style: const TextStyle(fontSize: 24),
                )
              ],
            );
          },
        ),
      ),
    );
  }
}
