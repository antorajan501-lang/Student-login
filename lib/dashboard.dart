import 'package:flutter/material.dart';
import 'calendar.dart';
import 'assignment.dart';
import 'course.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [];

  @override
  void initState() {
    super.initState();
    _pages.addAll([
      _buildHomePage(),
      const MyCoursesScreen(),
      const AssignmentScreen(),
      const CalendarScreen(),
    ]);
  }

  Widget _buildHomePage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Welcome Card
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
                Text(
                  "Good Afternoon,",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0D2A57),
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  "James Bond",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  "18 June 2026 • Thursday",
                  style: TextStyle(color: Color(0xFF75859E), fontSize: 16),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Statistics Grid
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.3,
            children: const [
              StatCard(
                title: "Balance",
                value: "\$0",
                color: Colors.blue,
                icon: Icons.account_balance_wallet,
              ),
              StatCard(
                title: "Total Spent",
                value: "\$0",
                color: Colors.red,
                icon: Icons.payments,
              ),
              StatCard(
                title: "Certificates",
                value: "0",
                color: Colors.green,
                icon: Icons.workspace_premium,
              ),
              StatCard(
                title: "In Progress",
                value: "4",
                color: Colors.deepPurple,
                icon: Icons.timelapse,
              ),
              StatCard(
                title: "Purchased",
                value: "4",
                color: Colors.orange,
                icon: Icons.shopping_bag,
              ),
              StatCard(
                title: "Completed",
                value: "0",
                color: Colors.blueAccent,
                icon: Icons.school,
              ),
              StatCard(
                title: "Quiz",
                value: "0 / 1",
                color: Colors.purple,
                icon: Icons.quiz,
              ),
              StatCard(
                title: "Assessment",
                value: "0 / 0",
                color: Colors.pink,
                icon: Icons.assignment,
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Course Progress Card
          Container(
            width: double.infinity,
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                  child: Container(
                    height: 180,
                    color: Colors.grey.shade200,
                    child: const Center(
                      child: Icon(
                        Icons.menu_book,
                        size: 80,
                        color: Color(0xFF75859E),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Critical Thinking and Problem Solving",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Color(0xFF0D2A57),
                        ),
                      ),
                      const SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text(
                            "Progress",
                            style: TextStyle(
                              color: Color(0xFF75859E),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            "50%",
                            style: TextStyle(
                              color: Color(0xFFFF1E63),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: const LinearProgressIndicator(
                          value: 0.5,
                          minHeight: 10,
                          color: Color(0xFFFF1E63),
                          backgroundColor: Color(0xFFE0E0E0),
                        ),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0D2A57),
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          onPressed: () {},
                          child: const Text(
                            "Continue Course",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // About
          _buildSection(
            title: "About",
            child: Column(
              children: [
                const Icon(Icons.school, size: 80, color: Color(0xFF0D2A57)),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.facebook, color: Color(0xFF0D2A57)),
                    SizedBox(width: 20),
                    Icon(Icons.camera_alt_outlined, color: Color(0xFF0D2A57)),
                    SizedBox(width: 20),
                    Icon(Icons.play_circle_outline, color: Color(0xFF0D2A57)),
                  ],
                ),
              ],
            ),
          ),

          _buildSection(
            title: "Related Sites",
            child: const Column(
              children: [
                ListTile(
                  leading: Icon(Icons.language, color: Color(0xFF0D2A57)),
                  title: Text(
                    "University Website",
                    style: TextStyle(
                      color: Color(0xFF0D2A57),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.menu_book, color: Color(0xFF0D2A57)),
                  title: Text(
                    "Online Library",
                    style: TextStyle(
                      color: Color(0xFF0D2A57),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),

          _buildSection(
            title: "Social Links",
            child: const Column(
              children: [
                ListTile(
                  title: Text(
                    "Website",
                    style: TextStyle(
                      color: Color(0xFF0D2A57),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                ListTile(
                  title: Text(
                    "Instagram",
                    style: TextStyle(
                      color: Color(0xFF0D2A57),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                ListTile(
                  title: Text(
                    "YouTube",
                    style: TextStyle(
                      color: Color(0xFF0D2A57),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                ListTile(
                  title: Text(
                    "Facebook",
                    style: TextStyle(
                      color: Color(0xFF0D2A57),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                ListTile(
                  title: Text(
                    "TikTok",
                    style: TextStyle(
                      color: Color(0xFF0D2A57),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),

          _buildSection(
            title: "Contact Us",
            child: const Column(
              children: [
                ListTile(
                  leading: Icon(Icons.home, color: Color(0xFF0D2A57)),
                  title: Text(
                    "Rajamangala University of Technology East",
                    style: TextStyle(
                      color: Color(0xFF0D2A57),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.email, color: Color(0xFF0D2A57)),
                  title: Text(
                    "il2@rmutto.ac.th",
                    style: TextStyle(
                      color: Color(0xFF0D2A57),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.phone, color: Color(0xFF0D2A57)),
                  title: Text(
                    "033 136099",
                    style: TextStyle(
                      color: Color(0xFF0D2A57),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Logged in as
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.amber.shade100,
              border: Border.all(color: Colors.amber.shade400, width: 1.5),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    "Logged in as jamesbond@gmail.com",
                    style: TextStyle(
                      color: Color(0xFF0D2A57),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Chip(
                  backgroundColor: Color(0xFF0D2A57),
                  label: Text(
                    "Exit Now",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Student Login",
          style: TextStyle(
            color: Color(0xFF0D2A57),
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_none,
              color: Color(0xFF0D2A57),
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(right: 15),
            child: CircleAvatar(
              backgroundColor: Colors.orange,
              child: Text("JB", style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: _pages[_selectedIndex],
        transitionBuilder: (Widget child, Animation<double> animation) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: const Color.fromARGB(255, 255, 141, 10),
        unselectedItemColor: const Color(0xFF75859E),
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: "Courses"),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment),
            label: "Assignment",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: "Calendar",
          ),
        ],
      ),
    );
  }

  Widget _buildSection({required String title, required Widget child}) {
    return Container(
      margin: const EdgeInsets.only(top: 20),
      padding: const EdgeInsets.all(15),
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
          Text(
            title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0D2A57),
            ),
          ),
          const SizedBox(height: 15),
          child,
        ],
      ),
    );
  }
}

class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0D2A57).withValues(alpha: 0.05),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: color,
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF75859E),
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0D2A57),
            ),
          ),
        ],
      ),
    );
  }
}
