import '../../../../core/shared/shared.dart';
import '../../../home/presentation/pages/home_page.dart';
import '../../../cart/presentation/pages/cart_page.dart';
import '../../../categories/presentation/pages/categories_page.dart';
import '../../../chat/presentation/pages/chat_page.dart';
import '../../../settings/presentation/pages/settings_page.dart';
import '../bloc/navigation_bloc.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      const HomePage(),
      const CartPage(),
      const CategoriesPage(),
      const ChatPage(),
      const SettingsPage(),
    ];

    return BlocBuilder<NavigationBloc, NavigationState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.black,
          body: Stack(
            children: [
              // Display active page
              Positioned.fill(
                child: IndexedStack(
                  index: state.index,
                  children: pages,
                ),
              ),
              // Custom Bottom Navigation Bar
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: _buildBottomNavigationBar(context, state),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBottomNavigationBar(BuildContext context, NavigationState state) {
    final bottomPadding = MediaQuery.paddingOf(context).bottom;
    
    return Container(
      height: 76 + bottomPadding,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFF0D0D0F),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      child: CustomPaint(
        painter: BottomBarBorderPainter(),
        child: Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 12,
            bottom: bottomPadding > 0 ? bottomPadding : 12,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                context: context,
                tab: NavigationTab.home,
                activeIcon: Icons.home_rounded,
                inactiveIcon: Icons.home_outlined,
                label: 'Home',
                currentState: state,
              ),
              _buildNavItem(
                context: context,
                tab: NavigationTab.cart,
                activeIcon: Icons.shopping_bag_rounded,
                inactiveIcon: Icons.shopping_bag_outlined,
                label: 'Cart',
                currentState: state,
              ),
              _buildNavItem(
                context: context,
                tab: NavigationTab.categories,
                activeIcon: Icons.grid_view_rounded,
                inactiveIcon: Icons.grid_view_outlined,
                label: 'Categories',
                currentState: state,
              ),
              _buildNavItem(
                context: context,
                tab: NavigationTab.chat,
                activeIcon: Icons.chat_bubble_rounded,
                inactiveIcon: Icons.chat_bubble_outline_rounded,
                label: 'Chat',
                currentState: state,
              ),
              _buildNavItem(
                context: context,
                tab: NavigationTab.settings,
                activeIcon: Icons.settings_rounded,
                inactiveIcon: Icons.settings_outlined,
                label: 'Settings',
                currentState: state,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required BuildContext context,
    required NavigationTab tab,
    required IconData activeIcon,
    required IconData inactiveIcon,
    required String label,
    required NavigationState currentState,
  }) {
    final isActive = currentState.currentTab == tab;
    final color = isActive ? Colors.white : Colors.white38;

    return GestureDetector(
      onTap: () {
        context.read<NavigationBloc>().add(TabChanged(tab));
      },
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 68,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              child: Icon(
                isActive ? activeIcon : inactiveIcon,
                color: color,
                size: 24,
              ),
            ),
            const SizedBox(height: 6),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: TextStyle(
                color: color,
                fontSize: 11,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                fontFamily: 'Inter',
              ),
              child: Text(label),
            ),
          ],
        ),
      ),
    );
  }
}

class BottomBarBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const radius = 24.0;
    
    // We paint a stroke matching the top edge of the navigation container
    final paint = Paint()
      ..shader = const LinearGradient(
        colors: [
          Colors.transparent,
          Colors.white12,
          Colors.white38,
          Colors.white12,
          Colors.transparent,
        ],
        stops: [0.0, 0.2, 0.5, 0.8, 1.0],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    final path = Path();
    path.moveTo(0, 40); // start a bit down the left edge
    path.lineTo(0, radius);
    path.arcToPoint(
      const Offset(radius, 0),
      radius: const Radius.circular(radius),
      clockwise: true,
    );
    path.lineTo(size.width - radius, 0);
    path.arcToPoint(
      Offset(size.width, radius),
      radius: const Radius.circular(radius),
      clockwise: true,
    );
    path.lineTo(size.width, 40); // end a bit down the right edge

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
