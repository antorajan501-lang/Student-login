import 'package:flutter/material.dart';

class MyCoursesScreen extends StatefulWidget {
  const MyCoursesScreen({super.key});

  @override
  State<MyCoursesScreen> createState() => _MyCoursesScreenState();
}

class _MyCoursesScreenState extends State<MyCoursesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Course> ongoingCourses = [
    Course(
      title: "Critical Thinking and Problem Solving",
      enrolledDate: "10 Jun 2026",
      progress: 0.5,
      lessons: 6,
      students: 2,
      image: "https://images.unsplash.com/photo-1516321318423-f06f85e504b3",
    ),
    Course(
      title: "Testing Demo",
      enrolledDate: "11 Jun 2026",
      progress: 0.0,
      lessons: 1,
      students: 2,
      image: "https://images.unsplash.com/photo-1498050108023-c5249f4df085",
    ),
    Course(
      title: "Test 1",
      enrolledDate: "13 Jun 2026",
      progress: 0.0,
      lessons: 2,
      students: 1,
      image: "https://images.unsplash.com/photo-1516321497487-e288fb19713f",
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),

      body: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            color: Colors.white,
            padding: const EdgeInsets.all(20),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Learning",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  "Your enrolled courses — pick up where you left off.",
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),

          Container(
            color: Colors.white,
            child: TabBar(
              controller: _tabController,
              labelColor: Colors.teal,
              unselectedLabelColor: Colors.grey,
              indicatorColor: Colors.teal,
              tabs: const [
                Tab(text: "Ongoing Courses"),
                Tab(text: "Completed Courses"),
              ],
            ),
          ),

          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // Ongoing Courses
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(15),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: "Search courses...",
                                prefixIcon: const Icon(Icons.search),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: DropdownButtonFormField<String>(
                              initialValue: "All Categories",
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              items: const [
                                DropdownMenuItem(
                                  value: "All Categories",
                                  child: Text("All Categories"),
                                ),
                              ],
                              onChanged: (v) {},
                            ),
                          ),
                        ],
                      ),
                    ),

                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        itemCount: ongoingCourses.length,
                        itemBuilder: (context, index) {
                          return CourseCard(course: ongoingCourses[index]);
                        },
                      ),
                    ),
                  ],
                ),

                // Completed Courses
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.check_box_outlined,
                        size: 80,
                        color: Colors.grey.shade300,
                      ),

                      const SizedBox(height: 20),

                      const Text(
                        "No completed courses yet.",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        "Keep going!",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CourseCard extends StatelessWidget {
  final Course course;

  const CourseCard({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
            child: Image.network(
              course.image,
              height: 170,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      "Enrolled: ${course.enrolledDate}",
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blue.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        "SELF-PACED",
                        style: TextStyle(color: Colors.blue, fontSize: 11),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                Text(
                  course.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 15),

                LinearProgressIndicator(
                  value: course.progress,
                  color: Colors.teal,
                  backgroundColor: Colors.grey.shade300,
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    Text("${(course.progress * 100).toInt()}% Complete"),
                    const Spacer(),
                    TextButton(
                      onPressed: () {},
                      child: const Text("Continue →"),
                    ),
                  ],
                ),

                const Divider(),

                Row(
                  children: [
                    Icon(
                      Icons.menu_book,
                      size: 18,
                      color: Colors.grey.shade600,
                    ),
                    const SizedBox(width: 5),
                    Text("${course.lessons} Lessons"),

                    const SizedBox(width: 20),

                    Icon(
                      Icons.people_outline,
                      size: 18,
                      color: Colors.grey.shade600,
                    ),
                    const SizedBox(width: 5),
                    Text("${course.students} Students"),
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

class Course {
  final String title;
  final String enrolledDate;
  final double progress;
  final int lessons;
  final int students;
  final String image;

  Course({
    required this.title,
    required this.enrolledDate,
    required this.progress,
    required this.lessons,
    required this.students,
    required this.image,
  });
}
