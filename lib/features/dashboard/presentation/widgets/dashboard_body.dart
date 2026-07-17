import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_clean_template/core/constants/app_constants.dart';
import 'package:flutter_clean_template/core/constants/app_icons.dart';
import 'package:flutter_clean_template/core/theme/app_colors.dart';
import 'package:flutter_clean_template/core/widgets/placeholder/app_bars.dart';
import 'package:flutter_clean_template/core/widgets/placeholder/app_scaffold.dart';
import 'package:flutter_clean_template/features/dashboard/domain/entities/app_bar_title.dart';
import 'package:flutter_clean_template/features/dashboard/presentation/cubits/app_bar_title_cubit.dart';
import 'package:flutter_clean_template/features/dashboard/presentation/cubits/nav_bar_cubit.dart';

class DashboardBody extends StatefulWidget {
  const DashboardBody({super.key});

  @override
  State<DashboardBody> createState() => _DashboardBodyState();
}

class _DashboardBodyState extends State<DashboardBody> {
  @override
  void initState() {
    super.initState();
    init();
  }

  void init() {
    if (context.mounted) {
      context.read<AppBarTitleCubit>().changeTitle(appBarTitles[0].title);
      context.read<NavBarCubit>().reset();
    }
  }

  @override
  void dispose() {
    if (context.mounted) {
      context.read<AppBarTitleCubit>().reset();
      context.read<NavBarCubit>().reset();
    }
    super.dispose();
  }

  void changeAppBarTitle(int tab) {
    context.read<AppBarTitleCubit>().changeTitle(appBarTitles[tab].title);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final navBarCubit = context.watch<NavBarCubit>();
    return AppScaffold(
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {
      //     context.read<WatchlistBloc>().add(GetWatchlistsEvent());
      //   },
      // ),

      //in the market screen the padding needs to be zero due to infinite stocks slider
      //in the home screen also
      padding: navBarCubit.state == 2 || navBarCubit.state == 0
          ? EdgeInsets.zero
          : null,
      appBar: PrimaryAppBar(
        titleText: context.watch<AppBarTitleCubit>().state,
        leading: Row(
          children: [
            AppConstants.scaffoldLeftPadding.horizontalSpace,
            Image.asset(AppIcons.appLogo, height: 22, width: 22),
          ],
        ),
        actions: [AppConstants.scaffoldRightPadding.horizontalSpace],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(kToolbarHeight),
          child: Divider(height: 0, color: Theme.of(context).dividerColor),
        ),
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Divider(height: 0, color: Theme.of(context).colorScheme.outline),
          BottomNavigationBar(
            selectedFontSize: 12,
            unselectedFontSize: 12,
            currentIndex: navBarCubit.state,
            selectedLabelStyle: textTheme.labelSmall?.copyWith(
              inherit: true,
              fontWeight: FontWeight.w500,
              color: AppColors.primaryDark,
            ),
            unselectedLabelStyle: textTheme.labelSmall?.copyWith(
              inherit: true,
              fontWeight: FontWeight.w500,
            ),
            onTap: (tab) {
              navBarCubit.changeTab(tab);
              changeAppBarTitle(tab);
            },
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            type: BottomNavigationBarType.fixed,
            items: navBarCubit.nabBarItems,
          ),
        ],
      ),
      body: IndexedStack(index: navBarCubit.state, children: navBarCubit.tabs),
    );
  }

  List<AppBarTitle> appBarTitles = [
    AppBarTitle(title: 'Portfolio', index: 0),
    AppBarTitle(title: 'Watchlist', index: 1),
    AppBarTitle(title: 'Market', index: 2),
    AppBarTitle(title: 'Statements', index: 3),
    AppBarTitle(title: 'Profile', index: 4),
  ];
}
