import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/constants/app_constants.dart';
import 'data/providers/search_provider.dart';
import 'data/providers/theme_provider.dart';
import 'presentation/home/home_screen.dart';

class AuraDockApp extends ConsumerWidget {
  const AuraDockApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeData = ref.watch(themeDataProvider);

    return Focus(
      autofocus: true,
      child: MaterialApp(
        title: AppConstants.appName,
        debugShowCheckedModeBanner: false,
        theme: themeData.copyWith(
          scaffoldBackgroundColor: Colors.transparent,
          splashFactory: NoSplash.splashFactory,
          highlightColor: Colors.transparent,
          hoverColor: Colors.transparent,
        ),
        builder: (context, child) {
          return _KeyboardHandler(child: child!);
        },
        home: const HomeScreen(),
      ),
    );
  }
}

class _KeyboardHandler extends ConsumerStatefulWidget {
  final Widget child;

  const _KeyboardHandler({required this.child});

  @override
  ConsumerState<_KeyboardHandler> createState() => _KeyboardHandlerState();
}

class _KeyboardHandlerState extends ConsumerState<_KeyboardHandler> {
  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.requestFocus();
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      focusNode: _focusNode,
      autofocus: true,
      onKeyEvent: (node, event) {
        if (event is KeyDownEvent) {
          if (HardwareKeyboard.instance.isControlPressed &&
              event.logicalKey == LogicalKeyboardKey.space) {
            final isOpen = ref.read(isSearchOpenProvider);
            ref.read(isSearchOpenProvider.notifier).state = !isOpen;
            return KeyEventResult.handled;
          }
          if (event.logicalKey == LogicalKeyboardKey.escape) {
            if (ref.read(isSearchOpenProvider)) {
              ref.read(isSearchOpenProvider.notifier).state = false;
              return KeyEventResult.handled;
            }
            if (ref.read(isAiPanelOpenProvider)) {
              ref.read(isAiPanelOpenProvider.notifier).state = false;
              return KeyEventResult.handled;
            }
          }
        }
        return KeyEventResult.ignored;
      },
      child: widget.child,
    );
  }
}
