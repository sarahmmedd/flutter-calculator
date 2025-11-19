import 'package:flutter/material.dart';

void main() {
  runApp(const IOSCalculator());
}

class IOSCalculator extends StatelessWidget {
  const IOSCalculator({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String output = "0";
  String num1 = "";
  String num2 = "";
  String op = "";
  bool isSecond = false;

  void buttonPressed(String value) {
    setState(() {
      if (value == "AC") {
        output = "0";
        num1 = "";
        num2 = "";
        op = "";
        isSecond = false;
      } else if (value == "+/-") {
        output = (double.parse(output) * -1).toString();
      } else if (value == "%") {
        output = (double.parse(output) / 100).toString();
      } else if (["÷", "×", "-", "+"].contains(value)) {
        num1 = output;
        op = value;
        isSecond = true;
      } else if (value == "=") {
        num2 = output;

        double n1 = double.parse(num1);
        double n2 = double.parse(num2);
        double res = 0;

        if (op == "+") res = n1 + n2;
        if (op == "-") res = n1 - n2;
        if (op == "×") res = n1 * n2;
        if (op == "÷") res = n1 / n2;

        output = res.toString();
        isSecond = false;
      } else {
        if (isSecond) {
          output = value;
          isSecond = false;
        } else {
          output = output == "0" ? value : output + value;
        }
      }
    });
  }

  Widget circleButton(
    String text, {
    Color bg = const Color(0xFF333333),
    Color textColor = Colors.white,
    double size = 80,
  }) {
    return InkWell(
      onTap: () => buttonPressed(text),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: bg,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(fontSize: 32, color: textColor, fontWeight: FontWeight.w400),
          ),
        ),
      ),
    );
  }

  Widget wideButton(String text) {
    return InkWell(
      onTap: () => buttonPressed("0"),
      child: Container(
        height: 80,
        decoration: BoxDecoration(
          color: const Color(0xFF333333),
          borderRadius: BorderRadius.circular(40),
        ),
        child: const Padding(
          padding: EdgeInsets.only(left: 35),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "0",
              style: TextStyle(color: Colors.white, fontSize: 32),
            ),
          ),
        ),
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
            // Output
            Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.only(right: 20, bottom: 30),
              child: Text(
                output,
                style: const TextStyle(color: Colors.white, fontSize: 80),
              ),
            ),

            // Row 1
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                circleButton("AC", bg: Colors.grey, textColor: Colors.black),
                circleButton("+/-", bg: Colors.grey, textColor: Colors.black),
                circleButton("%", bg: Colors.grey, textColor: Colors.black),
                circleButton("÷", bg: const Color(0xFFFF9F0A)),
              ],
            ),
            const SizedBox(height: 12),

            // Row 2
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                circleButton("7"),
                circleButton("8"),
                circleButton("9"),
                circleButton("×", bg: const Color(0xFFFF9F0A)),
              ],
            ),
            const SizedBox(height: 12),

            // Row 3
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                circleButton("4"),
                circleButton("5"),
                circleButton("6"),
                circleButton("-", bg: const Color(0xFFFF9F0A)),
              ],
            ),
            const SizedBox(height: 12),

            // Row 4
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                circleButton("1"),
                circleButton("2"),
                circleButton("3"),
                circleButton("+", bg: const Color(0xFFFF9F0A)),
              ],
            ),
            const SizedBox(height: 12),

            // Row 5
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: wideButton("0"),
                  ),
                ),
                const SizedBox(width: 20),
                circleButton(","),
                const SizedBox(width: 20),
                circleButton("=", bg: const Color(0xFFFF9F0A)),
                const SizedBox(width: 20),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
