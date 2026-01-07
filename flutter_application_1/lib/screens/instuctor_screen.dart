import 'package:flutter/material.dart';
import 'dart:io';
//import 'package:file_picker/file_picker.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dashboard',
      theme: ThemeData.dark().copyWith(
        primaryColor: Color(0xFF8B5CF6),
        scaffoldBackgroundColor: Color(0xFF0B0E14),
        cardColor: Color(0xFF111621),
      ),
      home: InstructorDashboard(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class InstructorDashboard extends StatefulWidget {
  const InstructorDashboard({super.key});

  @override
  _InstructorDashboardState createState() => _InstructorDashboardState();
}

class _InstructorDashboardState extends State<InstructorDashboard> {
  String activePage = "overview";
  List categories = [];
  Map<String, dynamic> stats = {
    'totalCourses': 0,
    'totalStudents': 0,
    'assignmentsPending': 0,
    'earnings': 0.0,
  };
  List courses = [];
  String selectedCourseId = "";
  File? thumbnailFile;
  File? videoFile;

  Map<String, dynamic> courseForm = {
    'title': '',
    'description': '',
    'category': '',
    'basePrice': 0.0,
    'discount': 0.0,
    'finalPrice': 0.0,
    'courseType': 'free',
  };

  Map<String, dynamic> newSection = {
    'courseId': '',
    'title': '',
    'description': '',
    'sectionOrder': 1,
  };

  Map<String, dynamic> moduleForm = {
    'courseId': '',
    'moduleName': '',
    'sectionId': '',
    'lessonTitle': '',
    'lessonType': 'lesson',
    'lessonDescription': '',
  };

  List sections = [];
  List students = [];
  List studentProgress = [];
  List discussions = [];

  @override
  void initState() {
    super.initState();
    fetchMentorStats();
    fetchCategories();
  }

//String activePage = 'overview'; // Add this class field for state

@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: Text('Instructor Dashboard'),
      backgroundColor: Color(0xFF0F131A),
      foregroundColor: Colors.white,
    ),
    drawer: Drawer(
      child: Container(
        width: double.infinity,
        color: Color(0xFF0F131A),
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Instructor',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            SizedBox(height: 40),
            _buildDrawerSection('Dashboard', [
              ListTile(
                title: Text('Overview', style: TextStyle(color: Colors.white)),
                leading: Icon(Icons.dashboard, size: 20, color: Colors.white),
                onTap: () {
                  Navigator.pop(context); // Close drawer first
                  setState(() => activePage = 'overview');
                },
                selected: activePage == 'overview',
                selectedTileColor: Color(0xFF1E293B), // Visible gray highlight
              ),
            ]),
            _buildDrawerSection('Courses', [
              ListTile(
                title: Text('Create Course', style: TextStyle(color: Colors.white)),
                leading: Icon(Icons.add, size: 20, color: Colors.white),
                onTap: () {
                  Navigator.pop(context);
                  setState(() => activePage = 'create');
                },
                selected: activePage == 'create',
                selectedTileColor: Color(0xFF1E293B),
              ),
              ListTile(
                title: Text('Add Modules / Lessons', style: TextStyle(color: Colors.white)),
                leading: Icon(Icons.video_library, size: 20, color: Colors.white),
                onTap: () {
                  Navigator.pop(context);
                  setState(() => activePage = 'modules');
                },
                selected: activePage == 'modules',
                selectedTileColor: Color(0xFF1E293B),
              ),
              ListTile(
                title: Text('Publish Course', style: TextStyle(color: Colors.white)),
                leading: Icon(Icons.publish, size: 20, color: Colors.white),
                onTap: () {
                  Navigator.pop(context);
                  setState(() => activePage = 'publish');
                },
                selected: activePage == 'publish',
                selectedTileColor: Color(0xFF1E293B),
              ),
            ]),
            _buildDrawerSection('Students', [
              ListTile(
                title: Text('Enrolled Students', style: TextStyle(color: Colors.white)),
                leading: Icon(Icons.people, size: 20, color: Colors.white),
                onTap: () {
                  Navigator.pop(context);
                  setState(() => activePage = 'students');
                },
                selected: activePage == 'students',
                selectedTileColor: Color(0xFF1E293B),
              ),
              ListTile(
                title: Text('Track Progress', style: TextStyle(color: Colors.white)),
                leading: Icon(Icons.trending_up, size: 20, color: Colors.white),
                onTap: () {
                  Navigator.pop(context);
                  setState(() => activePage = 'progress');
                },
                selected: activePage == 'progress',
                selectedTileColor: Color(0xFF1E293B),
              ),
            ]),
            _buildDrawerSection('Support', [
              ListTile(
                title: Text('Discussions / Doubts', style: TextStyle(color: Colors.white)),
                leading: Icon(Icons.chat_bubble, size: 20, color: Colors.white),
                onTap: () {
                  Navigator.pop(context);
                  setState(() => activePage = 'doubts');
                },
                selected: activePage == 'doubts',
                selectedTileColor: Color(0xFF1E293B),
              ),
            ]),
            _buildDrawerSection('Earnings', [
              ListTile(
                title: Text('My Earnings', style: TextStyle(color: Colors.white)),
                leading: Icon(Icons.account_balance_wallet, size: 20, color: Colors.white),
                onTap: () {
                  Navigator.pop(context);
                  setState(() => activePage = 'earnings');
                },
                selected: activePage == 'earnings',
                selectedTileColor: Color(0xFF1E293B),
              ),
            ]),
          ],
        ),
      ),
    ),
    body: SingleChildScrollView(  // FIXED: Proper body property
      padding: EdgeInsets.all(32),
      child: _buildPageContent(),
    ),
  );
}

