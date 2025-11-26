import 'package:flutter/material.dart';
import '../../core/utils/responsive_utils.dart';

/// A responsive wrapper that provides proper constraints and padding for web layouts
class ResponsiveWrapper extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final bool centerContent;
  final double? maxWidth;

  const ResponsiveWrapper({
    super.key,
    required this.child,
    this.padding,
    this.centerContent = true,
    this.maxWidth,
  });

  @override
  Widget build(BuildContext context) {
    final responsivePadding = padding ?? ResponsiveUtils.getResponsivePadding(context);
    final maxContentWidth = maxWidth ?? ResponsiveUtils.getMaxContentWidth(context);
    final isDesktop = ResponsiveUtils.isDesktopLayout(context);

    if (centerContent && isDesktop) {
      return Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxContentWidth),
          child: Padding(
            padding: responsivePadding,
            child: child,
          ),
        ),
      );
    }

    return Padding(
      padding: responsivePadding,
      child: child,
    );
  }
}

/// Responsive grid that adapts columns based on screen size
class ResponsiveGrid extends StatelessWidget {
  final List<Widget> children;
  final double spacing;
  final double runSpacing;
  final double childAspectRatio;
  final int? maxColumns;

  const ResponsiveGrid({
    super.key,
    required this.children,
    this.spacing = 16.0,
    this.runSpacing = 16.0,
    this.childAspectRatio = 1.0,
    this.maxColumns,
  });

  @override
  Widget build(BuildContext context) {
    final columns = _getColumns(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: spacing,
            mainAxisSpacing: runSpacing,
            childAspectRatio: childAspectRatio,
          ),
          itemCount: children.length,
          itemBuilder: (context, index) => children[index],
        );
      },
    );
  }

  int _getColumns(BuildContext context) {
    if (maxColumns != null) {
      final screenColumns = ResponsiveUtils.getResponsiveColumns(context);
      return screenColumns > maxColumns! ? maxColumns! : screenColumns;
    }
    return ResponsiveUtils.getResponsiveColumns(context);
  }
}

/// Responsive row that stacks on mobile and shows in a row on desktop
class ResponsiveRow extends StatelessWidget {
  final List<Widget> children;
  final double spacing;
  final MainAxisAlignment mainAxisAlignment;
  final CrossAxisAlignment crossAxisAlignment;

  const ResponsiveRow({
    super.key,
    required this.children,
    this.spacing = 16.0,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveUtils.isDesktopLayout(context);

    if (isDesktop) {
      return Row(
        mainAxisAlignment: mainAxisAlignment,
        crossAxisAlignment: crossAxisAlignment,
        children: _buildChildrenWithSpacing(),
      );
    } else {
      return Column(
        mainAxisAlignment: mainAxisAlignment,
        crossAxisAlignment: crossAxisAlignment,
        children: _buildChildrenWithSpacing(),
      );
    }
  }

  List<Widget> _buildChildrenWithSpacing() {
    if (children.isEmpty) return [];
    if (children.length == 1) return children;

    final List<Widget> spaced = [children.first];
    for (int i = 1; i < children.length; i++) {
      spaced.add(SizedBox(width: spacing, height: spacing));
      spaced.add(children[i]);
    }
    return spaced;
  }
}

/// Helper to conditionally hide AppBar in desktop mode
class ConditionalAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget appBar;
  final bool show;

  const ConditionalAppBar({
    super.key,
    required this.appBar,
    this.show = true,
  });

  @override
  Widget build(BuildContext context) {
    if (!show) {
      return const SizedBox.shrink();
    }
    return appBar;
  }

  @override
  Size get preferredSize => show 
      ? (appBar as PreferredSizeWidget).preferredSize 
      : Size.zero;
}

