import 'package:flutter/material.dart';
import '../config/theme/app_colors.dart';
import '../core/constants/ui_constants.dart';
import '../features/schedule/presentation/pages/schedule_tab.dart';
import '../features/teams/presentation/pages/my_games_tab.dart';
import '../features/statistics/presentation/pages/statistics_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              expandedHeight: UIConstants.appBarExpandedHeight,
              floating: false,
              pinned: true,
              backgroundColor: AppColors.cardBackground,
              elevation: innerBoxIsScrolled
                  ? UIConstants.elevationMedium
                  : UIConstants.elevationNone,
              shadowColor: AppColors.shadow,
              forceElevated: innerBoxIsScrolled,
              leading: Container(
                margin: UIConstants.paddingSmall,
                decoration: BoxDecoration(
                  color: innerBoxIsScrolled
                      ? Colors.transparent
                      : AppColors.overlay,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: Icon(
                    Icons.arrow_back,
                    color: innerBoxIsScrolled
                        ? AppColors.primaryBlue
                        : AppColors.textWhite,
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
              actions: [
                Container(
                  margin: UIConstants.paddingSmall,
                  decoration: BoxDecoration(
                    color: innerBoxIsScrolled
                        ? Colors.transparent
                        : AppColors.overlay,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: Icon(
                      Icons.search,
                      color: innerBoxIsScrolled
                          ? AppColors.primaryBlue
                          : AppColors.textWhite,
                    ),
                    onPressed: () {},
                  ),
                ),
              ],
              centerTitle: true,
              title: AnimatedOpacity(
                opacity: innerBoxIsScrolled ? UIConstants.opacityFull : 0.0,
                duration: UIConstants.animationDurationShort,
                child: const Text(
                  'ICC T20 Men\'s',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: UIConstants.appBarCollapsedTitleFontSize,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              flexibleSpace: FlexibleSpaceBar(
                centerTitle: false,
                titlePadding: const EdgeInsets.only(bottom: 72, left: 16),
                title: AnimatedOpacity(
                  opacity: innerBoxIsScrolled ? 0.0 : UIConstants.opacityFull,
                  duration: UIConstants.animationDurationShort,
                  child: const Text(
                    'ICC T20 Men\'s',
                    style: TextStyle(
                      color: AppColors.textWhite,
                      fontSize: UIConstants.appBarExpandedTitleFontSize,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      'assets/images/header.webp',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          decoration: const BoxDecoration(
                            gradient: AppColors.headerGradient,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              // This is the key part - the bottom widget overlaps the FlexibleSpace
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(UIConstants.tabBarHeight),
                child: Container(
                  decoration: const BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(UIConstants.borderRadiusXLarge),
                      topRight: Radius.circular(UIConstants.borderRadiusXLarge),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(UIConstants.borderRadiusXLarge),
                      topRight: Radius.circular(UIConstants.borderRadiusXLarge),
                    ),
                    child: Container(
                      margin: EdgeInsets.all(UIConstants.tabBarPadding),
                      decoration: BoxDecoration(
                        color: AppColors.tabBackground,
                        borderRadius: BorderRadius.circular(
                          UIConstants.borderRadiusLarge,
                        ),
                      ),
                      child: TabBar(
                        controller: _tabController,
                        indicator: BoxDecoration(
                          color: AppColors.tabSelected,
                          borderRadius: BorderRadius.circular(
                            UIConstants.borderRadiusLarge,
                          ),
                        ),
                        labelColor: AppColors.textWhite,
                        unselectedLabelColor: AppColors.tabUnselected,
                        labelStyle: const TextStyle(
                          fontSize: UIConstants.tabFontSize,
                          fontWeight: FontWeight.w600,
                        ),
                        unselectedLabelStyle: const TextStyle(
                          fontSize: UIConstants.tabFontSize,
                          fontWeight: FontWeight.w500,
                        ),
                        indicatorSize: TabBarIndicatorSize.tab,
                        dividerColor: Colors.transparent,
                        tabs: const [
                          Tab(text: 'Schedule'),
                          Tab(text: 'My games'),
                          Tab(text: 'Statistics'),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ];
        },
        body: TabBarView(
          controller: _tabController,
          children: const [
            ScheduleTabNew(),
            MyGamesTabNew(),
            StatisticsTabNew(),
          ],
        ),
      ),
    );
  }
}
