import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../widgets/dpad/dpad.dart';
import '../widgets/focus_item.dart';
import '../widgets/lists/vertical_list.dart';

class MoviesPage extends StatelessWidget {
  const MoviesPage({super.key});

  @override
  Widget build(context) {
    final controller = VerticalListController();

    return SizedBox(
      height: 200,
      child: HorizontalFocusList(
        children: [
          GlowItem(child: Text('1')),
          GlowItem(child: Text('2')),
          GlowItem(child: Text('2')),
          GlowItem(child: Text('2')),
          GlowItem(child: Text('2')),
          GlowItem(child: Text('2')),
        ],
      ),
    );

    return VerticalList(
      controller: controller,
      children: [
        SizedBox(
          height: 200,
          child: FocusScope(
            child: ListView(
              children: [
                GlowItem(child: Text('1')),
                GlowItem(child: Text('2')),
                GlowItem(child: Text('2')),
                GlowItem(child: Text('2')),
                GlowItem(child: Text('2')),
                GlowItem(child: Text('2')),
                GlowItem(child: Text('2')),
                GlowItem(child: Text('2')),
                GlowItem(child: Text('2')),
              ],
            ),
          ),
        ),

        SizedBox(
          height: 200,
          child: FocusScope(
            child: Row(
              spacing: 12.0,
              children: [
                GlowItem(child: Text('3')),
                GlowItem(child: Text('4')),
              ],
            ),
          ),
        ),
        SizedBox(
          height: 200,
          child: FocusScope(
            child: Row(
              spacing: 12.0,
              children: [
                GlowItem(child: Text('3')),
                GlowItem(child: Text('4')),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class HorizontalFocusList extends StatefulWidget {
  final List<Widget> children;
  final double itemSpacing;

  const HorizontalFocusList({
    super.key,
    required this.children,
    this.itemSpacing = 12.0,
  });

  @override
  State<HorizontalFocusList> createState() => _HorizontalFocusListState();
}

class _HorizontalFocusListState extends State<HorizontalFocusList> {
  final scrollController = ScrollController();
  final List<GlobalKey> itemKeys = [];

  int focusedIndex = 0;
  bool isScrolling = false;

  @override
  void initState() {
    super.initState();
    itemKeys.addAll(List.generate(widget.children.length, (_) => GlobalKey()));
  }

  // ------------------------------------------------
  // Auto-scroll so focused item is always visible
  // ------------------------------------------------
  Future<void> scrollToIndex(int index) async {
    isScrolling = true;

    final key = itemKeys[index];
    final contextItem = key.currentContext;

    if (contextItem == null) return;

    final box = contextItem.findRenderObject() as RenderBox;

    // позиция элемента относительно экрана
    final pos = box.localToGlobal(Offset.zero);

    final dx = pos.dx;

    // элемент должен быть в позиции x=0
    final targetOffset = scrollController.offset + dx - 12.0;

    await scrollController.animateTo(
      targetOffset,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
    );

    isScrolling = false;
  }

  // ------------------------------------------------
  // Move focus logic
  // ------------------------------------------------
  void moveRight() {
    if (isScrolling || focusedIndex >= widget.children.length - 1) return;
    setState(() => focusedIndex++);
    scrollToIndex(focusedIndex);
  }

  void moveLeft() {
    if (isScrolling || focusedIndex <= 0) return;
    setState(() => focusedIndex--);
    scrollToIndex(focusedIndex);
  }

  // ------------------------------------------------
  // TV-style focus key handler (no losing focus!)
  // ------------------------------------------------
  KeyEventResult handleKey(FocusNode node, KeyEvent event) {
    // if (event is! KeyDownEvent) return KeyEventResult.handled;

    if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
      moveRight();
      return KeyEventResult.handled;
    }

    if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
      moveLeft();
      return KeyEventResult.handled;
    }

    return KeyEventResult.ignored;
  }

  @override
  Widget build(context) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      controller: scrollController,
      scrollDirection: Axis.horizontal,
      itemCount: widget.children.length,
      separatorBuilder: (_, __) => SizedBox(width: widget.itemSpacing),
      itemBuilder: (context, i) {
        return Dpad(
          key: itemKeys[i],
          onLeft: () {
            moveLeft();
          },
          onRight: () {
            moveRight();
          },
          child: AnimatedScale(
            scale: focusedIndex == i ? 1.1 : 1.0,
            duration: Duration(milliseconds: 140),
            child: AnimatedContainer(
              duration: Duration(milliseconds: 140),
              decoration: BoxDecoration(
                border: Border.all(
                  color: focusedIndex == i ? Colors.red : Colors.blue,
                  width: 3,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: widget.children[i],
            ),
          ),
        );
        return SizedBox(
          key: itemKeys[i],
          child: Focus(
            autofocus: i == 0,
            child: AnimatedScale(
              scale: focusedIndex == i ? 1.1 : 1.0,
              duration: Duration(milliseconds: 140),
              child: AnimatedContainer(
                duration: Duration(milliseconds: 140),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: focusedIndex == i ? Colors.red : Colors.blue,
                    width: 3,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: widget.children[i],
              ),
            ),
          ),
        );
      },
    );
  }
}
