import 'package:flutter/material.dart';
import 'package:hire_us/core/theme/app_colors.dart';
import 'package:hire_us/core/widgets/app_alert.dart';
import 'package:hire_us/features/onboarding/presentation/widgets/onboarding_widgets.dart';
import 'package:lottie/lottie.dart';

class IndividualHomeScreen extends StatefulWidget {
  const IndividualHomeScreen({super.key});

  @override
  State<IndividualHomeScreen> createState() => _IndividualHomeScreenState();
}

class _IndividualHomeScreenState extends State<IndividualHomeScreen> {
  static const Color blue = AppColors.primary;
  static const Color green = AppColors.success;
  static const Color orange = AppColors.accent;
  static const Color redAccent = AppColors.error;

  bool isActive = true;
  bool showRequest = true;
  bool isAccepted = false;

  int selectedCategory = -1;
  int currentNavIndex = 0;

  static const List<_CategoryItem> _categories = [
    _CategoryItem(
      label: 'Plumber',
      icon: Icons.plumbing_rounded,
      iconColor: Color(0xFF2E6DB4),
      bgColor: Color(0xFFE8F1FB),
    ),
    _CategoryItem(
      label: 'Electrician',
      icon: Icons.electrical_services_rounded,
      iconColor: Color(0xFFF58220),
      bgColor: Color(0xFFFFF1E6),
    ),
    _CategoryItem(
      label: 'Carpenter',
      icon: Icons.carpenter_rounded,
      iconColor: Color(0xFF7C3AED),
      bgColor: Color(0xFFF1EBFF),
    ),
    _CategoryItem(
      label: 'Mason',
      icon: Icons.construction_rounded,
      iconColor: Color(0xFF20C461),
      bgColor: Color(0xFFE7F8EE),
    ),
  ];

