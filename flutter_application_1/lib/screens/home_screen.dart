// ✅ Updated lib/screens/home_screen.dart - Runs PERFECTLY without backend!
import 'package:flutter/material.dart';
// Keep for mock data parsing

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  List courses = [];
  Map<String, dynamic> stats = {
    'totalStudents': 12500,
    'totalMentors': 350,
    'totalCourses': 247,
    'totalBookings': 8900,
  };
  List categories = [
    {'name': 'Web Development'},
    {'name': 'Mobile Apps'},
    {'name': 'Data Science'},
    {'name': 'DevOps'},
    {'name': 'UI/UX Design'}
  ];
  String selectedCategory = "ALL";
  bool openVideo = false;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadMockData(); // ✅ Mock data - no backend needed!
  }

  // ✅ MOCK DATA - No backend required
  void _loadMockData() {
    setState(() {
      courses = [
        {
          'id': 1,
          'title': 'Complete React Developer in 2026',
          'price': 49.99,
          'categoryName': 'Web Development',
          'mentorName': 'John Doe',
          'thumbnailPath': ''
        },
        {
          'id': 2,
          'title': 'Flutter Masterclass',
          'price': 59.99,
          'categoryName': 'Mobile Apps',
          'mentorName': 'Jane Smith',
          'thumbnailPath': ''
        },
        {
          'id': 3,
          'title': 'Python for Data Science',
          'price': 39.99,
          'categoryName': 'Data Science',
          'mentorName': 'Mike Johnson',
          'thumbnailPath': ''
        },
        {
          'id': 4,
          'title': 'Docker & Kubernetes',
          'price': 69.99,
          'categoryName': 'DevOps',
          'mentorName': 'Sarah Wilson',
          'thumbnailPath': ''
        },
        {
          'id': 5,
          'title': 'Figma to Flutter',
          'price': 29.99,
          'categoryName': 'UI/UX Design',
          'mentorName': 'Alex Brown',
          'thumbnailPath': ''
        },
        {
          'id': 6,
          'title': 'Advanced JavaScript',
          'price': 44.99,
          'categoryName': 'Web Development',
          'mentorName': 'Emily Davis',
          'thumbnailPath': ''
        },
      ];
    });
  }

  List get filteredCourses {
    if (selectedCategory == "ALL") return courses;
    return courses.where((c) =>
        (c['categoryName']?.toString().toLowerCase() ?? '') ==
        selectedCategory.toLowerCase()).toList();
  }

  Future<void> purchaseAndEnroll(int courseId) async {
    if (!mounted) return;
    setState(() => isLoading = true);
    await Future.delayed(const Duration(seconds: 1)); // Mock loading
    
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Enrolled in course #$courseId! 🎉")),
      );
      Navigator.pushNamed(context, '/user-dashboard');
    }
    if (mounted) setState(() => isLoading = false);
  }

  // ALL BUILDER METHODS (unchanged, using mock data)
  Widget _buildHeroBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05), // ✅ Fixed deprecated
        border: Border.all(color: const Color(0x4068D391)),
        borderRadius: BorderRadius.circular(999),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 8,
            height: 8,
            child: DecoratedBox(
              decoration: BoxDecoration(color: Color(0xFF10B981), shape: BoxShape.circle),
            ),
          ),
          SizedBox(width: 8),
          Text("Learn from top mentors worldwide", 
               style: TextStyle(color: Color(0xFF6EE7B7), fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildHeroTitle() {
    return Text.rich(
      TextSpan(
        children: [
          const TextSpan(
            text: "Upgrade your ",
            style: TextStyle(
              fontSize: 36, 
              fontWeight: FontWeight.w800, 
              height: 1.1,
              color: Colors.white
            )
          ),
          TextSpan(
            text: "tech skills",
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.w800,
              height: 1.1,
              foreground: Paint()..shader = LinearGradient(
                colors: const [
                  Color(0xFF38BDF8),
                  Color(0xFF10B981)
                ],
              ).createShader(const Rect.fromLTWH(0, 0, 400, 100)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroDescription() {
    return const Text(
      "Master in-demand skills with expert-led courses. Join 50K+ learners worldwide and accelerate your career today.",
      style: TextStyle(fontSize: 18, color: Color(0xFF9CA3AF), height: 1.5),
    );
  }

  Widget _buildHeroCTAs() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF38BDF8),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text(
              "Get Started", 
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)
            ),
          )
        ),
        const SizedBox(width: 16),
        Expanded(
          child: OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: BorderSide(color: Color(0xFF38BDF8)),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text(
              "View Courses", 
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)
            ),
          )
        ),
      ],
    );
  }

  Widget _buildMiniStats() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildMiniStat(stats['totalStudents'] ?? 0, 'Active', Icons.people),
        _buildMiniStat(stats['totalCourses'] ?? 0, 'Courses', Icons.menu_book),
        _buildMiniStat(stats['totalMentors'] ?? 0, 'Mentors', Icons.school),
      ],
    );
  }

  Widget _buildHeroVisual() {
    return Container(
      height: 300,
      decoration: BoxDecoration(
        color: Colors.blue.withValues(alpha: 0.1), // ✅ Fixed
        borderRadius: BorderRadius.circular(24),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.school, size: 120, color: Color(0xFF38BDF8)),
          SizedBox(height: 16),
          Text(
            "Your Learning\nJourney Starts Here",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMiniStat(int value, String label, IconData icon) {
    return Column(
      children: [
        Text(
          '$value',
          style: const TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w800,
            color: Colors.white
          ),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 14, color: Color(0xFF9CA3AF)),
        ),
        Icon(icon, color: const Color(0xFF6EE7B7), size: 20),
      ],
    );
  }

  Widget _buildStatsStrip() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Expanded(child: _buildMiniStat(stats['totalStudents'] ?? 0, 'Students', Icons.people)),
          Expanded(child: _buildMiniStat(stats['totalMentors'] ?? 0, 'Mentors', Icons.school)),
          Expanded(child: _buildMiniStat(stats['totalCourses'] ?? 0, 'Courses', Icons.menu_book)),
          Expanded(child: _buildMiniStat(stats['totalBookings'] ?? 0, 'Bookings', Icons.bookmark)),
        ],
      ),
    );
  }

  Widget _buildPopularCourses() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Popular Courses",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: Colors.white),
              ),
              DropdownButton<String>(
                value: selectedCategory,
                dropdownColor: const Color(0xFF020617),
                style: const TextStyle(color: Colors.white),
                underline: Container(height: 2, color: const Color(0xFF38BDF8)),
                items: ["ALL", ...categories.map((c) => c['name']?.toString() ?? '')]
                    .map((String value) => DropdownMenuItem<String>(value: value, child: Text(value)))
                    .toList(),
                onChanged: (value) => setState(() => selectedCategory = value ?? "ALL"),
              ),
            ],
          ),
          const SizedBox(height: 24),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.85,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: filteredCourses.length,
            itemBuilder: (context, index) {
              final course = filteredCourses[index];
              return GestureDetector(
                onTap: isLoading ? null : () => purchaseAndEnroll(course['id']),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.05), // ✅ Fixed
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Stack(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.grey.withValues(alpha: 0.3), // ✅ Fixed
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(Icons.play_circle, color: Colors.white54, size: 48),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(course['title'] ?? 'Untitled Course',
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text("\$${course['price'] ?? 0}",
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF38BDF8)),
                          ),
                        ],
                      ),
                      if (isLoading)
                        Container(color: Colors.black54, child: const Center(child: CircularProgressIndicator(color: Color(0xFF38BDF8)))),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildVideoModal() {
    return Container(
      color: Colors.black87,
      child: Stack(
        children: [
          const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.play_circle, size: 80, color: Colors.white),
                SizedBox(height: 16),
                Text("Video Preview", style: TextStyle(color: Colors.white, fontSize: 18)),
              ],
            ),
          ),
          Positioned(
            top: 60,
            right: 20,
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.white, size: 30),
              onPressed: () => setState(() => openVideo = false),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeroBadge(),
                const SizedBox(height: 16),
                _buildHeroTitle(),
                const SizedBox(height: 16),
                _buildHeroDescription(),
                const SizedBox(height: 32),
                _buildHeroCTAs(),
                const SizedBox(height: 32),
                _buildMiniStats(),
              ],
            ),
          ),
          const SizedBox(width: 48),
          Expanded(child: _buildHeroVisual()),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF020617),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: MediaQuery.of(context).padding.top + 96),
                _buildHeroSection(),
                const SizedBox(height: 56),
                _buildStatsStrip(),
                const SizedBox(height: 64),
                _buildPopularCourses(),
                const SizedBox(height: 80),
              ],
            ),
          ),
          if (openVideo) _buildVideoModal(),
        ],
      ),
    );
  }
}



















// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
//   List courses = [];
//   Map<String, dynamic> stats = {
//     'totalStudents': 0,
//     'totalMentors': 0,
//     'totalCourses': 0,
//     'totalBookings': 0,
//   };
//   List categories = [];
//   String selectedCategory = "ALL";
//   bool openVideo = false;
//   bool isLoading = false;

//   @override
//   void initState() {
//     super.initState();
//     loadCourses();
//     loadStats();
//     loadCategories();
//   }

//   Future<void> loadCourses() async {
//     try {
//       final res = await http.get(Uri.parse("http://10.0.2.2:8080/api/courses"));
//       if (res.statusCode == 200 && mounted) {
//         setState(() {
//           courses = json.decode(res.body);
//         });
//       }
//     } catch (err) {
//       debugPrint("Error fetching courses: $err");
//     }
//   }

//   Future<void> loadStats() async {
//     try {
//       final res = await http.get(Uri.parse("http://10.0.2.2:8080/api/admin/dashboard/stats") );
//       if (res.statusCode == 200 && mounted) {
//         setState(() {
//           stats = json.decode(res.body);
//         });
//       }
//     } catch (err) {
//       debugPrint("Error fetching stats: $err");
//     }
//   }

//   Future<void> loadCategories() async {
//     try {
//       final res = await http.get(Uri.parse("http://10.0.2.2:8080/api/courses/categories"));
//       if (res.statusCode == 200 && mounted) {
//         setState(() {
//           categories = json.decode(res.body);
//         });
//       }
//     } catch (err) {
//       debugPrint("Error fetching categories: $err");
//     }
//   }

