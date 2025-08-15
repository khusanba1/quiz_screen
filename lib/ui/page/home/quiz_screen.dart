import 'package:flutter/material.dart';
import 'package:quiz_app2/ui/widget/color.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int amount = 10;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppBar(
          centerTitle: false,
          title: Text(
            'Quiz',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
          ),
        ),
        Center(child: Image.asset('assets/ic_menu.png')),
        Padding(
          padding: const EdgeInsets.only(left: 85),
          child: Row(
            children: [
              Text(
                'Questions amount:',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
              ),
              SizedBox(width: 10),
              Text(
                '$amount',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
              ),
            ],
          ),
        ),
        Slider(
          max: 20,
          min: 1,
          value: amount.toDouble(),
          onChanged: (value) {
            setState(() {
              amount = value.round();
            });
          },
        ),
        SizedBox(height: 11),
        Padding(
          padding: const EdgeInsets.only(left: 100),
          child: Text(
            'Category',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 150),
          child: DropdownButton(
            items: [
              DropdownMenuItem(child: Text('All')),
              DropdownMenuItem(value: '1', child: Text('Easy')),
              DropdownMenuItem(value: '2', child: Text('Medium')),
              DropdownMenuItem(value: '3', child: Text('Hard')),
            ],
            onChanged: (v) {},
          ),
        ),
        SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.only(left: 100),
          child: Text(
            'Difficulty',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
          ),
        ),
        SizedBox(height: 5),
        Padding(
          padding: const EdgeInsets.only(left: 130),
          child: DropdownButton(
            items: [
              DropdownMenuItem(child: Text('Any Type')),
              DropdownMenuItem(value: 1, child: Text('Multiple Choice')),
              DropdownMenuItem(value: 2, child: Text('True/False')),
            ],
            onChanged: (v) {},
          ),
        ),
        SizedBox(height: 65),
        Padding(
          padding: const EdgeInsets.only(left: 110),
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: MColor.blue,
              minimumSize: Size(200, 60),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(6),
              ),
            ),
            child: Text(
              'START',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: Color(0xffffffff),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
