import 'package:baes_hub_mk_1/utils/custom_filter.dart';
import 'package:baes_hub_mk_1/widgets/custom_button.dart';
import 'package:flutter/material.dart';

class GpaPlanner extends StatefulWidget {
  const GpaPlanner({super.key});

  @override
  State<GpaPlanner> createState() => _GpaPlannerState();
}

class _GpaPlannerState extends State<GpaPlanner> {
  late String result;
  late String resultString;
  @override
  void initState() {
    super.initState();
    result = '0.0';
    resultString = '';
  }

  void gpaPlanner(
    double targetGPA,
    double currentGPA,
    int currentCred,
    int remainCred,
  ) {
    int totalCred = currentCred + remainCred;
    double gradeReq = targetGPA * totalCred;
    double currentGrad = currentGPA * currentCred;
    double remainGrad = gradeReq - currentGrad;
    double requiredGPA = remainGrad / remainCred;
    String needeGPA = requiredGPA.toStringAsFixed(2);
    setState(() {
      result = needeGPA;
      resultString =
          'To achieve a target GPA of $targetGPA, the GPA for the next $remainCred credits needs to be $needeGPA or higher';
    });
  }

  void convertDouble(
    TextEditingController currentCgpaController,
    TextEditingController targetCgpaController,
    TextEditingController currentCreditsController,
    TextEditingController remainCreditsController,
  ) {
    try {
      double currentCgpa = double.parse(currentCgpaController.text.trim());
      double targetCgpa = double.parse(targetCgpaController.text.trim());
      int currentCred = int.parse(currentCreditsController.text.trim());
      int remainCred = int.parse(remainCreditsController.text.trim());
      gpaPlanner(targetCgpa, currentCgpa, currentCred, remainCred);
    } catch (e) {
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    final TextEditingController currentCgpaController = TextEditingController();
    final TextEditingController targetCgpaController = TextEditingController();
    final TextEditingController currentCreditsController =
        TextEditingController();
    final TextEditingController remainCreditsController =
        TextEditingController();
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color.fromRGBO(12, 72, 167, 1),
                  Color.fromRGBO(34, 0, 84, 1),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 14.0),
            child: Column(
              children: [
                SizedBox(height: 70),
                Tabels(
                  tithe: 'Current \nCGPA',
                  theController: currentCgpaController,
                ),
                SizedBox(height: 8),
                Tabels(
                  tithe: 'Target \nCGPA',
                  theController: targetCgpaController,
                ),
                SizedBox(height: 8),
                Tabels(
                  tithe: 'Current \nCredits',
                  theController: currentCreditsController,
                ),
                SizedBox(height: 8),
                Tabels(
                  tithe: 'Remain \nCredits',
                  theController: remainCreditsController,
                ),
                SizedBox(height: 28),
                Text(
                  resultString,
                  style: TextStyle(
                    color: Colors.amber,
                    fontFamily: 'Maven',
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        convertDouble(
                          currentCgpaController,
                          targetCgpaController,
                          currentCreditsController,
                          remainCreditsController,
                        );
                      },
                      child: customButton(
                        mainColor: Color.fromRGBO(85, 219, 148, 1),
                        subColor: Color.fromRGBO(160, 242, 198, 1),
                        theIcon: Icons.play_arrow_outlined,
                        theTitle: 'Calculate',
                        iconColor: Colors.white,
                      ),
                    ),
                    SizedBox(width: 8),
                    customButton(
                      mainColor: Color.fromRGBO(166, 162, 162, 1),
                      theTitle: 'Clear',
                      iconColor: Colors.white,
                      theIcon: Icons.cancel,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class Tabels extends StatelessWidget {
  final String tithe;
  final TextEditingController theController;
  const Tabels({super.key, required this.tithe, required this.theController});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          tithe,
          textAlign: TextAlign.left,
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontFamily: 'Maven',
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(width: 20),
        SizedBox(
          height: 41,
          width: 285,
          child: TextField(
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [doubleFormatter],
            controller: theController,
            style: TextStyle(color: Colors.white),
            decoration: InputDecoration(
              filled: true,
              fillColor: Color.fromRGBO(55, 139, 203, 1),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4),
                borderSide: BorderSide(
                  width: 2,
                  color: Color.fromRGBO(89, 194, 246, 1),
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4),
                borderSide: BorderSide(
                  width: 2,
                  color: Color.fromRGBO(89, 194, 246, 1),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
