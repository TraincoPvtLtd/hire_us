
import 'package:flutter/material.dart';
import 'package:hire_us/features/onboarding/presentation/widgets/onboarding_widgets.dart';
import 'package:lottie/lottie.dart';

class IndividualHomeScreen extends StatefulWidget {
  const IndividualHomeScreen({super.key});

  @override
  State<IndividualHomeScreen> createState() =>
      _IndividualHomeScreenState();
}

class _IndividualHomeScreenState
    extends State<IndividualHomeScreen> {
  static const blue = Color(0xFF3678B3);
  static const green = Color(0xFF20C461);
  static const orange = Color(0xFFF5A04A);
  static const designWidth = 284.0;

  bool isActive = true;
  bool showRequest = true;
  bool isAccepted = false;

  int selectedCategory = -1;

  final categories = [
    'Plumber',
    'Electrician',
    'Carpenter',
    'Mason',
  ];

  void updateRequest(bool accepted) {
    setState(() {
      showRequest = false;
      isAccepted = accepted;
    });

    showDemoMessage(
      context,
      accepted ? 'Job accepted' : 'Job declined',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 420,
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final scale =
                    constraints.maxWidth / 314.0;

                return MediaQuery(
                  data: MediaQuery.of(context).copyWith(
                    textScaler:
                    const TextScaler.linear(1.0),
                  ),
                  child: DefaultTextStyle.merge(
                    style: const TextStyle(
                      fontWeight: FontWeight.w400,
                      height: 1.1,
                    ),
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: LayoutBuilder(
                            builder:
                                (context, bodyConstraints) {
                              final baseHeight =
                              isAccepted ? 701.0 : 632.0;

                              final minHeight =
                                  baseHeight * scale;

                              final contentHeight =
                              bodyConstraints.maxHeight >
                                  minHeight
                                  ? bodyConstraints.maxHeight
                                  : minHeight;

                              return SingleChildScrollView(
                                physics:
                                const BouncingScrollPhysics(),
                                child: SizedBox(
                                  width: constraints.maxWidth,
                                  height: contentHeight,
                                  child: FittedBox(
                                    fit: BoxFit.fill,
                                    child: SizedBox(
                                      width: 314,
                                      height: baseHeight,
                                      child: Padding(
                                        padding:
                                        const EdgeInsets.fromLTRB(
                                          15, 7, 15, 10,
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          children: [
                                            buildHeader(),

                                            const SizedBox(height: 17),

                                            buildGreeting(),

                                            const SizedBox(height: 10),

                                            buildBanner(),

                                            const SizedBox(height: 6),

                                            buildStatistics(),

                                            const SizedBox(height: 12),

                                            sectionTitle('Job Categories'),

                                            const SizedBox(height: 16),

                                            buildCategories(),

                                            const SizedBox(height: 14),

                                            sectionTitle('New Job Requests'),

                                            const SizedBox(height: 13),

                                            if (showRequest)
                                              buildJobRequest()
                                            else
                                              const SizedBox(
                                                height: 83,
                                                child: Center(
                                                  child: Text(
                                                    'No new job requests',
                                                    style: TextStyle(
                                                      fontSize: 11,
                                                      color: Colors.grey,
                                                    ),
                                                  ),
                                                ),
                                              ),

                                            const SizedBox(height: 14),

                                            sectionTitle('Ongoing Job'),

                                            const SizedBox(height: 11),

                                            buildOngoingJob(
                                              'Ac Switchboard Fix',
                                              'LKR 8,500',
                                              'Pending',
                                            ),

                                            if (isAccepted) ...[
                                              const SizedBox(height: 10),

                                              buildOngoingJob(
                                                'House Wiring Repair',
                                                'Awaiting quote',
                                                'Accepted',
                                              ),
                                            ],
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),

                        SizedBox(
                          width: constraints.maxWidth,
                          height: 61 * scale,
                          child: FittedBox(
                            fit: BoxFit.fill,
                            child: SizedBox(
                              width: 314,
                              height: 61,
                              child: Padding(
                                padding:
                                const EdgeInsets.fromLTRB(
                                  15, 3, 15, 4,
                                ),
                                child: buildBottomNavigation(),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  // HEADER SECTION

  Widget buildHeader() {
    return SizedBox(
      height: 34,
      child: Row(
        children: [
          const SizedBox(width: 6),

          const SizedBox(
            width: 91,
            height: 32,
            child: FittedBox(
              fit: BoxFit.contain,
              child: HireUsLogo(width: 91),
            ),
          ),

          const Spacer(),

          GestureDetector(
            onTap: () {
              setState(() {
                isActive = !isActive;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(
                milliseconds: 200,
              ),
              width: 57,
              height: 18,
              padding: const EdgeInsets.symmetric(
                horizontal: 4,
              ),
              decoration: BoxDecoration(
                color: isActive ? green : Colors.grey,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    isActive ? 'Active' : 'Offline',
                    style: const TextStyle(
                      fontSize: 8,
                      color: Colors.white,
                    ),
                  ),

                  const CircleAvatar(
                    radius: 7,
                    backgroundColor: Colors.white,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(width: 12),

          GestureDetector(
            onTap: () {
              showDemoMessage(
                context,
                'Notifications',
              );
            },
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 25,
                  height: 25,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.red.withOpacity(.32),
                        blurRadius: 5,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.notifications_none_rounded,
                    color: Color(0xFFF45F65),
                    size: 19,
                  ),
                ),

                const Positioned(
                  right: -4,
                  top: -5,
                  child: Text(
                    '12',
                    style: TextStyle(
                      fontSize: 7,
                      color: Colors.redAccent,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 5),
        ],
      ),
    );
  }

  // GREETING SECTION

  Widget buildGreeting() {
    return SizedBox(
      height: 32,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'Hello, HireUs',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  height: 1.0,
                ),
              ),

              const SizedBox(width: 9),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 3,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFD1F1D4),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.verified,
                      color: green,
                      size: 8,
                    ),

                    SizedBox(width: 2),

                    Text(
                      'Verified User',
                      style: TextStyle(
                        fontSize: 6.5,
                        height: 1.0,
                        color: Color(0xFF408456),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 4),

          const Text(
            'Individual Provider / Electrical',
            style: TextStyle(
              fontSize: 9,
              height: 1.0,
              color: Color(0xFF909090),
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  // BANNER SECTION

  Widget buildBanner() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.asset(
        'assets/images/banner.jpeg',
        width: double.infinity,
        height: 81,
        fit: BoxFit.fill,
        filterQuality: FilterQuality.high,
      ),
    );
  }

  // COMMON CARD DECORATION

  BoxDecoration cardDecoration(
      Color color, {
        double radius = 17,
      }) {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(
        color: const Color(0xFFE4E4E4),
        width: .8,
      ),
      boxShadow: [
        BoxShadow(
          color: color.withOpacity(.55),
          blurRadius: 4,
          offset: const Offset(0, 3),
        ),
      ],
    );
  }

  // STATISTICS SECTION

  Widget buildStatistics() {
    return Row(
      children: [
        Expanded(
          child: statisticsCard(
            '4.9',
            'Rating',
            orange,
            Lottie.asset(
              'assets/animations/Star rating.json',
              width: 150,
              height: 150,
              fit: BoxFit.contain,
              animate: true,
              repeat: true,
            ),
          ),
        ),

        const SizedBox(width: 17),

        Expanded(
          child: statisticsCard(
            '42',
            'Completed',
            green,
            Lottie.asset(
              'assets/animations/Briefcase.json',
              width: 150,
              height: 150,
              fit: BoxFit.contain,
              animate: true,
              repeat: true,
            ),
          ),
        ),

        const SizedBox(width: 17),

        Expanded(
          child: statisticsCard(
            'LKR 45.5K',
            'Wallet',
            const Color(0xFFF2555B),
            Lottie.asset(
              'assets/animations/Making Money.json',
              width: 150,
              height: 150,
              fit: BoxFit.contain,
              animate: true,
              repeat: true,
            ),
          ),
        ),
      ],
    );
  }


  Widget statisticsCard(
      String value,
      String label,
      Color color,
      Widget Icon,
      ) {
    return Container(
      height: 90,
      decoration: cardDecoration(color),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 50,
            child: Center(child: Icon),
          ),

          const SizedBox(height: 2),

          Text(
            value,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 2),

          Text(
            label,
            style: const TextStyle(
              fontSize: 9,
              color: Color(0xFF999999),
            ),
          ),
        ],
      ),
    );
  }

  // SECTION TITLE

  Widget sectionTitle(String title) {
    return SizedBox(
      height: 15,
      child: Row(
        mainAxisAlignment:
        MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
              height: 1.0,
            ),
          ),

          GestureDetector(
            onTap: () {
              showDemoMessage(context, title);
            },
            child: const Text(
              'See All',
              style: TextStyle(
                fontSize: 9,
                color: blue,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // JOB CATEGORIES

  Widget buildCategories() {
    return Row(
      children: List.generate(
        categories.length,
            (index) {
          final selected =
              selectedCategory == index;

          return Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                right: index == categories.length - 1
                    ? 0
                    : 11,
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(15),
                onTap: () {
                  setState(() {
                    selectedCategory = index;
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(
                    milliseconds: 180,
                  ),
                  height: 58,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selected
                        ? const Color(0xFFE8F8ED)
                        : Colors.white,
                    borderRadius:
                    BorderRadius.circular(15),
                    border: Border.all(
                      color: selected
                          ? green
                          : const Color(0xFFE0E0E0),
                      width: .8,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(.18),
                        blurRadius: 3,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Text(
                    categories[index],
                    style: TextStyle(
                      fontSize: 10.5,
                      color: selected
                          ? green
                          : Colors.black87,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // NEW JOB REQUEST SECTION

  Widget buildJobRequest() {
    return Container(
      height: 83,
      padding: const EdgeInsets.fromLTRB(
        7, 5, 7, 6,
      ),
      decoration: cardDecoration(blue),
      child: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment:
                    MainAxisAlignment.center,
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding:
                        const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEAF2FA),
                          borderRadius:
                          BorderRadius.circular(9),
                        ),
                        child: const Text(
                          'Electrician',
                          style: TextStyle(
                            fontSize: 8,
                            height: 1.0,
                            color: blue,
                          ),
                        ),
                      ),

                      const SizedBox(height: 3),

                      const Text(
                        'House Wiring Repair',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          height: 1.1,
                        ),
                      ),

                      const SizedBox(height: 2),

                      buildLocation(),
                    ],
                  ),
                ),

                SizedBox(
                  height: 40,
                  width: 46,
                  child: Lottie.asset(
                    'assets/animations/Payments.json',
                    fit: BoxFit.contain,
                    animate: true,
                    repeat: true,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 4),

          Row(
            children: [
              Expanded(
                child: requestButton(
                  'Decline',
                  false,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: requestButton(
                  'Accept',
                  true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ACCEPT AND DECLINE BUTTONS

  Widget requestButton(
      String text,
      bool accepted,
      ) {
    return Material(
      color: accepted
          ? green
          : const Color(0xFFF9D0D2),
      borderRadius: BorderRadius.circular(6),
      child: InkWell(
        borderRadius: BorderRadius.circular(6),
        onTap: () => updateRequest(accepted),
        child: SizedBox(
          height: 20,
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 9,
                color: accepted
                    ? Colors.white
                    : const Color(0xFFDA7777),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // LOCATION

  Widget buildLocation() {
    return const Row(
      children: [
        Icon(
          Icons.location_on_outlined,
          color: Color(0xFF999999),
          size: 9,
        ),

        SizedBox(width: 2),

        Flexible(
          child: Text(
            'Paranawaththa, Alawwa',
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 8,
              height: 1.0,
              color: Color(0xFF999999),
            ),
          ),
        ),
      ],
    );
  }

  // ONGOING JOB SECTION

  Widget buildOngoingJob(
      String title,
      String price,
      String status,
      ) {
    return Container(
      height: 59,
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 7,
      ),
      decoration: cardDecoration(orange),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment:
              MainAxisAlignment.center,
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                  ),
                ),

                const SizedBox(height: 2),

                buildLocation(),
              ],
            ),
          ),

          const SizedBox(width: 7),

          SizedBox(
            width: 89,
            child: Column(
              mainAxisAlignment:
              MainAxisAlignment.center,
              children: [
                Container(
                  width: double.infinity,
                  padding:
                  const EdgeInsets.symmetric(
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFCDDBF),
                    borderRadius:
                    BorderRadius.circular(10),
                  ),
                  child: Text(
                    status,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 7,
                      color: Color(0xFFD98D53),
                    ),
                  ),
                ),

                const SizedBox(height: 4),

                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    price,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w500,
                      height: 1.1,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // FIXED BOTTOM NAVIGATION BAR

  Widget buildBottomNavigation() {
    const icons = [
      Icons.home_rounded,
      Icons.business_center_rounded,
      Icons.account_balance_wallet_rounded,
      Icons.person_rounded,
    ];

    const labels = [
      'Home',
      'Jobs',
      'Earnings',
      'Profile',
    ];

    return CustomPaint(
      painter: _NavigationBorderPainter(),
      child: Container(
        height: 54,
        padding: const EdgeInsets.only(
          top: 4,
          bottom: 4,
        ),
        child: Row(
          children: List.generate(
            labels.length,
                (index) {
              final selected = index == 0;

              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    if (index != 0) {
                      showDemoMessage(
                        context,
                        '${labels[index]} is not connected yet',
                      );
                    }
                  },
                  child: Container(
                    height: 43,
                    margin:
                    const EdgeInsets.symmetric(
                      horizontal: 7,
                    ),
                    decoration: BoxDecoration(
                      color: selected
                          ? const Color(0xFFE9F1FC)
                          : Colors.white,
                      borderRadius:
                      BorderRadius.circular(16),
                    ),
                    child: Column(
                      mainAxisAlignment:
                      MainAxisAlignment.center,
                      children: [
                        Icon(
                          icons[index],
                          color: selected
                              ? blue
                              : Colors.black,
                          size: 18,
                        ),

                        const SizedBox(height: 2),

                        Text(
                          labels[index],
                          style: TextStyle(
                            fontSize: 10,
                            color: selected
                                ? blue
                                : Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

// BOTTOM NAVIGATION CURVED BLUE BORDER

class _NavigationBorderPainter
    extends CustomPainter {
  @override
  void paint(
      Canvas canvas,
      Size size,
      ) {
    final paint = Paint()
      ..color = const Color(0xFF3678B3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = .85;

    final path = Path()
      ..moveTo(.5, 17)
      ..quadraticBezierTo(.5, .5, 17, .5)
      ..lineTo(size.width - 17, .5)
      ..quadraticBezierTo(
        size.width - .5,
        .5,
        size.width - .5,
        17,
      );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(
      covariant _NavigationBorderPainter oldDelegate,
      ) =>
      false;
}
