import 'package:flutter/material.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../core/constants/ui_constants.dart';

class DateSelector extends StatefulWidget {
  final DateTime? selectedDate;
  final Function(DateTime)? onDateSelected;
  final List<DateTime>? eventDates; // Dates that have events (for green dot)

  const DateSelector({
    Key? key,
    this.selectedDate,
    this.onDateSelected,
    this.eventDates,
  }) : super(key: key);

  @override
  State<DateSelector> createState() => _DateSelectorState();
}

class _DateSelectorState extends State<DateSelector> {
  late DateTime selectedDate;
  late ScrollController scrollController;

  @override
  void initState() {
    super.initState();
    selectedDate = widget.selectedDate ?? DateTime.now();
    scrollController = ScrollController();

    // Auto-scroll to selected date after build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToSelectedDate();
    });
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  void _scrollToSelectedDate() {
    // Calculate the position to scroll to center the selected date
    final index = _getDateList().indexWhere(
      (date) =>
          date.day == selectedDate.day &&
          date.month == selectedDate.month &&
          date.year == selectedDate.year,
    );

    if (index != -1 && scrollController.hasClients) {
      final double itemWidth = 84.0; // 76 width + 8 margin
      final double screenWidth = MediaQuery.of(context).size.width;
      final double targetScroll =
          (index * itemWidth) - (screenWidth / 2) + (itemWidth / 2);

      scrollController.animateTo(
        targetScroll.clamp(0.0, scrollController.position.maxScrollExtent),
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  List<DateTime> _getDateList() {
    // Generate dates for current month and next month
    final now = DateTime.now();
    final startDate = DateTime(now.year, now.month, 1);
    final endDate = DateTime(
      now.month == 12 ? now.year + 1 : now.year,
      now.month == 12 ? 2 : now.month + 1,
      0,
    ); // Last day of next month

    List<DateTime> dates = [];
    for (int i = 0; i <= endDate.difference(startDate).inDays; i++) {
      dates.add(startDate.add(Duration(days: i)));
    }
    return dates;
  }

  String _getMonthName(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return months[month - 1];
  }

  @override
  Widget build(BuildContext context) {
    final dates = _getDateList();

    return Container(
      height: 100,
      color: AppColors.background,
      child: ListView.builder(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        itemCount: dates.length,
        itemBuilder: (context, index) {
          final date = dates[index];
          final isSelected =
              date.day == selectedDate.day &&
              date.month == selectedDate.month &&
              date.year == selectedDate.year;

          final hasEvent =
              widget.eventDates?.any(
                (eventDate) =>
                    eventDate.day == date.day &&
                    eventDate.month == date.month &&
                    eventDate.year == date.year,
              ) ??
              false;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedDate = date;
              });
              widget.onDateSelected?.call(date);
            },
            child: Container(
              width: 76,
              height: 76,
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primaryBlue
                    : AppColors.cardBackground,
                borderRadius: BorderRadius.circular(
                  UIConstants.borderRadiusXLarge,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.shadow,
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  // Main content
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          '${date.day}',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: isSelected
                                ? AppColors.textWhite
                                : AppColors.textPrimary,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _getMonthName(date.month),
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w400,
                            color: isSelected
                                ? AppColors.textWhite.withOpacity(0.9)
                                : AppColors.textSecondary,
                            height: 1.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Green dot indicator for events
                  if (hasEvent)
                    Positioned(
                      top: 2,
                      right: 2,
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: AppColors.success,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isSelected
                                ? AppColors.textWhite
                                : Colors.transparent,
                            width: 1.5,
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
    );
  }
}
