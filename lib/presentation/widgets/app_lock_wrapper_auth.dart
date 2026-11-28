part of 'app_lock_wrapper.dart';

mixin _AppLockWrapperAuth on _AppLockWrapperAuthBase {
  void _checkLock() async {
    final hasPin = AppSecurity.hasPinSet();
    try {
      _canCheckBiometrics =
          await auth.canCheckBiometrics || await auth.isDeviceSupported();
    } catch (_) {
      _canCheckBiometrics = false;
    }

    if (hasPin) {
      final settings =
          ref.read(settingsProvider).valueOrNull ?? AppSettings.defaults;
      final remaining = AppSecurity.getRemainingLockoutSeconds();
      setState(() {
        _isLocked = true;
      });
      if (remaining > 0) {
        _startCooldown(remaining);
      } else if (_canCheckBiometrics && settings.biometricLockEnabled) {
        _authenticateBiometric();
      }
    }
  }

  Future<void> _authenticateBiometric() async {
    if (_isAuthenticating) return;
    _isAuthenticating = true;
    try {
      final authenticated = await auth.authenticate(
        localizedReason: 'قم بالتحقق لفتح تطبيق الرباط',
        biometricOnly: true,
        persistAcrossBackgrounding: true,
      );
      if (authenticated && mounted) {
        HapticFeedback.mediumImpact();
        setState(() {
          _isLocked = false;
          _pinInput = '';
          _errorText = null;
        });
      }
    } catch (e) {
      reportError('AppLock biometric auth', e);
    } finally {
      _lastPausedTime = null;
      _isAuthenticating = false;
    }
  }

  void _appendDigit(String digit) {
    if (_cooldownSeconds > 0 || _pinInput.length >= 4) return;
    HapticFeedback.lightImpact();
    setState(() {
      _errorText = null;
      _pinInput += digit;
    });
    if (_pinInput.length == 4) {
      Future.delayed(const Duration(milliseconds: 90), () {
        if (mounted && _pinInput.length == 4) {
          _verifyPin();
        }
      });
    }
  }

  void _backspace() {
    if (_cooldownSeconds > 0 || _pinInput.isEmpty) return;
    HapticFeedback.selectionClick();
    setState(() {
      _pinInput = _pinInput.substring(0, _pinInput.length - 1);
    });
  }

  Future<void> _verifyPin() async {
    if (_cooldownSeconds > 0) return;
    if (AppSecurity.verifyPin(_pinInput)) {
      await AppSecurity.resetFailedAttempts();
      HapticFeedback.mediumImpact();
      if (!mounted) return;
      setState(() {
        _isLocked = false;
        _pinInput = '';
        _errorText = null;
      });
      _lastPausedTime = null;
    } else {
      HapticFeedback.heavyImpact();
      _shakeController.forward(from: 0);
      final lockoutSec = await AppSecurity.recordFailedAttempt();
      if (!mounted) return;
      if (lockoutSec > 0) {
        _startCooldown(lockoutSec);
      } else {
        setState(() {
          _pinInput = '';
          _errorText = 'رمز المرور غير صحيح';
        });
      }
    }
  }

  void _startCooldown(int seconds) {
    _cooldownTimer?.cancel();
    setState(() {
      _pinInput = '';
      _cooldownSeconds = seconds;
      _errorText = 'محاولات كثيرة، انتظر $_cooldownSeconds ثانية';
    });
    _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {
        _cooldownSeconds--;
        if (_cooldownSeconds <= 0) {
          timer.cancel();
          _errorText = null;
        } else {
          _errorText = 'محاولات كثيرة، انتظر $_cooldownSeconds ثانية';
        }
      });
    });
  }
}
