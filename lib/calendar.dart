import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // Header Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF0D2A57).withValues(alpha: 0.06),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_month,
                        color: Color(0xFF0D2A57),
                        size: 32,
                      ),
                      SizedBox(width: 10),
                      Text(
                        "Calendar",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0D2A57),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Text(
                    "View your course schedule, classes, and events",
                    style: TextStyle(
                      color: Color(0xFF75859E),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Statistics Cards
            Row(
              children: [
                Expanded(
                  child: buildStatCard(
                    Icons.book,
                    Colors.blue,
                    "0",
                    "Course Schedules",
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: buildStatCard(
                    Icons.videocam,
                    Colors.orange,
                    "0",
                    "Live Classes",
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            buildStatCard(
              Icons.calendar_today,
              Colors.deepPurple,
              "0",
              "Total Activities",
            ),

            const SizedBox(height: 20),

            // Calendar
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF0D2A57).withValues(alpha: 0.06),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: TableCalendar(
                firstDay: DateTime.utc(2020, 1, 1),
                lastDay: DateTime.utc(2035, 12, 31),
                focusedDay: _focusedDay,
                selectedDayPredicate: (day) {
                  return isSameDay(
                    _selectedDay,
                    day,
                  );
                },
                onDaySelected:
                    (selectedDay, focusedDay) {
                  setState(() {
                    _selectedDay = selectedDay;
                    _focusedDay = focusedDay;
                  });
                },

                headerStyle: const HeaderStyle(
                  formatButtonVisible: false,
                  titleCentered: true,
                  titleTextStyle: TextStyle(
                    color: Color(0xFF0D2A57),
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                calendarStyle: CalendarStyle(
                  defaultTextStyle: const TextStyle(color: Color(0xFF0D2A57)),
                  weekendTextStyle: const TextStyle(color: Color(0xFF0D2A57)),
                  outsideDaysVisible: false,
                  todayDecoration: BoxDecoration(
                    color: Colors.pink,
                    borderRadius:
                        BorderRadius.circular(10),
                  ),
                  selectedDecoration: BoxDecoration(
                    color: const Color(0xFF0D2A57),
                    borderRadius:
                        BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Upcoming Events
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF0D2A57).withValues(alpha: 0.06),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.format_list_bulleted,
                        color: Color(0xFF0D2A57),
                      ),
                      SizedBox(width: 10),
                      Text(
                        "Upcoming Events",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight:
                              FontWeight.bold,
                          color: Color(0xFF0D2A57),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),

                  Icon(
                    Icons.event_busy,
                    size: 80,
                    color: Colors.grey.shade300,
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    "No upcoming events",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight:
                          FontWeight.bold,
                      color: Color(0xFF0D2A57),
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Events from your courses and schedules will appear here",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF75859E),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40), // 2 lines of empty space under the box

          ],
      ),
    );
  }

  Widget buildStatCard(
    IconData icon,
    Color color,
    String value,
    String title,
  ) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0D2A57).withValues(alpha: 0.05),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor:
                color.withValues(alpha: 0.15),
            child: Icon(
              icon,
              color: color,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight:
                        FontWeight.bold,
                    color: Color(0xFF0D2A57),
                  ),
                ),
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF75859E),
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

}
