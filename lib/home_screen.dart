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
      } else if (value == "+" || value == "-" || value == "*" || value == "/" || value == "x" || value == "÷") {
        if (firstNumber.isNotEmpty) {
          if (value == "x") ;
          if (value == "÷") ;
          operator = value;
          userInput = firstNumber + operator;
          inputController.text = userInput;
        }
      } else if (value == "=") {
        calculateResult();
      } else {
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
    if (operator == 'x') res = num1 * num2;
    if (operator == '÷') res = num1 / num2;

    result = res.toString();
    if (result.endsWith(".0")) {
      result = result.replaceAll(".0", "");
    }

    resultController.text = result;
    firstNumber = result;
    secondNumber = "";
    operator = "";
    userInput = firstNumber;

    inputController.text = result;
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final buttonSize = screenHeight * 0.10;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      inputController.text,
                      style: TextStyle(
                        fontSize: 40,
                        color: Colors.white54,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      resultController.text,
                      style: TextStyle(
                        fontSize: 55,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Buttons section
            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  children: [
                    buildButtonRow(["7", "8", "9", "÷"], buttonSize),
                    buildButtonRow(["4", "5", "6", "x"], buttonSize),
                    buildButtonRow(["1", "2", "3", "+"], buttonSize),
                    buildButtonRow(["0", "C", "=", "-"], buttonSize),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildButtonRow(List<String> values, double size) {
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: values.map((value) => btn(value, size)).toList(),
      ),
    );
  }

  Widget btn(String value, double size) {
    return Container(
      width: size,
      height: size,
      margin: EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: getButtonColor(value),
        shape: BoxShape.circle,
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(100),
        onTap: () => buttonPressed(value),
        child: Center(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 30,
              color: getTextColor(value),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Color getButtonColor(String value) {
    if (value == "C") return Colors.grey[400]!;
    if (value == "+" || value == "-" || value == "x" || value == "÷" || value == "=")
      return Colors.orange;
    return Colors.grey[850]!;
  }

  Color getTextColor(String value) {
    if (value == "C") return Colors.black;
    return Colors.white;
  }
}