  void _updateRequest(bool accepted) {
    setState(() {
      showRequest = false;
      isAccepted = accepted;
    });
    
    AppAlert.success(context, accepted ? 'Job accepted' : 'Job declined');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  const SizedBox(height: 18),
                  _buildGreeting(),
                  const SizedBox(height: 14),
                  _buildBanner(),
                  const SizedBox(height: 14),
                  _buildStatistics(),
                  const SizedBox(height: 20),
                  _sectionTitle('Job Categories'),
                  const SizedBox(height: 12),
                  _buildCategories(),
                  const SizedBox(height: 20),
                  _sectionTitle('New Job Requests'),
                  const SizedBox(height: 12),
                  if (showRequest)
                    _buildJobRequest()
                  else
                    _buildEmptyRequestCard(),
                  const SizedBox(height: 20),
                  _sectionTitle(isAccepted ? 'Ongoing Jobs' : 'Ongoing Job'),
                  const SizedBox(height: 12),
                  _buildOngoingJob(
                    title: 'AC Switchboard Fix',
                    location: 'Paranawaththa, Alawwa',
                    price: 'LKR 8,500',
                    status: 'Pending',
                  ),
                  if (isAccepted) ...[
                    const SizedBox(height: 12),
                    _buildOngoingJob(
                      title: 'House Wiring Repair',
                      location: 'Paranawaththa, Alawwa',
                      price: 'Awaiting quote',
                      status: 'Accepted',
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  // COMMON CARD DECORATION
  BoxDecoration _cardDecoration(
      Color shadowColor, {
        double radius = 17,
      }) {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(
        color: const Color(0xFFE6E6E6),
        width: 0.8,
      ),
      boxShadow: [
        BoxShadow(
          color: shadowColor.withValues(alpha: 0.35),
          blurRadius: 1.5,
          spreadRadius: 1,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

  // HEADER SECTION
  Widget _buildHeader() {
    return Row(
      children: [
        const SizedBox(
          width: 112,
          height: 38,
          child: FittedBox(
            fit: BoxFit.contain,
            alignment: Alignment.centerLeft,
            child: HireUsLogo(width: 112),
          ),
        ),
        const Spacer(),
        GestureDetector(
          onTap: () => setState(() => isActive = !isActive),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeInOut,
            width: 78,
            height: 28,
            padding: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: isActive ? green : const Color(0xFF9E9E9E),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                AnimatedAlign(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeInOut,
                  alignment:
                  isActive ? Alignment.centerLeft : Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: Text(
                      isActive ? 'Active' : 'Offline',
                      maxLines: 1,
                      style: const TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                AnimatedAlign(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeInOut,
                  alignment:
                  isActive ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x26000000),
                          blurRadius: 3,
                          offset: Offset(0, 1),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        GestureDetector(
          onTap: () => showDemoMessage(context, 'Notifications'),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  border: Border.all(
                    color: const Color(0xFFEEEEEE),
                    width: 0.8,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.red.withValues(alpha: 0.25),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.notifications_none_rounded,
                  color: Color(0xFFF45F65),
                  size: 21,
                ),
              ),
              Positioned(
                right: -4,
                top: -4,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF45F65),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.white, width: 1.2),
                  ),
                  child: const Text(
                    '12',
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      height: 1.0,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // GREETING SECTION
  Widget _buildGreeting() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          runSpacing: 4,
          children: [
            const Text(
              'Hello, HireUs',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1A1F36),
                height: 1.1,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
              decoration: BoxDecoration(
                color: const Color(0xFFD1F1D4),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.verified, color: green, size: 12),
                  SizedBox(width: 3),
                  Text(
                    'Verified User',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF2E6F40),
                      height: 1.0,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        const Text(
          'Individual Provider / Electrical',
          style: TextStyle(
            fontSize: 12,
            color: Color(0xFF7D8590),
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  // BANNER SECTION
  Widget _buildBanner() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: AspectRatio(
        aspectRatio: 284 / 81,
        child: Image.asset(
          'assets/images/banner.jpeg',
          width: double.infinity,
          fit: BoxFit.cover,
          filterQuality: FilterQuality.high,
          errorBuilder: (context, error, stackTrace) => Container(
            color: const Color(0xFFE8F1FB),
            alignment: Alignment.center,
            child: const Icon(
              Icons.image_not_supported_outlined,
              color: blue,
              size: 28,
            ),
          ),
        ),
      ),
    );
  }

  // STATISTICS SECTION
  Widget _buildStatistics() {
    return Row(
      children: [
        Expanded(
          child: _statisticsCard(
            value: '4.9',
            label: 'Rating',
            shadowColor: orange,
            onTap: () => showDemoMessage(context, 'Ratings'),
            icon: _buildLottieIcon(
              'assets/animations/Star rating.json',
              fallbackIcon: Icons.star_rounded,
              fallbackColor: orange,
              scale: 1.65,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _statisticsCard(
            value: '42',
            label: 'Completed',
            shadowColor: green,
            onTap: () => showDemoMessage(context, 'Job History'),
            icon: _buildLottieIcon(
              'assets/animations/Briefcase.json',
              fallbackIcon: Icons.work_rounded,
              fallbackColor: green,
              scale: 1.8, // Briefcase JSON එක අනුව අවශ්‍ය නම් adjust කරන්න
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _statisticsCard(
            value: 'LKR 45.5K',
            label: 'Wallet',
            shadowColor: redAccent,
            onTap: () => showDemoMessage(context, 'Earnings & Wallet'),
            icon: _buildLottieIcon(
              'assets/animations/Making Money.json',
              fallbackIcon: Icons.account_balance_wallet_rounded,
              fallbackColor: orange,
              scale: 1.25,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLottieIcon(
      String path, {
        required IconData fallbackIcon,
        required Color fallbackColor,
        double boxHeight = 52,
        double scale = 1.0,
      }) {
    return SizedBox(
      height: boxHeight,
      width: double.infinity,
      child: Transform.scale(
        scale: scale,
        child: Lottie.asset(
          path,
          fit: BoxFit.contain,
          animate: true,
          repeat: true,
          errorBuilder: (context, error, stackTrace) => Icon(
            fallbackIcon,
            color: fallbackColor,
            size: 30,
          ),
        ),
      ),
    );
  }

  Widget _statisticsCard({
    required String value,
    required String label,
    required Color shadowColor,
    required Widget icon,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: _cardDecoration(shadowColor),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  icon,
                  const SizedBox(height: 6),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      value,
                      maxLines: 1,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1A1F36),
                      ),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: Color(0xFF7D8590),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // SECTION TITLE
  Widget _sectionTitle(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 15.5,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1A1F36),
          ),
        ),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => showDemoMessage(context, title),
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
            child: Text(
              'See All',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: blue,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // JOB CATEGORIES
  Widget _buildCategories() {
    return Row(
      children: List.generate(_categories.length, (index) {
        final item = _categories[index];
        final selected = selectedCategory == index;

        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              right: index == _categories.length - 1 ? 0 : 10,
            ),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              decoration: BoxDecoration(
                color: selected ? const Color(0xFFE8F8ED) : Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: selected ? green : const Color(0xFFE4E4E4),
                  width: selected ? 1.2 : 0.8,
                ),
                boxShadow: [
                  BoxShadow(
                    color: (selected ? green : Colors.black)
                        .withValues(alpha: selected ? 0.2 : 0.08),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(15),
                  onTap: () {
                    setState(() {
                      selectedCategory = selected ? -1 : index;
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 10,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Admin Panel එකෙන් dynamic SVG එද්දී මේ Icon වෙනුවට SvgPicture.string/network දාන්න
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: selected ? Colors.white : item.bgColor,
                          ),
                          child: Icon(
                            item.icon,
                            size: 19,
                            color: selected ? green : item.iconColor,
                          ),
                        ),
                        const SizedBox(height: 6),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            item.label,
                            maxLines: 1,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: selected
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                              color: selected
                                  ? const Color(0xFF1D7E44)
                                  : const Color(0xFF1A1F36),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  // NEW JOB REQUEST SECTION
  Widget _buildJobRequest() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: _cardDecoration(blue),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEAF2FA),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        'Electrician',
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w600,
                          color: blue,
                          height: 1.0,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'House Wiring Repair',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1A1F36),
                      ),
                    ),
                    const SizedBox(height: 4),
                    _buildLocation('Paranawaththa, Alawwa'),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                height: 48,
                width: 56,
                child: Lottie.asset(
                  'assets/animations/Payments.json',
                  fit: BoxFit.contain,
                  animate: true,
                  repeat: true,
                  errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.credit_card_rounded,
                    color: blue,
                    size: 32,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _requestButton('Decline', false),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _requestButton('Accept', true),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyRequestCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 16),
      decoration: _cardDecoration(Colors.grey),
      child: const Column(
        children: [
          Icon(
            Icons.inbox_outlined,
            color: Color(0xFF9AA3AF),
            size: 26,
          ),
          SizedBox(height: 6),
          Text(
            'No new job requests',
            style: TextStyle(
              fontSize: 12.5,
              color: Color(0xFF7D8590),
            ),
          ),
        ],
      ),
    );
  }

  Widget _requestButton(String text, bool accepted) {
    return Material(
      color: accepted ? green : const Color(0xFFFDECEC),
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () => _updateRequest(accepted),
        child: SizedBox(
          height: 36,
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: accepted ? Colors.white : const Color(0xFFC62828),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // LOCATION
  Widget _buildLocation(String location) {
    return Row(
      children: [
        const Icon(
          Icons.location_on_outlined,
          color: Color(0xFF8C959F),
          size: 13,
        ),
        const SizedBox(width: 3),
        Flexible(
          child: Text(
            location,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11.5,
              color: Color(0xFF7D8590),
            ),
          ),
        ),
      ],
    );
  }

  // ONGOING JOB SECTION
  Widget _buildOngoingJob({
    required String title,
    required String location,
    required String price,
    required String status,
  }) {
    final isAcceptedStatus = status == 'Accepted';
    final accentColor = isAcceptedStatus ? green : orange;
    final badgeBg = isAcceptedStatus
        ? const Color(0xFFD9F7E4)
        : const Color(0xFFFCDDBF);
    final badgeText = isAcceptedStatus
        ? const Color(0xFF1D7E44)
        : const Color(0xFFB86624);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: _cardDecoration(accentColor),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A1F36),
                  ),
                ),
                const SizedBox(height: 4),
                _buildLocation(location),
              ],
            ),
          ),
          const SizedBox(width: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 92, maxWidth: 116),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: badgeBg,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    status,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: badgeText,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    price,
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: isAcceptedStatus ? 13 : 16,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF1A1F36),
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
  Widget _buildBottomNavigation() {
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

    return Center(
      heightFactor: 1,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: CustomPaint(
          foregroundPainter: _NavigationBorderPainter(
            color: AppColors.primary,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(22),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 10,
                  offset: const Offset(0, -3),
                ),
              ],
            ),
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                child: Row(
                  children: List.generate(labels.length, (index) {
                    final selected = index == currentNavIndex;

                    return Expanded(
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(25),
                          onTap: () {
                            if (index == 0) {
                              setState(() => currentNavIndex = 0);
                            } else {

                              AppAlert.warning(context, '${labels[index]} is not connected yet');
                            }
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            decoration: BoxDecoration(
                              color: selected
                                  ? const Color(0xFFE9F1FC)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  icons[index],
                                  color: selected
                                      ? blue
                                      : const Color(0xFF4B5563),
                                  size: 22,
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  labels[index],
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: selected
                                        ? FontWeight.w600
                                        : FontWeight.w500,
                                    color: selected
                                        ? blue
                                        : const Color(0xFF4B5563),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryItem {
  final String label;
  final IconData icon;
  final Color iconColor;
  final Color bgColor;

  const _CategoryItem({
    required this.label,
    required this.icon,
    required this.iconColor,
    required this.bgColor,
  });
}

// BOTTOM NAVIGATION CURVED TOP BLUE BORDER
class _NavigationBorderPainter extends CustomPainter {
  final Color color;

  const _NavigationBorderPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    const radius = 22.0;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    final path = Path()
      ..moveTo(0.5, radius)
      ..arcToPoint(
        const Offset(radius, 0.5),
        radius: const Radius.circular(radius),
      )
      ..lineTo(size.width - radius, 0.5)
      ..arcToPoint(
        Offset(size.width - 0.5, radius),
        radius: const Radius.circular(radius),
      );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _NavigationBorderPainter oldDelegate) =>
      oldDelegate.color != color;
}