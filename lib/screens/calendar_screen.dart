import 'package:baes_hub_mk_1/models/event_model.dart';
import 'package:baes_hub_mk_1/utils/navigation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  final newBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(4),
    borderSide: BorderSide(width: 2, color: Color.fromRGBO(255, 255, 255, 1)),
  );
  DateTime focusDay = DateTime.now();
  DateTime? selectedDay;
  DateFormat formatter = DateFormat('dd-MM-yyyy');
  //Store the events
  Map<DateTime, List<Event>> events = {};
  late final ValueNotifier<List<Event>> selectedEvents;
  final TextEditingController _eventController = TextEditingController();

  @override
  void initState() {
    super.initState();
    selectedDay = focusDay;
    selectedEvents = ValueNotifier(_getEvents(selectedDay!));
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _onDaySelected(DateTime day, DateTime focusedDay) {
    setState(() {
      selectedDay = day;
      selectedEvents.value = _getEvents(selectedDay!);
    });
  }

  List<Event> _getEvents(DateTime theDay) {
    //Retrieves all info for selected day
    return events[theDay] ?? [];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          //Ask to make event
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                backgroundColor: Colors.blue[400],
                scrollable: true,
                title: Text(
                  'Event Name',
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Jaro',
                    fontWeight: FontWeight.bold,
                  ),
                ),
                content: TextField(
                  controller: _eventController,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    enabledBorder: newBorder,
                    focusedBorder: newBorder,
                  ),
                ),
                actions: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 7,
                      backgroundColor: Colors.blue,
                    ),
                    onPressed: () {
                      events.addAll({
                        selectedDay!: [
                          Event(eventTitle: _eventController.text.trim()),
                        ],
                      });
                      selectedEvents.value = _getEvents(selectedDay!);
                      _eventController.clear();
                      PageNavigator(context: context).justPop();
                    },
                    child: Text(
                      'Submit',
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: 'Jaini',
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
        backgroundColor: Colors.blueAccent,
        child: Icon(Icons.add, color: Colors.white),
      ),
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        centerTitle: true,
        backgroundColor: Color.fromRGBO(12, 72, 167, 1),
        title: Text(
          'Calendar',
          style: TextStyle(
            fontSize: 26,
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontFamily: 'Koulen',
          ),
        ),
        toolbarHeight: 30,
      ),
      body: content(),
    );
  }

  Widget content() {
    return Stack(
      children: [
        Container(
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
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 50),
            SizedBox(
              child: TableCalendar(
                eventLoader: _getEvents,
                daysOfWeekStyle: DaysOfWeekStyle(
                  weekendStyle: TextStyle(color: Colors.lightBlueAccent),
                  weekdayStyle: TextStyle(color: Colors.white),
                ),
                selectedDayPredicate: (day) => isSameDay(day, selectedDay),
                onDaySelected: _onDaySelected,
                availableGestures: AvailableGestures.all,
                headerStyle: HeaderStyle(
                  leftChevronIcon: Icon(
                    Icons.chevron_left,
                    color: Colors.white,
                  ),
                  rightChevronIcon: Icon(
                    Icons.chevron_right,
                    color: Colors.white,
                  ),
                  titleTextStyle: TextStyle(color: Colors.white),
                  titleCentered: true,
                  formatButtonVisible: false,
                ),
                calendarStyle: CalendarStyle(
                  holidayTextStyle: TextStyle(color: Colors.greenAccent),
                  outsideTextStyle: TextStyle(color: Colors.greenAccent),
                  weekendTextStyle: TextStyle(color: Colors.lightBlueAccent),
                  defaultTextStyle: TextStyle(color: Colors.white),
                  markerDecoration: BoxDecoration(
                    color: Colors.orange,
                    shape: BoxShape.circle,
                  ),
                ),
                focusedDay: selectedDay!,
                firstDay: DateTime(2001, 7, 21),
                lastDay: DateTime(2050, 8, 9),
              ),
            ),
            SizedBox(height: 30),
            Text(
              'Selected Day: ${formatter.format(selectedDay!).toString()}',
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            SizedBox(height: 30),
            Expanded(
              child: ValueListenableBuilder(
                valueListenable: selectedEvents,
                builder: (context, value, _) {
                  return ListView.builder(
                    itemCount: value.length,
                    itemBuilder: (context, index) {
                      return Container(
                        margin: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          onTap: () {},
                          title: Text(
                            value[index].toString(),
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}
