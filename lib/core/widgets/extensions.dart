import 'package:flutter/cupertino.dart';

extension WidgetToSliver on Widget {
  Widget toSliver() => SliverToBoxAdapter(child: this);
}
