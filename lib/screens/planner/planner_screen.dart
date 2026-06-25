import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class CalendarPlannerScreen extends StatefulWidget {
  const CalendarPlannerScreen({super.key});

  @override
  State<CalendarPlannerScreen> createState() => _CalendarPlannerScreenState();
}

class _CalendarPlannerScreenState extends State<CalendarPlannerScreen> {
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  Map<DateTime, List<PlannerEvent>> events = {};

  List<PlannerEvent> _getEventsForDay(DateTime day) {
    return events[DateTime(day.year, day.month, day.day)] ?? [];
  }

  void _addEvent(DateTime day, PlannerEvent event) {
    final dateKey = DateTime(day.year, day.month, day.day);
    if (events[dateKey] != null) {
      events[dateKey]!.add(event);
    } else {
      events[dateKey] = [event];
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Planner',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: 20),
                InkWell(
                  onTap: ()async{
                    DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: _focusedDay,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2030),
                    );
                    if (picked != null) {
                      setState(() {
                        _focusedDay = picked;
                        _selectedDay = picked;
                      });
                    }
                  },
                  child: Row(
                    children: [
                      Text("Jump to date"),
                      const SizedBox(width: 10),
                      Icon(Icons.calendar_today, color: Color(0xFF0A40D5),size: 20)
                    ]
                  )
                ),
                Spacer(),
                InkWell(
                  onTap: () {
                    createDateText();
                  },
                  child: Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Color(0xFF0A40D5),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      "Create",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            TableCalendar(
              rowHeight: 80,
              currentDay: DateTime.now(),
              firstDay: DateTime.utc(2020, 1, 1),
              lastDay: DateTime.utc(2030, 12, 31),
              focusedDay: _focusedDay,
              calendarFormat: _calendarFormat,
              selectedDayPredicate: (day) {
                return isSameDay(_selectedDay, day);
              },
              calendarBuilders: CalendarBuilders(
                markerBuilder: (context, date, events) {
                  if (events.isNotEmpty) {
                    return Positioned(
                      right: 1,
                      bottom: 1,
                      child: Container(
                        padding: const EdgeInsets.all(4.0),
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '${events.length}',
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ),
                    );
                  }
                  return SizedBox();
                },
              ),
              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  _selectedDay = selectedDay;
                  _focusedDay = focusedDay;
                });
              },
              onFormatChanged: (format) {
                setState(() {
                  _calendarFormat = format;
                });
              },
              onPageChanged: (focusedDay) {
                _focusedDay = focusedDay;
              },
              eventLoader: _getEventsForDay,
            ),
            const SizedBox(height: 8.0),
            Expanded(
              child: _selectedDay == null
                  ? Center(
                      child: Text(
                        'Select a date to see events',
                        style: TextStyle(color: Colors.red),
                      ),
                    )
                  : ListView(
                      children: _getEventsForDay(_selectedDay!).map((event) {
                        return Card(
                          margin: EdgeInsets.symmetric(vertical: 4),
                          child: ListTile(
                            title: Text(event.title),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Inspector Name: ${event.description}'),
                                Text('Check List : ${event.time}'),
                                Text('Status: ${event.priority}'),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  void createDateText() {
    final titleController = TextEditingController();
    final descriptionController = TextEditingController();
    final timeController = TextEditingController();
    final priorityController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Add Event'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: titleController,
                  decoration: InputDecoration(hintText: 'Event Title'),
                ),
                SizedBox(height: 8),
                TextField(
                  controller: descriptionController,
                  decoration: InputDecoration(hintText: 'Inspector Name'),
                ),
                SizedBox(height: 8),
                TextField(
                  controller: timeController,
                  decoration: InputDecoration(hintText: 'Check List'),
                ),
                SizedBox(height: 8),
                TextField(
                  controller: priorityController,
                  decoration: InputDecoration(hintText: 'Status'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Cancel', style: TextStyle(color: Colors.black)),
            ),
            ElevatedButton(
              onPressed: () {
                if (titleController.text.isNotEmpty && _selectedDay != null) {
                  _addEvent(
                    _selectedDay!,
                    PlannerEvent(
                      title: titleController.text.trim(),
                      description: descriptionController.text.trim(),
                      time: timeController.text.trim(),
                      priority: priorityController.text.trim(),
                    ),
                  );
                }
                Navigator.pop(context);
              },
              child: Text('Save', style: TextStyle(color: Colors.black)),
            ),
          ],
        );
      },
    );
  }
}

class PlannerEvent {
  final String title;
  final String description;
  final String time;
  final String priority;

  PlannerEvent({
    required this.title,
    required this.description,
    required this.time,
    required this.priority,
  });
}
