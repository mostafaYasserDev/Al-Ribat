import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:local_auth/local_auth.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/errors/error_reporter.dart';
import 'package:al_ribat/core/security/app_security.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/features/settings/presentation/widgets/settings_ui_components.dart';

part 'app_lock_wrapper_state.dart';
part 'app_lock_wrapper_auth.dart';
part 'app_lock_wrapper_view.dart';

class AppLockWrapper extends ConsumerStatefulWidget {
  const AppLockWrapper({super.key, required this.child});
  final Widget child;

  @override
  ConsumerState<AppLockWrapper> createState() => _AppLockWrapperState();
}