//   List get filteredCourses {
//     if (selectedCategory == "ALL") return courses;
//     return courses.where((c) =>
//         (c['categoryName']?.toString().toLowerCase() ?? '') ==
//         selectedCategory.toLowerCase()).toList();
//   }

//   Future<void> purchaseAndEnroll(int courseId) async {
//     if (!mounted) return;
//     setState(() => isLoading = true);
//     try {
//       final res = await http.post(
//         Uri.parse("http://10.0.2.2:8080/api/student/purchase-enroll/$courseId"),
//         headers: {'Content-Type': 'application/json'},
//       );

//       if (res.statusCode == 200 && mounted) {
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text("Enrolled successfully!")),
//           );
//         }
//         if (mounted) {
//           Navigator.pushNamed(context, '/user-dashboard');
//         }
//       }
//     } catch (err) {
//       debugPrint("Enroll error: $err");
//       if (err.toString().contains("NOT_LOGGED_IN") && mounted) {
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text("Please login as User first.")),
//           );
//         }
//         if (mounted) {
//           Navigator.pushNamed(context, '/login');
//         }
//       } else if (mounted) {
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text("Failed to enroll in course")),
//           );
//         }
//       }
//     } finally {
//       if (mounted) {
//         setState(() => isLoading = false);
//       }
//     }
//   }

//   // Hero Section Builders
//   Widget _buildHeroBadge() {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.05),
//         border: Border.all(color: const Color(0x4068D391)),
//         borderRadius: BorderRadius.circular(999),
//       ),
//       child: const Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           SizedBox(
//             width: 8,
//             height: 8,
//             child: DecoratedBox(
//               decoration: BoxDecoration(color: Color(0xFF10B981), shape: BoxShape.circle),
//             ),
//           ),
//           SizedBox(width: 8),
//           Text("Learn from top mentors worldwide", 
//                style: TextStyle(color: Color(0xFF6EE7B7), fontSize: 12)),
//         ],
//       ),
//     );
//   }

