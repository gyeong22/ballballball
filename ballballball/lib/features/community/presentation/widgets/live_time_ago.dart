import 'dart:async';

import 'package:flutter/material.dart';

import '../utils/time_formatter.dart';

class LiveTimeAgo extends StatefulWidget {
  final DateTime createdAt;
  final bool isEdited;
  final TextStyle? style;

  const LiveTimeAgo({
    super.key,
    required this.createdAt,
    this.isEdited = false,
    this.style,
  });

  @override
  State<LiveTimeAgo> createState() => _LiveTimeAgoState();
}

class _LiveTimeAgoState extends State<LiveTimeAgo> {
  Timer? _timer;
  late String _timeAgo;

  @override
  void initState() {
    super.initState();
    _timeAgo = formatTimeAgo(widget.createdAt);
    _startTimer();
  }

  @override
  void didUpdateWidget(covariant LiveTimeAgo oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.createdAt != widget.createdAt) {
      _timeAgo = formatTimeAgo(widget.createdAt);
      _restartTimer();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    final duration = _calculateUpdateInterval();
    _timer = Timer(duration, _onTimerTick);
  }

  void _restartTimer() {
    _timer?.cancel();
    _startTimer();
  }

  void _onTimerTick() {
    if (!mounted) return;
    setState(() {
      _timeAgo = formatTimeAgo(widget.createdAt);
    });
    _startTimer();
  }

  Duration _calculateUpdateInterval() {
    final diff = DateTime.now().difference(widget.createdAt);
    if (diff.inMinutes < 1) {
      return const Duration(seconds: 10);
    }
    if (diff.inMinutes < 60) {
      return const Duration(minutes: 1);
    }
    if (diff.inHours < 24) {
      return const Duration(hours: 1);
    }
    return const Duration(hours: 24);
  }

  @override
  Widget build(BuildContext context) {
    final displayText = widget.isEdited ? '$_timeAgo (수정됨)' : _timeAgo;
    return Text(
      displayText,
      style: widget.style,
    );
  }
}
