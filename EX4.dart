import 'package:flutter/material.dart';

const List<int> indexOfColors = [200, 300, 300, 500, 500, 600, 600, 800, 800, 900];
void main(){
  runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.lightGreenAccent,
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              ScoreCard(subject: "Flutter",),
              const SizedBox(height: 20),
              ScoreCard(subject: "Dart",),
              const SizedBox(height: 20),
              ScoreCard(subject: "React",),
            ],
          ),
        )
      )
    )
  );
}

class ScoreCard extends StatelessWidget {
  final String subject;
  const ScoreCard({
    required this.subject,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.white
      ),
      child: Column(
        children: [
          Text("My score in $subject", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 25)),
          const SizedBox(height: 10),
          ScoreBar()
        ],
      ),
    );
  }
}

class ActionButton extends StatelessWidget {
  final VoidCallback? onPress;
  final IconData icon;
  final Color activeColor;
  
  const ActionButton({required this.onPress, required this.icon, required this.activeColor,super.key});

  @override
  Widget build(BuildContext context) {
    return  Padding(
              padding:const EdgeInsets.symmetric(horizontal: 20), 
              child: IconButton(
                onPressed: onPress, 
                icon: Icon(icon, color: onPress == null ? Colors.grey : activeColor), 
              )
            );
  }
}

class ScoreBar extends StatefulWidget {
  const ScoreBar({super.key});

  @override
  State<ScoreBar> createState() => _ScoreBarState();
}

class _ScoreBarState extends State<ScoreBar> {
  int score = 1;
  int get indexOfColor => indexOfColors[score-1];

  void onPlus(){
    setState(() {
      score = score == 10 ? 10 : score + 1;
    });
  }

  void onMinus(){
    setState(() {
      score = score == 1 ? 1 : score - 1;
    });
  }
  @override
  Widget build(BuildContext context) {
    return  
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ActionButton(onPress: score == 1 ? null : onMinus, icon: Icons.remove, activeColor: Colors.red),
                  Container(
                    width: 70,
                    height: 30,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(width: 1, color: Colors.blueGrey)
                    ),
                    child: Center(child: Text(score.toString()))
                  ),
                  ActionButton(onPress: score == 10 ? null : onPlus, icon: Icons.add, activeColor: Colors.green),
                ],
              ),
              const SizedBox(height: 10),
              Stack(
                children: [
                  Container(
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(width: 1, color: Colors.grey)
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        flex: score,
                        child: Container(
                          height: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.green[indexOfColor]
                          ),
                        )
                      ),
                      Expanded(
                        flex: 10 - score,
                        child: Container(),
                      )
                    ],
                  )
                ]
              )
            ],
          );
  }
}