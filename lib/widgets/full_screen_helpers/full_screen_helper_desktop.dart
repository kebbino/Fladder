import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:window_manager/window_manager.dart';

import 'package:fladder/providers/arguments_provider.dart';
import 'package:fladder/widgets/full_screen_helpers/full_screen_wrapper.dart';

class FullScreenHelper implements FullScreenWrapper {
  FullScreenHelper._();
  static final FullScreenHelper _instance = FullScreenHelper._();
  factory FullScreenHelper.instantiate() => _instance;

  bool _isExitingFullScreen = false;
  Timer? _exitFallbackTimer;

  void _clearExitingState() {
    _isExitingFullScreen = false;
    _exitFallbackTimer?.cancel();
    _exitFallbackTimer = null;
  }

  @override
  void onFullScreenEntered() {
    _clearExitingState();
  }

  @override
  void onFullScreenLeft() {
    _clearExitingState();
  }

  @override
  Future<bool> closeFullScreen(WidgetRef ref) async {
    if (ref.read(argumentsStateProvider.select((value) => value.htpcMode))) return false;
    if (_isExitingFullScreen) return true;
    final isFullScreen = await windowManager.isFullScreen();
    if (isFullScreen) {
      _isExitingFullScreen = true;
      _exitFallbackTimer?.cancel();
      _exitFallbackTimer = Timer(const Duration(milliseconds: 1500), _clearExitingState);
      await windowManager.setFullScreen(false);
      return true;
    }
    return false;
  }

  @override
  Future<void> toggleFullScreen(WidgetRef ref) async {
    if (ref.read(argumentsStateProvider.select((value) => value.htpcMode))) return;
    final isFullScreen = await windowManager.isFullScreen();

    if (isFullScreen) {
      await closeFullScreen(ref);
    } else {
      _clearExitingState();
      await windowManager.setFullScreen(true);
    }
  }
}
