import 'dart:async';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class BackendMonitor {
  static final ValueNotifier<bool> isOnline = ValueNotifier(true);
  static Timer? _timer;
  
  static const String _pingUrl = 'http://10.195.119.72:9090/api/ping';

  static void start() {
    if (_timer != null) return;
    
    _ping();
    
    _timer = Timer.periodic(const Duration(seconds: 2), (_) => _ping());
  }

  static void stop() {
    _timer?.cancel();
    _timer = null;
  }

  static Future<void> _ping() async {
    try {
      final response = await http.get(Uri.parse(_pingUrl)).timeout(const Duration(milliseconds: 1500));
      if (response.statusCode == 200) {
        if (!isOnline.value) isOnline.value = true;
      } else {
        if (isOnline.value) isOnline.value = false;
      }
    } catch (_) {
      if (isOnline.value) isOnline.value = false;
    }
  }
}

class BackendAwareBody extends StatelessWidget {
  final Widget child;
  const BackendAwareBody({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: BackendMonitor.isOnline,
      builder: (context, isOnline, _) {
        if (!isOnline) {
          return const Center(
            child: Text('Lost connection to the server.',
                style: TextStyle(color: Colors.grey)),
          );
        }
        return child;
      },
    );
  }
}
