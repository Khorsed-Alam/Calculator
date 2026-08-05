import 'package:flutter/material.dart';

import '../Widget/ButtonKey.dart';

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String _output = '0';
  String _input = '0';
  String _operation = '';
  double num1 = 0.0;
  double num2 = 0.0;

  void _buttonPressed(String buttonText) {
    print(buttonText);
    setState(() {
      if (buttonText == 'C') {
        _output = '0';
        _input = '0';
        _operation = '';
        num1 = _output as double;
        num2 = 0.0;

      }else if (buttonText == '+' || buttonText == '-' || buttonText == '*' || buttonText == '/')
      {
        num1 = double.parse(_input);
        _operation = buttonText;
        _input = '0';
      }
      else if (buttonText == '=') {
        num2 = double.parse(_input);
        if (_operation == '+') {
          _output = (num1 + num2).toString();
        }else if (_operation == '-') {
          _output = (num1 - num2).toString();
        }else if (_operation == '*') {
          _output = (num1 * num2).toString();
        }else if (_operation == '/') {
          _output = (num1 / num2).toString();
        }

        _input = _output;
        num1=double.parse(_output);
        _operation = '';
      }

      else {
        _input = _input + buttonText;
        _output = _input;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Calculator'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Container(
                  alignment: Alignment.bottomRight,
                  padding: EdgeInsets.all(20),
                  child: Text(
                    _output,
                    style: TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),

              Row(
                children: [
                  ButtonKey(
                    text: '7',
                    color: null,
                    onClick: () => _buttonPressed('7'),
                  ),
                  ButtonKey(
                    text: '8',
                    color: null,
                    onClick: () => _buttonPressed('8'),
                  ),
                  ButtonKey(
                    text: '9',
                    color: null,
                    onClick: () => _buttonPressed('9'),
                  ),
                  ButtonKey(
                    text: '/',
                    color: Colors.orange,
                    onClick: () => _buttonPressed('/'),
                  ),
                ],
              ),
              Row(
                children: [
                  ButtonKey(
                    text: '4',
                    color: null,
                    onClick: () => _buttonPressed('4'),
                  ),
                  ButtonKey(
                    text: '5',
                    color: null,
                    onClick: () => _buttonPressed('5'),
                  ),
                  ButtonKey(
                    text: '6',
                    color: null,
                    onClick: () => _buttonPressed('6'),
                  ),
                  ButtonKey(
                    text: '*',
                    color: Colors.orange,
                    onClick: () => _buttonPressed('*'),
                  ),
                ],
              ),

              Row(
                children: [
                  ButtonKey(
                    text: '1',
                    color: null,
                    onClick: () => _buttonPressed('1'),
                  ),
                  ButtonKey(
                    text: '2',
                    color: null,
                    onClick: () => _buttonPressed('2'),
                  ),
                  ButtonKey(
                    text: '3',
                    color: null,
                    onClick: () => _buttonPressed('3'),
                  ),
                  ButtonKey(
                    text: '-',
                    color: Colors.orange,
                    onClick: () => _buttonPressed('-'),
                  ),
                ],
              ),

              Row(
                children: [
                  ButtonKey(
                    text: 'C',
                    color: null,
                    onClick: () => _buttonPressed('C'),
                  ),
                  ButtonKey(
                    text: '0',
                    color: null,
                    onClick: () => _buttonPressed('0'),
                  ),
                  ButtonKey(
                    text: '=',
                    color: null,
                    onClick: () => _buttonPressed('='),
                  ),
                  ButtonKey(
                    text: '+',
                    color: Colors.orange,
                    onClick: () => _buttonPressed('+'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
