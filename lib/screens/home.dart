import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String historyText = '';
  String displayText = '0';

  double firstNumber = 0;
  double secondNumber = 0;
  String operator = '';

  void numClick(String btnText) {
    setState(() {
      if (btnText == 'C') {
        displayText = '0';
        historyText = '';
        firstNumber = 0;
        secondNumber = 0;
        operator = '';
      }
      else if (btnText == '+' || btnText == '-' || btnText == '×' || btnText == '÷') {
        firstNumber = double.parse(displayText);
        operator = btnText;

        historyText = '$displayText $operator';
        displayText = '0';
      }
      else if (btnText == '%') {
        double currentNum = double.parse(displayText);
        displayText = (currentNum / 100).toString();

        if (displayText.endsWith('.0')) {
          displayText = displayText.substring(0, displayText.length - 2);
        }
      }
      else if (btnText == '=') {
        secondNumber = double.parse(displayText);

        historyText = '$historyText $displayText =';

        if (operator == '+') displayText = (firstNumber + secondNumber).toString();
        if (operator == '-') displayText = (firstNumber - secondNumber).toString();
        if (operator == '×') displayText = (firstNumber * secondNumber).toString();
        if (operator == '÷') {
          displayText = secondNumber != 0 ? (firstNumber / secondNumber).toString() : 'Error';
        }

        if (displayText.endsWith('.0')) {
          displayText = displayText.substring(0, displayText.length - 2);
        }
      }
      else {
        if (displayText == '0') {
          displayText = btnText;
        } else {
          displayText += btnText;
        }
      }
    });
  }

  Widget calcButton(String btnText, Color btnColor, Color txtColor) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        shape: const CircleBorder(),
        backgroundColor: btnColor,
        padding: const EdgeInsets.all(20),
      ),
      onPressed: () => numClick(btnText),
      child: Text(
        btnText,
        style: TextStyle(fontSize: 30, color: txtColor, fontWeight: FontWeight.bold),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    historyText,
                    style: const TextStyle(color: Colors.grey, fontSize: 30, fontWeight: FontWeight.w400),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    displayText,
                    style: const TextStyle(color: Colors.white, fontSize: 60, fontWeight: FontWeight.w300),
                  ),
                ],
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                calcButton('C', Colors.grey, Colors.black),
                calcButton('(', Colors.grey[850]!, Colors.white),
                calcButton(')', Colors.grey[850]!, Colors.white),
                calcButton('÷', Colors.orange, Colors.white),
              ],
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                calcButton('7', Colors.grey[850]!, Colors.white),
                calcButton('8', Colors.grey[850]!, Colors.white),
                calcButton('9', Colors.grey[850]!, Colors.white),
                calcButton('×', Colors.orange, Colors.white),
              ],
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                calcButton('4', Colors.grey[850]!, Colors.white),
                calcButton('5', Colors.grey[850]!, Colors.white),
                calcButton('6', Colors.grey[850]!, Colors.white),
                calcButton('-', Colors.orange, Colors.white),
              ],
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                calcButton('1', Colors.grey[850]!, Colors.white),
                calcButton('2', Colors.grey[850]!, Colors.white),
                calcButton('3', Colors.grey[850]!, Colors.white),
                calcButton('+', Colors.orange, Colors.white),
              ],
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                calcButton('0', Colors.grey[850]!, Colors.white),
                calcButton('.', Colors.grey[850]!, Colors.white),
                calcButton('%', Colors.grey[850]!, Colors.white),
                calcButton('=', Colors.orange, Colors.white),
              ],
            ),
            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}