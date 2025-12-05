import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class BookAvailableDatePage extends StatefulWidget {
  final String priceText;
  final String initialRangeText;

  const BookAvailableDatePage({
    super.key,
    required this.priceText,
    required this.initialRangeText,
  });

  @override
  State<BookAvailableDatePage> createState() => _BookAvailableDatePageState();
}

class _BookAvailableDatePageState extends State<BookAvailableDatePage> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _rangeStart;
  DateTime? _rangeEnd;
  RangeSelectionMode _rangeSelectionMode = RangeSelectionMode.toggledOff;

  @override
  void initState() {
    super.initState();
    _rangeStart = DateTime.now();
    _rangeEnd = DateTime.now().add(const Duration(days: 1));
    _rangeSelectionMode = RangeSelectionMode.toggledOn;
  }

  BoxDecoration glassDecoration() {
    return BoxDecoration(
      gradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF0F1528),
          Color(0xFF101A36),
          Color(0xFF12264E),
          Color(0xFF153566),
          Color(0xFF1C4E93),
          Color(0xFF2E6DE8),
        ],
      ),
      borderRadius: BorderRadius.circular(22),
      border: Border.all(color: Colors.white12),
    );
  }

  Widget headerBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: () => Navigator.pop(context),
            child: const Row(children: [
              Icon(Icons.arrow_back_ios_new, size: 18, color: Colors.white),
              SizedBox(width: 6),
              Text("Back", style: TextStyle(color: Colors.white, fontSize: 14)),
            ]),
          ),
          InkWell(
            onTap: () {
              setState(() {
                _rangeStart = null;
                _rangeEnd = null;
                _rangeSelectionMode = RangeSelectionMode.toggledOff;
              });
            },
            child: const Text(
              "Cancel date",
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget weekDayRow() {
    final days = ["SUN", "MON", "TUE", "WED", "THU", "FRI", "SAT"];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22.0, vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: days
            .map((d) => Text(
          d,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ))
            .toList(),
      ),
    );
  }

  Widget dayBuilder(BuildContext context, DateTime day, DateTime focusedDay) {
    final bool isWithinRange = (_rangeStart != null &&
        _rangeEnd != null &&
        day.isAfter(_rangeStart!.subtract(const Duration(days: 1))) &&
        day.isBefore(_rangeEnd!.add(const Duration(days: 1))));

    final bool isStart = isSameDay(day, _rangeStart);
    final bool isEnd = isSameDay(day, _rangeEnd);

    if (day.month != _focusedDay.month) return const SizedBox.shrink();

    if (isStart || isEnd) {
      return Container(
        alignment: Alignment.center,
        width: 40,
        height: 40,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF3AA0FF), Color(0xFF7B66FF)],
          ),
          shape: BoxShape.circle,
        ),
        child: Text("${day.day}",
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold)),
      );
    }

    if (isWithinRange) {
      return Container(
        alignment: Alignment.center,
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.08),
          borderRadius: BorderRadius.circular(10),
        ),
        child:
        Text("${day.day}", style: const TextStyle(color: Colors.white70)),
      );
    }

    return SizedBox(
      width: 36,
      height: 36,
      child: Center(
        child:
        Text("${day.day}", style: const TextStyle(color: Colors.white70)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0E1220),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: -100,
              right: -40,
              child: Container(
                width: 320,
                height: 320,
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFF3E5BFF).withOpacity(0.32),
                      const Color(0xFF1C56C5).withOpacity(0.1),
                      Colors.transparent,
                    ],
                    radius: 0.85,
                  ),
                ),
              ),
            ),

            Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        headerBar(),
                        const SizedBox(height: 8),

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 18.0),
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text("2-night stay",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold)),
                                const SizedBox(height: 4),
                                Text(
                                  _rangeStart != null && _rangeEnd != null
                                      ? "${_rangeStart!.weekdayShort}, ${_rangeStart!.monthShort} ${_rangeStart!.day}  -  "
                                      "${_rangeEnd!.weekdayShort}, ${_rangeEnd!.monthShort} ${_rangeEnd!.day}"
                                      : widget.initialRangeText,
                                  style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500),
                                ),
                              ]),
                        ),

                        const SizedBox(height: 16),

                        weekDayRow(),
                        const SizedBox(height: 6),

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 18.0),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(22),
                            child: BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: glassDecoration(),
                                child: Column(
                                  children: [
                                    /// ⭐ MONTH TEXT ONLY ⭐
                                    Text(
                                      "${_focusedDay.monthShort} ${_focusedDay.year}",
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    const SizedBox(height: 14),

                                    TableCalendar(
                                      headerVisible: false,
                                      daysOfWeekVisible: false,
                                      firstDay: DateTime.utc(2020, 1, 1),
                                      lastDay: DateTime.utc(2030, 12, 31),
                                      focusedDay: _focusedDay,
                                      calendarFormat: CalendarFormat.month,
                                      selectedDayPredicate: (day) =>
                                      isSameDay(day, _rangeStart) ||
                                          isSameDay(day, _rangeEnd),
                                      rangeStartDay: _rangeStart,
                                      rangeEndDay: _rangeEnd,
                                      rangeSelectionMode:
                                      _rangeSelectionMode,
                                      calendarStyle: const CalendarStyle(
                                          outsideDaysVisible: false),
                                      onDaySelected:
                                          (selectedDay, focusedDay) {
                                        setState(() {
                                          _focusedDay = focusedDay;
                                          if (_rangeStart == null ||
                                              _rangeEnd != null) {
                                            _rangeStart = selectedDay;
                                            _rangeEnd = null;
                                            _rangeSelectionMode =
                                                RangeSelectionMode.toggledOn;
                                          } else {
                                            if (selectedDay
                                                .isAfter(_rangeStart!)) {
                                              _rangeEnd = selectedDay;
                                            } else {
                                              _rangeEnd = _rangeStart;
                                              _rangeStart = selectedDay;
                                            }
                                          }
                                        });
                                      },
                                      onRangeSelected:
                                          (start, end, focusedDay) {
                                        setState(() {
                                          _rangeStart = start;
                                          _rangeEnd = end;
                                          _focusedDay = focusedDay;
                                        });
                                      },
                                      calendarBuilders: CalendarBuilders(
                                        defaultBuilder: dayBuilder,
                                        todayBuilder: (ctx, day, _) =>
                                            Container(
                                              alignment: Alignment.center,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                border: Border.all(
                                                    color: Colors.white12),
                                              ),
                                              child: Text("${day.day}",
                                                  style: const TextStyle(
                                                      color: Colors.white70)),
                                            ),
                                      ),
                                    ),

                                    const SizedBox(height: 14),

                                    /// ⭐⭐ BOTTOM-CENTER ARROWS ⭐⭐
                                    Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.center,
                                      children: [
                                        InkWell(
                                          onTap: () => setState(() {
                                            _focusedDay = DateTime(
                                                _focusedDay.year,
                                                _focusedDay.month - 1,
                                                1);
                                          }),
                                          child: const Icon(
                                            Icons.chevron_left,
                                            color: Colors.white,
                                            size: 28,
                                          ),
                                        ),
                                        const SizedBox(width: 40),
                                        InkWell(
                                          onTap: () => setState(() {
                                            _focusedDay = DateTime(
                                                _focusedDay.year,
                                                _focusedDay.month + 1,
                                                1);
                                          }),
                                          child: const Icon(
                                            Icons.chevron_right,
                                            color: Colors.white,
                                            size: 28,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 120),
                      ],
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

extension DateTimeExtension on DateTime {
  String get monthShort {
    const short = [
      '',
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return short[month];
  }

  String get weekdayShort {
    const days = [
      'Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'
    ];
    return days[weekday % 7];
  }
}