//   Widget _buildHeroTitle() {
//     return Text.rich(
//       TextSpan(
//         children: [
//           const TextSpan(
//             text: "Upgrade your ",
//             style: TextStyle(
//               fontSize: 36, 
//               fontWeight: FontWeight.w800, 
//               height: 1.1,
//               color: Colors.white
//             )
//           ),
//           TextSpan(
//             text: "tech skills",
//             style: TextStyle(
//               fontSize: 36,
//               fontWeight: FontWeight.w800,
//               height: 1.1,
//               foreground: Paint()..shader = LinearGradient(
//                 colors: const [
//                   Color(0xFF38BDF8),
//                   Color(0xFF10B981)
//                 ],
//               ).createShader(Rect.fromLTWH(0, 0, 400, 100)),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildHeroDescription() {
//     return const Text(
//       "Master in-demand skills with expert-led courses. Join 50K+ learners worldwide and accelerate your career today.",
//       style: TextStyle(fontSize: 18, color: Color(0xFF9CA3AF), height: 1.5),
//     );
//   }

//   Widget _buildHeroCTAs() {
//     return Row(
//       children: [
//         Expanded(
//           child: ElevatedButton(
//             onPressed: () {},
//             style: ElevatedButton.styleFrom(
//               backgroundColor: const Color(0xFF38BDF8),
//               foregroundColor: Colors.white,
//               padding: const EdgeInsets.symmetric(vertical: 16),
//               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//             ),
//             child: const Text(
//               "Get Started", 
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)
//             ),
//           )
//         ),
//         const SizedBox(width: 16),
//         Expanded(
//           child: OutlinedButton(
//             onPressed: () {},
//             style: OutlinedButton.styleFrom(
//               foregroundColor: Colors.white,
//               side: BorderSide(color: Color(0xFF38BDF8)),
//               padding: const EdgeInsets.symmetric(vertical: 16),
//               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//             ),
//             child: const Text(
//               "View Courses", 
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)
//             ),
//           )
//         ),
//       ],
//     );
//   }

//   Widget _buildMiniStats() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         _buildMiniStat(stats['totalStudents'] ?? 0, 'Active', Icons.people),
//         _buildMiniStat(stats['totalCourses'] ?? 0, 'Courses', Icons.menu_book),
//         _buildMiniStat(stats['totalMentors'] ?? 0, 'Mentors', Icons.school),
//       ],
//     );
//   }

//   Widget _buildHeroVisual() {
//     return Container(
//       height: 300,
//       decoration: BoxDecoration(
//         color: Colors.blue.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(24),
//       ),
//       child: const Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(Icons.school, size: 120, color: Color(0xFF38BDF8)),
//           SizedBox(height: 16),
//           Text(
//             "Your Learning\nJourney Starts Here",
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.w600,
//               color: Colors.white70,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildMiniStat(int value, String label, IconData icon) {
//     return Column(
//       children: [
//         Text(
//           '$value',
//           style: const TextStyle(
//             fontSize: 32,
//             fontWeight: FontWeight.w800,
//             color: Colors.white
//           ),
//         ),
//         Text(
//           label,
//           style: const TextStyle(fontSize: 14, color: Color(0xFF9CA3AF)),
//         ),
//         Icon(icon, color: const Color(0xFF6EE7B7), size: 20),
//       ],
//     );
//   }

