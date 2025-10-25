import 'package:baes_hub_mk_1/screens/GPA_screens/gpa_calculator.dart';
import 'package:baes_hub_mk_1/screens/GPA_screens/gpa_planner.dart';
import 'package:flutter/material.dart';

class GpaSwitcherScreen extends StatefulWidget {
  const GpaSwitcherScreen({super.key});

  @override
  State<GpaSwitcherScreen> createState() => _GpaSwitcherScreenState();
}

class _GpaSwitcherScreenState extends State<GpaSwitcherScreen> {
  int selectedIndex = 0;
  final tabs = ['Calculator', 'Planner'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(12, 72, 167, 1),
      appBar: AppBar(toolbarHeight: 0),
      body: Column(
        children: [
          SizedBox(height: 16),
          Center(
            child: Container(
              width: 300,
              height: 50,
              decoration: BoxDecoration(
                color: Color.fromRGBO(12, 72, 167, 1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: List.generate(tabs.length, (index) {
                  final isSelected = selectedIndex == index;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() {
                        selectedIndex = index;
                      }),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: isSelected
                                ? [
                                    Color.fromRGBO(64, 235, 255, 1),
                                    Color.fromRGBO(69, 135, 255, 1),
                                  ]
                                : [Colors.transparent, Colors.transparent],
                          ),
                        ),
                        child: Text(
                          tabs[index],
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: IndexedStack(
              index: selectedIndex,
              children: [GpaCalculator(), GpaPlanner()],
            ),
          ),
        ],
      ),
    );
  }
}
