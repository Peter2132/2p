import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() => runApp(const CourseDetailsApp());

class CourseDetailsApp extends StatelessWidget {
  const CourseDetailsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CourseDetailsScreen(),
    );
  }
}

// ---------- СТАТУС БАР ----------
class StatusBar extends StatelessWidget {
  const StatusBar({super.key});

  @override
  Widget build(BuildContext context) {
    const barColor = Color(0xFF09101D);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          '9:41',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: barColor,
          ),
        ),
        Row(
          children: [
            // связь (лестница)
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(4, (i) {
                return Container(
                  width: 3,
                  height: 4.0 + i * 3,
                  margin: const EdgeInsets.symmetric(horizontal: 1),
                  color: barColor,
                );
              }),
            ),
            const SizedBox(width: 6),
            const Icon(Icons.wifi, size: 18, color: barColor),
            const SizedBox(width: 6),
            // батарея 100%
            Container(
              width: 24,
              height: 11,
              decoration: BoxDecoration(
                border: Border.all(color: barColor, width: 1),
                borderRadius: BorderRadius.circular(3),
              ),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: 1.0,
                child: Container(
                  margin: const EdgeInsets.all(2),
                  color: barColor,
                ),
              ),
            ),
            Container(
              width: 2,
              height: 5,
              margin: const EdgeInsets.only(left: 1),
              color: barColor,
            ),
          ],
        ),
      ],
    );
  }
}

// ---------- ЭКРАН ----------
class CourseDetailsScreen extends StatelessWidget {
  const CourseDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF304FFE);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const StatusBar(),
              const SizedBox(height: 28),

              // ---------- Заголовок ----------
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // кнопка Назад
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: blue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0x5A6CEA14).withOpacity(0.08),
                          blurRadius: 50,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.arrow_back_ios_new,
                      color: blue,
                      size: 18,
                    ),
                  ),
                  const Text(
                    '3D Design Basic',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF09101D),
                    ),
                  ),
                  const SizedBox(width: 44),
                ],
              ),

              const SizedBox(height: 24),

              // ---------- ОБЛОЖКА КУРСА ----------
              const CourseCoverSection(),

              const SizedBox(height: 24),

              // ---------- Описание ----------
              const Text(
                'In this course you will learn how to build a space to a 3-dimensional product. There are 24 premium learning videos for you.',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF000000),
                ),
              ),

              const SizedBox(height: 24),

              // ---------- Заголовок уроков ----------
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    '24 Lessons (20 hours)',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF2C3A4B),
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'See All',
                      style: TextStyle(
                        color: Color(0xFF304FFE),
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // ---------- ОДНА КАРТОЧКА УРОКА ----------
              Container(
                width: double.infinity,
                height: 92,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: const Color(0xFFF4F6F9)),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0x5A6CEA14).withOpacity(0.08),
                      blurRadius: 50,
                    ),
                  ],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    // картинка
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: const DecorationImage(
                          image: AssetImage('assets/lesson.jpg'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    // текст
                    const Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Introduction to 3D',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF09101D),
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            '20 mins',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF394452),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // иконка галочки: белый круг с синей обводкой и синяя галочка
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: Color(0xFF304FFE), width: 2),
                      ),
                      child: const Icon(
                        Icons.check,
                        color: Color(0xFF304FFE),
                        size: 16,
                      ),
                    ),
                  ],
                ),
              ),


              const SizedBox(height: 32),

              // ---------- Кнопка Enroll ----------
              Container(
                width: double.infinity,
                height: 55,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(32),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF304FFE), Color(0xFF6D5FFD)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const Center(
                  child: Text(
                    'Enroll - \$24.99',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------- ОБЛОЖКА КУРСА ----------
class CourseCoverSection extends StatelessWidget {
  const CourseCoverSection({super.key});

  @override
  Widget build(BuildContext context) {
    const blueStart = Color(0xFF304FFE);
    const blueEnd = Color(0xFF6D5FFD);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ---- КАРТИНКА КУРСА ----
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            'assets/curs.jpg',
            width: double.infinity,
            height: 200,
            fit: BoxFit.cover,
          ),
        ),

        const SizedBox(height: 16),

        // ---- РЯД элементов ----
        Row(
          children: [
            // ---- участники ----
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              decoration: BoxDecoration(
                color: blueStart.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Container(
                    width: 18,
                    height: 18,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: blueStart,
                    ),
                    child: const Icon(
                      Icons.group,
                      color: Colors.white,
                      size: 12,
                    ),
                  ),
                  const SizedBox(width: 6),
                  ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: [blueStart, blueEnd],
                    ).createShader(bounds),
                    child: const Text(
                      '4.569',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),

            // ---- рейтинг ----
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              decoration: BoxDecoration(
                color: blueStart.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  // звезда (левая половина синяя, правая белая)
                  CustomPaint(
                    size: const Size(16, 16),
                    painter: HalfStarPainter(),
                  ),
                  const SizedBox(width: 6),
                  ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: [blueStart, blueEnd],
                    ).createShader(bounds),
                    child: const Text(
                      '4.9',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),

            // ---- Best Seller ----
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [blueStart, blueEnd],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.all(Radius.circular(100)),
              ),
              child: const Text(
                'Best Seller',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // ---- Заголовок ----
        const Text(
          '3D Design Basic',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: Color(0xFF09101D),
          ),
        ),
      ],
    );
  }
}

// ---------- КАСТОМНЫЙ ПЕЙНТЕР ДЛЯ ПОЛУЦВЕТНОЙ ЗВЕЗДЫ С ОБВОДКОЙ И СКРУГЛЁННЫМИ УГЛАМИ ----------
class HalfStarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const blue = Color(0xFF304FFE);

    final paintBlue = Paint()..color = blue;
    final paintWhite = Paint()..color = Colors.white;
    final paintStroke = Paint()
      ..color = blue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 0.3);

    Path starPath = Path();
    double R = size.width / 2;
    double r = R / 2.5;
    double cx = size.width / 2;
    double cy = size.height / 2;

    for (int i = 0; i < 5; i++) {
      double outerX = cx + R * math.cos((math.pi / 2) + (i * 2 * math.pi / 5));
      double outerY = cy - R * math.sin((math.pi / 2) + (i * 2 * math.pi / 5));
      double innerX = cx + r * math.cos((math.pi / 2) + (i * 2 * math.pi / 5) + math.pi / 5);
      double innerY = cy - r * math.sin((math.pi / 2) + (i * 2 * math.pi / 5) + math.pi / 5);
      if (i == 0) {
        starPath.moveTo(outerX, outerY);
      } else {
        starPath.lineTo(outerX, outerY);
      }
      starPath.lineTo(innerX, innerY);
    }
    starPath.close();

    // левая половина — синяя
    canvas.save();
    canvas.clipRect(Rect.fromLTWH(0, 0, size.width / 2, size.height));
    canvas.drawPath(starPath, paintBlue);
    canvas.restore();

    // правая половина — белая
    canvas.save();
    canvas.clipRect(Rect.fromLTWH(size.width / 2, 0, size.width / 2, size.height));
    canvas.drawPath(starPath, paintWhite);
    canvas.restore();

    // обводка синего цвета со скруглёнными углами
    canvas.drawPath(starPath, paintStroke);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