//   // Main Section Builders
//   Widget _buildStatsStrip() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 24),
//       child: Row(
//         children: [
//           Expanded(
//             child: _buildMiniStat(stats['totalStudents'] ?? 0, 'Students', Icons.people)
//           ),
//           Expanded(
//             child: _buildMiniStat(stats['totalMentors'] ?? 0, 'Mentors', Icons.school)
//           ),
//           Expanded(
//             child: _buildMiniStat(stats['totalCourses'] ?? 0, 'Courses', Icons.menu_book)
//           ),
//           Expanded(
//             child: _buildMiniStat(stats['totalBookings'] ?? 0, 'Bookings', Icons.bookmark)
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildPopularCourses() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 24),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text(
//                 "Popular Courses",
//                 style: TextStyle(
//                   fontSize: 24,
//                   fontWeight: FontWeight.w700,
//                   color: Colors.white
//                 ),
//               ),
//               DropdownButton<String>(
//                 value: selectedCategory,
//                 dropdownColor: Color(0xFF020617),
//                 style: const TextStyle(color: Colors.white),
//                 underline: Container(
//                   height: 2,
//                   color: const Color(0xFF38BDF8),
//                 ),
//                 items: ["ALL", ...categories.map((c) => c['name']?.toString() ?? '')]
//                     .map((String value) {
//                   return DropdownMenuItem<String>(
//                     value: value,
//                     child: Text(value),
//                   );
//                 }).toList(),
//                 onChanged: (value) {
//                   if (value != null) {
//                     setState(() => selectedCategory = value);
//                   }
//                 },
//               ),
//             ],
//           ),
//           const SizedBox(height: 24),
//           GridView.builder(
//             shrinkWrap: true,
//             physics: const NeverScrollableScrollPhysics(),
//             gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: 2,
//               childAspectRatio: 0.85,
//               crossAxisSpacing: 16,
//               mainAxisSpacing: 16,
//             ),
//             itemCount: filteredCourses.length,
//             itemBuilder: (context, index) {
//               final course = filteredCourses[index];
//               return GestureDetector(
//                 onTap: isLoading 
//                     ? null 
//                     : () => purchaseAndEnroll(course['id']),
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.05),
//                     borderRadius: BorderRadius.circular(16),
//                   ),
//                   padding: const EdgeInsets.all(16),
//                   child: Stack(
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Expanded(
//                             child: Container(
//                               decoration: BoxDecoration(
//                                 color: Colors.grey.withOpacity(0.3),
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                               child: const Icon(
//                                 Icons.play_circle,
//                                 color: Colors.white54,
//                                 size: 48,
//                               ),
//                             ),
//                           ),
//                           const SizedBox(height: 12),
//                           Text(
//                             course['title'] ?? 'Untitled Course',
//                             style: const TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.w600,
//                               color: Colors.white
//                             ),
//                             maxLines: 2,
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                           const SizedBox(height: 4),
//                           Text(
//                             "\$${course['price'] ?? 0}",
//                             style: const TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.w800,
//                               color: Color(0xFF38BDF8)
//                             ),
//                           ),
//                         ],
//                       ),
//                       if (isLoading)
//                         Container(
//                           color: Colors.black54,
//                           child: const Center(
//                             child: CircularProgressIndicator(color: Color(0xFF38BDF8)),
//                           ),
//                         ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildVideoModal() {
//     return Container(
//       color: Colors.black87,
//       child: Stack(
//         children: [
//           const Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Icon(Icons.play_circle, size: 80, color: Colors.white),
//                 SizedBox(height: 16),
//                 Text(
//                   "Video Preview",
//                   style: TextStyle(color: Colors.white, fontSize: 18),
//                 ),
//               ],
//             ),
//           ),
//           Positioned(
//             top: 60,
//             right: 20,
//             child: IconButton(
//               icon: const Icon(Icons.close, color: Colors.white, size: 30),
//               onPressed: () => setState(() => openVideo = false),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildHeroSection() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 24),
//       child: Row(
//         children: [
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 _buildHeroBadge(),
//                 const SizedBox(height: 16),
//                 _buildHeroTitle(),
//                 const SizedBox(height: 16),
//                 _buildHeroDescription(),
//                 const SizedBox(height: 32),
//                 _buildHeroCTAs(),
//                 const SizedBox(height: 32),
//                 _buildMiniStats(),
//               ],
//             ),
//           ),
//           const SizedBox(width: 48),
//           Expanded(child: _buildHeroVisual()),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF020617),
//       body: Stack(
//         children: [
//           SingleChildScrollView(
//             child: Column(
//               children: [
//                 SizedBox(height: MediaQuery.of(context).padding.top + 96),
//                 // Hero Section
//                 _buildHeroSection(),
//                 SizedBox(height: 56),
//                 // Stats Strip
//                 _buildStatsStrip(),
//                 SizedBox(height: 64),
//                 // Popular Courses
//                 _buildPopularCourses(),
//                 SizedBox(height: 80),
//               ],
//             ),
//           ),
//           if (openVideo) _buildVideoModal(),
//         ],
//       ),
//     );
//   }
// }