// Helper method to reduce repetition (add this to your class)
Widget _buildDrawerSection(String title, List<Widget> tiles) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SizedBox(height: 16),
      Text(
        title,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Colors.grey[500],
        ),
      ),
      ...tiles,
    ],
  );
}

  Widget _buildPageContent() {
    switch (activePage) {
      case 'overview':
        return _buildOverview();
      case 'create':
        return _buildCreateCourse();
      case 'modules':
        return _buildModules();
      case 'publish':
        return _buildPublish();
      case 'students':
        return _buildStudents();
      case 'progress':
        return _buildProgress();
      case 'doubts':
        return _buildDoubts();
      case 'earnings':
        return _buildEarnings();
      default:
        return _buildOverview();
    }
  }

  Widget _buildOverview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Overview',
          style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 32),
        GridView.count(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          crossAxisCount: 4,
          childAspectRatio: 2,
          crossAxisSpacing: 24,
          mainAxisSpacing: 24,
          children: [
            _buildStatCard('Total Courses', stats['totalCourses'].toString(), 'Active courses'),
            _buildStatCard('Total Students', stats['totalStudents'].toString(), 'Enrolled'),
            _buildStatCard('₹${stats['earnings'].toStringAsFixed(2)}', 'Earnings', 'Total earnings'),
          ],
        ),
        SizedBox(height: 40),
        Row(
          children: [
            Expanded(child: _buildRecentCourses()),
            SizedBox(width: 24),
            Expanded(child: _buildLatestActivity()),
          ],
        ),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, String subtitle) {
    return Container(
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Color(0xFF111621),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Color(0xFF1E293B)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title, style: TextStyle(color: Colors.grey[400], fontSize: 12)),
          SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 4),
          Text(subtitle, style: TextStyle(color: Colors.green[400], fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildRecentCourses() {
    return Container(
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Color(0xFF111621),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Color(0xFF1E293B)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Recent Courses', style: TextStyle(fontSize: 20)),
          SizedBox(height: 16),
          ...courses.take(4).map((course) => Container(
            padding: EdgeInsets.all(16),
            margin: EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: Color(0xFF1A1F2C),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(course['title'] ?? 'Course', style: TextStyle(fontWeight: FontWeight.w600)),
                Text(
                  course['active'] ? '✅ Published' : '⏳ Draft',
                  style: TextStyle(color: Colors.grey[400], fontSize: 12),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildLatestActivity() {
    return Container(
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Color(0xFF111621),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Color(0xFF1E293B)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Latest Activity', style: TextStyle(fontSize: 20)),
          SizedBox(height: 16),
          ...List.generate(4, (i) => Padding(
            padding: EdgeInsets.only(bottom: 16),
            child: Text(
              'Student ${i + 1} completed lesson ${i + 1}.',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildCreateCourse() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Create New Course', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
        SizedBox(height: 24),
        Container(
          width: 600,
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Color(0xFF111621),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Color(0xFF1E293B)),
          ),
          child: Column(
            children: [
              TextField(
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Course Title *',
                  labelStyle: TextStyle(color: Colors.grey[400]),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  fillColor: Color(0xFF1A1F2C),
                  filled: true,
                ),
                onChanged: (v) => courseForm['title'] = v,
              ),
              SizedBox(height: 16),
              TextField(
                maxLines: 4,
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Course Description *',
                  labelStyle: TextStyle(color: Colors.grey[400]),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  fillColor: Color(0xFF1A1F2C),
                  filled: true,
                ),
                onChanged: (v) => courseForm['description'] = v,
              ),
              SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: courseForm['category'],
                decoration: InputDecoration(
                  labelText: 'Category *',
                  labelStyle: TextStyle(color: Colors.grey[400]),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  fillColor: Color(0xFF1A1F2C),
                  filled: true,
                ),
                items: categories.map<DropdownMenuItem<String>>((cat) {
                  return DropdownMenuItem(value: cat['name'], child: Text(cat['name']));
                }).toList(),
                onChanged: (v) => setState(() => courseForm['category'] = v ?? ''),
              ),
              SizedBox(height: 24),
              TextField(
                decoration: InputDecoration(
                  labelText: 'Thumbnail Image',
                  labelStyle: TextStyle(color: Colors.grey[400]),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  fillColor: Color(0xFF1A1F2C),
                  filled: true,
                ),
                // onTap: () async {
                //   FilePickerResult? result = await FilePicker.platform.pickFiles(type: FileType.image);
                //   if (result != null) {
                //     setState(() => thumbnailFile = File(result.files.single.path!));
                //   }
                // },
              ),
              if (thumbnailFile != null) ...[
                SizedBox(height: 8),
                Text('Selected: ${thumbnailFile!.path.split('/').last}', style: TextStyle(color: Colors.green[400])),
              ],
              SizedBox(height: 24),
              Text('Pricing', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
              SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Base Price',
                        labelStyle: TextStyle(color: Colors.grey[400]),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        fillColor: Color(0xFF1A1F2C),
                        filled: true,
                      ),
                      onChanged: (v) => courseForm['basePrice'] = double.tryParse(v) ?? 0.0,
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: TextField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Discount (%)',
                        labelStyle: TextStyle(color: Colors.grey[400]),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        fillColor: Color(0xFF1A1F2C),
                        filled: true,
                      ),
                      onChanged: (v) => courseForm['discount'] = double.tryParse(v) ?? 0.0,
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: TextField(
                      keyboardType: TextInputType.number,
                      enabled: false,
                      controller: TextEditingController(text: _calculateFinalPrice().toStringAsFixed(2)),
                      decoration: InputDecoration(
                        labelText: 'Final Price',
                        labelStyle: TextStyle(color: Colors.grey[400]),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        fillColor: Color(0xFF1A1F2C),
                        filled: true,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24),
              Row(
                children: [
                  Row(
                    children: [
                      Radio<String>(
                        value: 'free',
                        groupValue: courseForm['courseType'],
                        onChanged: (v) => setState(() {
                          courseForm['courseType'] = v!;
                          courseForm['basePrice'] = 0.0;
                          courseForm['discount'] = 0.0;
                        }),
                      ),
                      Text('Free Course'),
                    ],
                  ),
                  Row(
                    children: [
                      Radio<String>(
                        value: 'paid',
                        groupValue: courseForm['courseType'],
                        onChanged: (v) => setState(() => courseForm['courseType'] = v!),
                      ),
                      Text('Paid Course'),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 24),
              ElevatedButton(
                onPressed: handleCreateCourse,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF8B5CF6),
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                child: Text('Create Course', style: TextStyle(fontWeight: FontWeight.w600)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  double _calculateFinalPrice() {
    double basePrice = courseForm['basePrice'] ?? 0.0;
    double discount = courseForm['discount'] ?? 0.0;
    return (basePrice * (1 - discount / 100));
  }

  Widget _buildModules() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Add Modules & Lessons', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
        SizedBox(height: 24),
        Container(
          width: 600,
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Color(0xFF111621),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Color(0xFF1E293B)),
          ),
          child: Column(
            children: [
              // Create Section Form
              Container(
                padding: EdgeInsets.all(20),
                margin: EdgeInsets.only(bottom: 24),
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: Color(0xFF374151))),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Create Section (Module)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                    SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      initialValue: newSection['courseId'],
                      decoration: InputDecoration(
                        labelText: 'Course *',
                        labelStyle: TextStyle(color: Colors.grey[400]),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        fillColor: Color(0xFF1A1F2C),
                        filled: true,
                      ),
                      items: courses.map<DropdownMenuItem<String>>((course) {
                        return DropdownMenuItem(value: course['id'].toString(), child: Text(course['title']));
                      }).toList(),
                      onChanged: (v) => newSection['courseId'] = v ?? '',
                    ),
                    SizedBox(height: 16),
                    TextField(
                      decoration: InputDecoration(
                        labelText: 'Section Title *',
                        labelStyle: TextStyle(color: Colors.grey[400]),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        fillColor: Color(0xFF1A1F2C),
                        filled: true,
                      ),
                      onChanged: (v) => newSection['title'] = v,
                    ),
                    SizedBox(height: 16),
                    TextField(
                      maxLines: 3,
                      decoration: InputDecoration(
                        labelText: 'Description',
                        labelStyle: TextStyle(color: Colors.grey[400]),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        fillColor: Color(0xFF1A1F2C),
                        filled: true,
                      ),
                      onChanged: (v) => newSection['description'] = v,
                    ),
                    SizedBox(height: 16),
                    TextField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Order',
                        labelStyle: TextStyle(color: Colors.grey[400]),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        fillColor: Color(0xFF1A1F2C),
                        filled: true,
                      ),
                      onChanged: (v) => newSection['sectionOrder'] = int.tryParse(v) ?? 1,
                    ),
                    SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: handleCreateSection,
                      style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF2563EB)),
                      child: Text('Create Section'),
                    ),
                  ],
                ),
              ),
              // Add Lesson Form
              DropdownButtonFormField<String>(
                initialValue: moduleForm['courseId'],
                decoration: InputDecoration(
                  labelText: 'Course *',
                  labelStyle: TextStyle(color: Colors.grey[400]),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  fillColor: Color(0xFF1A1F2C),
                  filled: true,
                ),
                items: courses.map<DropdownMenuItem<String>>((course) {
                  return DropdownMenuItem(value: course['id'].toString(), child: Text(course['title']));
                }).toList(),
                onChanged: (v) {
                  moduleForm['courseId'] = v ?? '';
                  moduleForm['sectionId'] = '';
                },
              ),
              SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: moduleForm['sectionId'],
                decoration: InputDecoration(
                  labelText: 'Section *',
                  labelStyle: TextStyle(color: Colors.grey[400]),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  fillColor: Color(0xFF1A1F2C),
                  filled: true,
                ),
                items: sections.map<DropdownMenuItem<String>>((sec) {
                  return DropdownMenuItem(value: sec['id'].toString(), child: Text(sec['title']));
                }).toList(),
                onChanged: (v) => moduleForm['sectionId'] = v ?? '',
              ),
              SizedBox(height: 16),
              TextField(
                decoration: InputDecoration(
                  labelText: 'Lesson Title *',
                  labelStyle: TextStyle(color: Colors.grey[400]),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  fillColor: Color(0xFF1A1F2C),
                  filled: true,
                ),
                onChanged: (v) => moduleForm['lessonTitle'] = v,
              ),
              SizedBox(height: 16),
              TextField(
                decoration: InputDecoration(
                  labelText: 'Lesson Video (Optional)',
                  labelStyle: TextStyle(color: Colors.grey[400]),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  fillColor: Color(0xFF1A1F2C),
                  filled: true,
                ),
                // onTap: () async {
                //   FilePickerResult? result = await FilePicker.platform.pickFiles(type: FileType.video);
                //   if (result != null) {
                //     setState(() => videoFile = File(result.files.single.path!));
                //   }
                // },
              ),
              if (videoFile != null) ...[
                SizedBox(height: 8),
                Text('Selected: ${videoFile!.path.split('/').last}', style: TextStyle(color: Colors.green[400])),
              ],
              SizedBox(height: 16),
              TextField(
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Lesson Description (Optional)',
                  labelStyle: TextStyle(color: Colors.grey[400]),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  fillColor: Color(0xFF1A1F2C),
                  filled: true,
                ),
                onChanged: (v) => moduleForm['lessonDescription'] = v,
              ),
              SizedBox(height: 24),
              ElevatedButton(
                onPressed: handleAddLesson,
                style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF8B5CF6)),
                child: Text('Add Lesson', style: TextStyle(fontWeight: FontWeight.w600)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPublish() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Publish Course', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
        SizedBox(height: 24),
        Container(
          width: 600,
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Color(0xFF111621),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Color(0xFF1E293B)),
          ),
          child: Column(
            children: [
              Text('Select a course to publish', style: TextStyle(color: Colors.grey[300])),
              SizedBox(height: 16),
              ...courses.map((course) => Container(
                margin: EdgeInsets.only(bottom: 12),
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Color(0xFF1A1F2C),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(course['title'] ?? '', style: TextStyle(fontWeight: FontWeight.w600)),
                        Text(
                          'Status: ${course['active'] ? 'Published ✅' : 'Draft ⏳'}',
                          style: TextStyle(color: Colors.grey[400], fontSize: 12),
                        ),
                      ],
                    ),
                    course['active'] == true
                        ? ElevatedButton(
                            onPressed: () => handleUnpublishCourse(course['id']),
                            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                            child: Text('Unpublish'),
                          )
                        : ElevatedButton(
                            onPressed: () => handlePublishCourse(course['id']),
                            style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF8B5CF6)),
                            child: Text('Publish'),
                          ),
                  ],
                ),
              )),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStudents() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Enrolled Students', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
        SizedBox(height: 16),
        Row(
          children: [
            Text('Select Course: ', style: TextStyle(color: Colors.grey[300])),
            SizedBox(width: 8),
            DropdownButton<String>(
              value: selectedCourseId.isEmpty ? null : selectedCourseId,
              items: courses.map((course) {
                return DropdownMenuItem(value: course['id'].toString(), child: Text(course['title']));
              }).toList(),
              onChanged: (v) {
                setState(() => selectedCourseId = v ?? '');
                handleFetchStudents(v ?? '');
              },
            ),
          ],
        ),
        SizedBox(height: 24),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Color(0xFF111621),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Color(0xFF1E293B)),
          ),
          child: DataTable(
            columns: [
              DataColumn(label: Text('Name')),
              DataColumn(label: Text('Email')),
            ],
            rows: students.map((stu) {
              return DataRow(cells: [
                DataCell(Text(stu['firstName'] ?? 'Student')),
                DataCell(Text(stu['email'] ?? '')),
              ]);
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildProgress() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Track Student Progress', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
        SizedBox(height: 16),
        Row(
          children: [
            Text('Select Course: ', style: TextStyle(color: Colors.grey[300])),
            SizedBox(width: 8),
            DropdownButton<String>(
              value: selectedCourseId.isEmpty ? null : selectedCourseId,
              items: courses.map((course) {
                return DropdownMenuItem(value: course['id'].toString(), child: Text(course['title']));
              }).toList(),
              onChanged: (v) {
                setState(() => selectedCourseId = v ?? '');
                handleFetchProgress(v ?? '');
              },
            ),
          ],
        ),
        SizedBox(height: 24),
        Container(
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Color(0xFF111621),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Color(0xFF1E293B)),
          ),
          child: Column(
            children: studentProgress.map((progress) => Container(
              margin: EdgeInsets.only(bottom: 12),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Color(0xFF1A1F2C),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(progress['customer']?['firstName'] ?? 'Student', style: TextStyle(fontWeight: FontWeight.w600)),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: LinearProgressIndicator(
                          value: progress['completed'] ? 1.0 : 0.5,
                          backgroundColor: Colors.grey[700],
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
                        ),
                      ),
                      SizedBox(width: 8),
                      Text(progress['completed'] ? '100%' : '50%', style: TextStyle(color: Colors.grey[400])),
                    ],
                  ),
                ],
              ),
            )).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildDoubts() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Student Discussions', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
        SizedBox(height: 16),
        Row(
          children: [
            Text('Select Course: ', style: TextStyle(color: Colors.grey[300])),
            SizedBox(width: 8),
            DropdownButton<String>(
              value: selectedCourseId.isEmpty ? null : selectedCourseId,
              items: courses.map((course) {
                return DropdownMenuItem(value: course['id'].toString(), child: Text(course['title']));
              }).toList(),
              onChanged: (v) {
                setState(() => selectedCourseId = v ?? '');
                handleFetchDiscussions(v ?? '');
              },
            ),
          ],
        ),
        SizedBox(height: 24),
        Container(
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Color(0xFF111621),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Color(0xFF1E293B)),
          ),
          child: Column(
            children: discussions.map((discussion) => Container(
              margin: EdgeInsets.only(bottom: 12),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Color(0xFF1A1F2C),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${discussion['author']?['firstName']}: ${discussion['content']}', style: TextStyle(fontWeight: FontWeight.w600)),
                  SizedBox(height: 4),
                  Text(discussion['createdAt'] ?? '', style: TextStyle(color: Colors.grey[400], fontSize: 12)),
                ],
              ),
            )).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildEarnings() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('My Earnings', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
        SizedBox(height: 24),
        Container(
          width: 600,
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Color(0xFF111621),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Color(0xFF1E293B)),
          ),
          child: Column(
            children: [
              Text(
                '₹${stats['earnings'].toStringAsFixed(2)}',
                style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
              ),
              Text('Total earnings from all courses', style: TextStyle(color: Colors.grey[400])),
              SizedBox(height: 24),
              Wrap(
                spacing: 16,
                runSpacing: 16,
                children: courses.map((course) => Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Color(0xFF1A1F2C),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(course['title'] ?? '', style: TextStyle(fontWeight: FontWeight.w600)),
                      Text('Category: ${course['category']?['name'] ?? 'N/A'}', style: TextStyle(color: Colors.grey[400])),
                    ],
                  ),
                )).toList(),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // API Functions (Mock implementations)
  Future<void> fetchMentorStats() async {
    // Mock data
    await Future.delayed(Duration(seconds: 1));
    setState(() {
      stats = {
        'totalCourses': 3,
        'totalStudents': 45,
        'assignmentsPending': 4,
        'earnings': 12500.50,
      };
      courses = [
        {'id': 1, 'title': 'Flutter Development', 'active': true},
        {'id': 2, 'title': 'React Native', 'active': false},
        {'id': 3, 'title': 'Dart Programming', 'active': true},
      ];
    });
  }

  Future<void> fetchCategories() async {
    await Future.delayed(Duration(seconds: 1));
    setState(() {
      categories = [
        {'id': 1, 'name': 'Mobile Development'},
        {'id': 2, 'name': 'Web Development'},
        {'id': 3, 'name': 'Backend'},
      ];
    });
  }

  Future<void> handleCreateCourse() async {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Course created successfully!')),
    );
    courseForm = {
      'title': '',
      'description': '',
      'category': '',
      'basePrice': 0.0,
      'discount': 0.0,
      'finalPrice': 0.0,
      'courseType': 'free',
    };
    thumbnailFile = null;
  }

  Future<void> handleCreateSection() async {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Section created successfully!')),
    );
  }

  Future<void> handleAddLesson() async {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Lesson added successfully!')),
    );
    videoFile = null;
  }

  Future<void> handlePublishCourse(String courseId) async {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Course published successfully!')),
    );
  }

  Future<void> handleUnpublishCourse(String courseId) async {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Course unpublished successfully!')),
    );
  }

  Future<void> handleFetchStudents(String courseId) async {
    await Future.delayed(Duration(seconds: 1));
    setState(() {
      students = [
        {'id': 1, 'firstName': 'John Doe', 'email': 'john@example.com'},
        {'id': 2, 'firstName': 'Jane Smith', 'email': 'jane@example.com'},
      ];
    });
  }

  Future<void> handleFetchProgress(String courseId) async {
    await Future.delayed(Duration(seconds: 1));
    setState(() {
      studentProgress = [
        {'customer': {'firstName': 'John'}, 'completed': true},
        {'customer': {'firstName': 'Jane'}, 'completed': false},
      ];
    });
  }

  Future<void> handleFetchDiscussions(String courseId) async {
    await Future.delayed(Duration(seconds: 1));
    setState(() {
      discussions = [
        {'author': {'firstName': 'John'}, 'content': 'Great lesson!', 'createdAt': '2024-01-01'},
        {'author': {'firstName': 'Jane'}, 'content': 'Need clarification', 'createdAt': '2024-01-02'},
      ];
    });
  }
}
