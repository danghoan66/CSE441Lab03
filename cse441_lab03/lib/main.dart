import 'package:flutter/material.dart';

import 'ui/widgets/course_card.dart';
import 'ui/widgets/custom_badge.dart';
import 'ui/widgets/promo_banner.dart';

void main() {
  runApp(const Lab03LayoutApp());
}

class Lab03LayoutApp extends StatelessWidget {
  const Lab03LayoutApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TLU Course Showcase',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const CourseShowcaseScreen(),
    );
  }
}

class CourseShowcaseScreen extends StatefulWidget {
  const CourseShowcaseScreen({super.key});

  @override
  State<CourseShowcaseScreen> createState() {
    return _CourseShowcaseScreenState();
  }
}

class _CourseShowcaseScreenState extends State<CourseShowcaseScreen> {
  String statusMessage =
      'Sẵn sàng tương tác! Hãy thử bấm vào các thẻ bên dưới.';

  void updateStatus(String newMessage) {
    setState(() {
      statusMessage = newMessage;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text(
          'DANH MỤC HỌC PHẦN TLU',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Center(
                child: TluVerifiedBadge(title: 'Hệ thống Đào tạo Tín chỉ'),
              ),

              const SizedBox(height: 12),

              const PromoBanner(),

              const SizedBox(height: 24),

              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.teal.shade300),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.touch_app_rounded,
                      color: Colors.teal,
                      size: 26,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        statusMessage,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.teal.shade900,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        updateStatus(
                          'Bạn vừa nhấn một lần vào GestureDetector!',
                        );
                      },
                      onDoubleTap: () {
                        updateStatus('Bạn vừa nhấn đúp vào GestureDetector!');
                      },
                      onLongPress: () {
                        updateStatus('Bạn vừa giữ lâu vào GestureDetector!');
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.blueAccent,
                            width: 2,
                          ),
                        ),
                        child: const Column(
                          children: [
                            Icon(
                              Icons.gesture_rounded,
                              color: Colors.blueAccent,
                            ),
                            SizedBox(height: 4),
                            Text(
                              'GestureDetector\nNhấn đúp/Giữ lâu',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Material(
                      color: Colors.teal,
                      borderRadius: BorderRadius.circular(12),
                      child: InkWell(
                        onTap: () {
                          updateStatus(
                            'Bạn vừa bấm InkWell có hiệu ứng sóng nước!',
                          );
                        },
                        borderRadius: BorderRadius.circular(12),
                        splashColor: Colors.white.withOpacity(0.4),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          child: const Column(
                            children: [
                              Icon(
                                Icons.water_drop_rounded,
                                color: Colors.white,
                              ),
                              SizedBox(height: 4),
                              Text(
                                'InkWell Button\nHiệu ứng sóng nước',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              const Text(
                'DANH SÁCH HỌC PHẦN NỔI BẬT',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 15,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 12),

              CourseCard(
                courseCode: 'CSE441',
                title: 'Phát triển ứng dụng di động đa nền tảng với Flutter',
                instructor: 'TS. Nguyễn Văn X',
                credits: 3,
                isPrerequisite: true,
                onTap: () {
                  updateStatus('Đang xem chi tiết môn CSE441 - Mobile Flutter');
                },
              ),

              CourseCard(
                courseCode: 'CSE381',
                title: 'Phát triển ứng dụng Web chuyên sâu NodeJS và React',
                instructor: 'ThS. Trần Thị Y',
                credits: 3,
                onTap: () {
                  updateStatus('Đang xem chi tiết môn CSE381 - Web React');
                },
              ),

              CourseCard(
                courseCode: 'CSE485',
                title: 'Trí tuệ nhân tạo và học máy ứng dụng',
                instructor: 'PGS.TS. Lê Văn Z',
                credits: 4,
                isPrerequisite: true,
                onTap: () {
                  updateStatus(
                    'Đang xem chi tiết môn CSE485 - Trí tuệ nhân tạo',
                  );
                },
              ),

              CourseCard(
                courseCode: 'CSE499',
                title: 'Đồ án tốt nghiệp và thực tập chuyên ngành',
                instructor: 'GVHD của sinh viên',
                credits: 6,
                onTap: () {
                  updateStatus(
                    'Đang xem chi tiết môn CSE499 - Đồ án tốt nghiệp',
                  );
                },
              ),

              CourseCard(
                courseCode: 'CSE484',
                title: 'Kiểm thử và đảm bảo chất lượng phần mềm',
                instructor: 'Giảng viên chuyên ngành',
                credits: 3,
                onTap: () {
                  updateStatus(
                    'Đang xem chi tiết môn CSE484 - Kiểm thử phần mềm',
                  );
                },
              ),

              CourseCard(
                courseCode: 'CSE445',
                title: 'Phát triển phần mềm hướng dịch vụ',
                instructor: 'Giảng viên chuyên ngành',
                credits: 3,
                onTap: () {
                  updateStatus('Đang xem chi tiết môn CSE445');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
