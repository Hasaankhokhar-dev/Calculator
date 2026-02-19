import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String firstNumber = "";
  String secondNumber = "";
  String operator = "";
  String userInput = "";
  String result = "";

  TextEditingController inputController = TextEditingController();
  TextEditingController resultController = TextEditingController();

  void buttonPressed(String value) {
    setState(() {
      if (value == 'C') {
        firstNumber = "";
        secondNumber = "";
        operator = "";
        userInput = "";
        result = "";

        inputController.text = "";
        resultController.text = "";
      }

      else if (value == '+' || value == '-' || value == '*' || value == '/') {
        if (firstNumber.isNotEmpty) {
          operator = value;
          userInput = firstNumber + operator;
          inputController.text = userInput;
        }
      }

      else if (value == "=") {
        calculateResult();
      }

      else {
        if (operator.isEmpty) {
          firstNumber += value;
        } else {
          secondNumber += value;
        }
        userInput = firstNumber + operator + secondNumber;
        inputController.text = userInput;
      }
    });
  }

  void calculateResult() {
    double num1 = double.tryParse(firstNumber) ?? 0;
    double num2 = double.tryParse(secondNumber) ?? 0;
    double res = 0;

    if (operator == '+') res = num1 + num2;
    if (operator == '-') res = num1 - num2;
    if (operator == '*') res = num1 * num2;
    if (operator == '/') res = num1 / num2;

    result = res.toString();
    resultController.text = result;
    firstNumber = result;
    secondNumber = "";
    operator = "";
    userInput = firstNumber;
    inputController.text = userInput;


  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Text('Calculator'),
      ),
      body: Column(
        children: [
          TextField(
            controller: inputController,
            decoration: InputDecoration(labelText: "Input"),
          ),
          SizedBox(height: 10),
          TextField(
            controller: resultController,
            decoration: InputDecoration(labelText: "Result"),
          ),
          SizedBox(height: 20),
          Row(children: [btn("7"), btn("8"), btn("9"), btn("/")]),
          SizedBox(height: 10),
          Row(children: [btn("4"), btn("5"), btn("6"), btn("*")]),
          SizedBox(height: 10),
          Row(children: [btn("1"), btn("2"), btn("3"), btn("+")]),
          SizedBox(height: 10),
          Row(children: [btn("0"), btn("C"), btn("="), btn("-")]),
        ],
      ),
    );
  }

  Widget btn(String value) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.all(4),
        child: ElevatedButton(
          onPressed: () {
            buttonPressed(value);
          },
          child: Text(value, style: TextStyle(fontSize: 22)),
        ),
      ),
    );
  }
}
