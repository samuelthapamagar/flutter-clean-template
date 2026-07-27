import 'package:cached_network_image_ce/cached_network_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_clean_template/core/utils/app_imports.dart';
import 'package:flutter_clean_template/features/home/presentation/screens/home_screen.dart';

// class NavVarItem {
//   static const String home = 'HOME';
//   static const String market = 'MARKET';
//   static const String trade = 'TRADE';
//   static const String inbox = 'INBOX';
//   static const String you = 'YOU';
// }

@lazySingleton
class NavBarCubit extends Cubit<int> {
  NavBarCubit() : super(0);

  List<Widget> tabs = [
    HomeScreen(),
    HomeScreen(),
    HomeScreen(),
    HomeScreen(),
    HomeScreen(),
  ];

  List<BottomNavigationBarItem> nabBarItems = [
    BottomNavigationBarItem(
      activeIcon: Image.asset(
        'assets/icons/dashboard_home.png',
        scale: 3,
        color: AppColors.primaryDark,
      ),
      icon: Image.asset(
        'assets/icons/dashboard_home.png',
        color: Color(0xff829792),
        scale: 3,
      ),
      label: 'Home',
    ),
    //watchlist
    BottomNavigationBarItem(
      activeIcon: Image.asset(
        'assets/icons/visibility.png',
        scale: 3,
        color: AppColors.primaryDark,
      ),
      icon: Image.asset(
        'assets/icons/visibility.png',
        color: Color(0xff829792),
        scale: 3,
      ),
      label: 'Watchlist',
    ),
    BottomNavigationBarItem(
      activeIcon: Image.asset(
        'assets/icons/dashboard_market.png',
        scale: 3,
        color: AppColors.primaryDark,
      ),
      icon: Image.asset(
        'assets/icons/dashboard_market.png',
        color: Color(0xff829792),
        scale: 3,
      ),
      label: 'Market',
    ),
    BottomNavigationBarItem(
      activeIcon: Image.asset(
        'assets/icons/dashboard_statements.png',
        scale: 3,
        color: AppColors.primaryDark,
      ),
      icon: Image.asset(
        'assets/icons/dashboard_statements.png',
        color: Color(0xff829792),
        scale: 3,
      ),
      label: 'Statements',
    ),
    BottomNavigationBarItem(
      activeIcon: ClipRRect(
        borderRadius: BorderRadiusGeometry.circular(10000),
        child: CachedNetworkImage(
          height: 24,
          width: 24,
          imageUrl: '',
          errorBuilder: (_, _, _) => Image.asset(
            'assets/icons/dashboard_profile.png',
            color: AppColors.primaryDark,
            scale: 3,
          ),
        ),
      ),
      icon: ClipRRect(
        borderRadius: BorderRadiusGeometry.circular(10000),
        child: CachedNetworkImage(
          height: 24,
          width: 24,
          imageUrl: '',
          errorBuilder: (_, _, _) => Image.asset(
            'assets/icons/dashboard_profile.png',
            color: Color(0xff829792),
            scale: 3,
          ),
        ),
      ),
      label: 'Profile',
    ),
  ];

  void changeTab(int tab) async {
    if (tab < tabs.length) {
      emit(tab);
    } else {
      Log.error('Tab does not exists');
    }
  }

  void reset() {
    emit(0);
  }
}
