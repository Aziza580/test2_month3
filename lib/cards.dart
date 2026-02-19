import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class FindPairGame extends StatefulWidget {

  const FindPairGame({super.key});

  @override
  State<FindPairGame> createState() => _FindPairGame();
}

class _FindPairGame extends State<FindPairGame> {

  String resultText = '';
  int? firrstIndex;
  int? secondIndex;
  bool gameOver = false;
  int errors = 0;


//Массив значений карточек
  List<int> cards = [1, 2, 1, 2];

//Список открытых карточек
  List<bool> isOpen = [false, false, false, false];

  void onCardTap(int index) {
    setState(() {
      isOpen[index] = true;
    });
    if (firrstIndex == null) {
      firrstIndex = index;
    } else {
      secondIndex = index;
      checkkMatch();
    }
    if (gameOver = true) return;
  }

//Карточки
  Widget buildCard(int index) {
  return GestureDetector(
            /* GestureDetector — это невидимый виджет,
               предназначенный для обнаружения действий пользователя: 
              нажатий, свайпов, перетаскиваний, масштабирования и других жестов.
            */
            onTap: () => onCardTap(index),
            child: Container(
              width: 80,
              height: 150,
              color: isOpen[index] ? getColor(cards[index]) : Colors.white,
            ),
          );
  }
  
  @override
  Widget build(BuildContext context) {
   return MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      body: Column(
      children:[ 
        Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          buildCard(0),
          SizedBox(width: 10),
          buildCard(1),
        ],
      ),
      SizedBox(height: 20),

      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          buildCard(2),
          SizedBox(width: 10),
          buildCard(3),
        ],
      ),
      SizedBox(height: 25),
      Text(resultText),
      ],
    ),
    ),
   );
  }
  Color getColor(int value) {
    if (value == 1) return Colors.blue;
    return Colors.red;
  }

//Проверяем пары карточек
  void checkkMatch() {
    if(cards[firrstIndex!] == cards[secondIndex!]) {
      setState(() {
        resultText = 'Успешно!';
      });
    } else {
      errors++;
      Future.delayed(Duration(seconds: 1), () {
        setState(() {
          isOpen[firrstIndex!] = false;
          isOpen[secondIndex!] = false;
        });
      });
    }
    if (errors == 2) {
      setState(() {
        resultText ='У вас не осталось попыток';
        gameOver = true;
      });
    }

    //Сбрасываем
     firrstIndex = null;
     secondIndex = null;
  }
}
