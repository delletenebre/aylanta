import 'package:flutter/material.dart';

import '../dpad/dpad.dart';

class VerticalListScope extends InheritedWidget {
  final VerticalListState state;

  const VerticalListScope({
    required this.state,
    required super.child,
    super.key,
  });

  @override
  bool updateShouldNotify(covariant VerticalListScope oldWidget) => false;

  static VerticalListState? of(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<VerticalListScope>()
        ?.state;
  }
}

class VerticalList extends StatefulWidget {
  final VerticalListController? controller;
  final List<Widget> children;

  const VerticalList({super.key, this.controller, required this.children});

  @override
  State<VerticalList> createState() => VerticalListState();

  static VerticalListState? of(BuildContext context) {
    return VerticalListScope.of(context);
  }
}

class VerticalListState extends State<VerticalList> {
  late final VerticalListController controller;
  final focusScopeNode = FocusScopeNode();

  @override
  void initState() {
    controller = widget.controller ?? VerticalListController();
    controller.focusScopeNode = focusScopeNode;
    controller.setItems(widget.children);
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void nextFocus() {
    focusScopeNode.nextFocus();
  }

  void previousFocus() {
    focusScopeNode.previousFocus();
  }

  @override
  void didUpdateWidget(covariant VerticalList oldWidget) {
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(context) {
    return FocusScope(
      node: focusScopeNode,
      child: Dpad(
        onUp: () {
          FocusScope.of(context).previousFocus();
        },
        onDown: () {
          FocusScope.of(context).nextFocus();
        },
        child: VerticalListScope(
          state: this,
          child: ListenableBuilder(
            listenable: controller,
            builder: (context, child) {
              return ListView.separated(
                itemCount: controller.itemsCount,
                itemBuilder: (context, index) {
                  return controller.items[index];
                },
                separatorBuilder: (context, index) => SizedBox(height: 12.0),
              );
            },
          ),
        ),
      ),
    );
  }
}

class VerticalListController extends ChangeNotifier {
  late final FocusScopeNode focusScopeNode;
  List<Widget> items = [];
  List<FocusNode> focusNodes = [];
  int get itemsCount => items.length;

  VerticalListController();

  void setItems(List<Widget> items) {
    this.items = items;

    /// создаём новые [FocusNode]
    focusNodes = List.generate(itemsCount, (index) => FocusNode());
  }

  void addRow(Widget widget) {
    int focusedNodeIndex = focusNodes.indexWhere(
      (focusNode) => focusNode.hasFocus,
    );

    notifyListeners();

    Future.microtask(() {
      if (focusedNodeIndex >= 1) {
        focusScopeNode.nextFocus();
      }
    });
  }

  @override
  void dispose() {
    focusScopeNode.dispose();
    for (final focusNode in focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }
}
