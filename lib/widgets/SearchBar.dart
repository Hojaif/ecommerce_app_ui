import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class BeautifulSearchBar extends StatefulWidget {
  final String hintText;
  final Function(String)? onChanged;
  final Function(String)? onSubmitted;
  final Function()? onTap;
  final VoidCallback? onClear;
  final bool readOnly;
  final bool enabled;
  final TextEditingController? controller;
  final FocusNode? focusNode;

  // Styling properties
  final Color? backgroundColor;
  final Color? focusedBackgroundColor;
  final Color? iconColor;
  final Color? focusedIconColor;
  final Color? textColor;
  final Color? hintColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final double borderRadius;
  final double elevation;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool showClearButton;
  final Duration animationDuration;

  const BeautifulSearchBar({
    Key? key,
    this.hintText = 'Search...',
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.onClear,
    this.readOnly = false,
    this.enabled = true,
    this.controller,
    this.focusNode,
    this.backgroundColor,
    this.focusedBackgroundColor,
    this.iconColor,
    this.focusedIconColor,
    this.textColor,
    this.hintColor,
    this.borderColor,
    this.focusedBorderColor,
    this.borderRadius = 28.0,
    this.elevation = 0.0,
    this.margin,
    this.padding,
    this.textStyle,
    this.hintStyle,
    this.prefixIcon,
    this.suffixIcon,
    this.showClearButton = true,
    this.animationDuration = const Duration(milliseconds: 200),
  }) : super(key: key);

  @override
  State<BeautifulSearchBar> createState() => _BeautifulSearchBarState();
}

class _BeautifulSearchBarState extends State<BeautifulSearchBar>
    with SingleTickerProviderStateMixin {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  bool _isFocused = false;
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _focusNode = widget.focusNode ?? FocusNode();
    _hasText = _controller.text.isNotEmpty;

    _animationController = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.02).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _focusNode.addListener(_onFocusChange);
    _controller.addListener(_onTextChange);
  }

  @override
  void dispose() {
    if (widget.controller == null) _controller.dispose();
    if (widget.focusNode == null) _focusNode.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });

    if (_isFocused) {
      _animationController.forward();
      HapticFeedback.lightImpact();
    } else {
      _animationController.reverse();
    }
  }

  void _onTextChange() {
    final hasText = _controller.text.isNotEmpty;
    if (_hasText != hasText) {
      setState(() {
        _hasText = hasText;
      });
    }
  }

  void _clearText() {
    _controller.clear();
    widget.onClear?.call();
    widget.onChanged?.call('');
    HapticFeedback.lightImpact();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // Default colors based on theme
    final backgroundColor =
        widget.backgroundColor ??
        (theme.brightness == Brightness.dark
            ? Colors.grey[850]
            : const Color(0xFFF5F7FA));
    final focusedBackgroundColor =
        widget.focusedBackgroundColor ??
        (theme.brightness == Brightness.dark ? Colors.grey[800] : Colors.white);
    final iconColor = widget.iconColor ?? Colors.grey[500];
    final focusedIconColor = widget.focusedIconColor ?? colorScheme.primary;
    final textColor = widget.textColor ?? theme.textTheme.bodyLarge?.color;
    final hintColor = widget.hintColor ?? Colors.grey[500];
    final borderColor = widget.borderColor ?? Colors.transparent;
    final focusedBorderColor =
        widget.focusedBorderColor ?? colorScheme.primary.withOpacity(0.3);

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Container(
            margin:
                widget.margin ??
                const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: _isFocused ? focusedBackgroundColor : backgroundColor,
              borderRadius: BorderRadius.circular(widget.borderRadius),
              border: Border.all(
                color: _isFocused ? focusedBorderColor : borderColor,
                width: _isFocused ? 1.5 : 0.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(_isFocused ? 0.08 : 0.04),
                  blurRadius: _isFocused ? 16 : 8,
                  offset: Offset(0, _isFocused ? 8 : 4),
                  spreadRadius: _isFocused ? 1 : 0,
                ),
                if (_isFocused)
                  BoxShadow(
                    color: focusedBorderColor.withOpacity(0.2),
                    blurRadius: 24,
                    offset: const Offset(0, 4),
                    spreadRadius: -2,
                  ),
              ],
            ),
            child: TextField(
              controller: _controller,
              focusNode: _focusNode,
              readOnly: widget.readOnly,
              enabled: widget.enabled,
              onTap: widget.onTap,
              onChanged: widget.onChanged,
              onSubmitted: widget.onSubmitted,
              style:
                  widget.textStyle ??
                  TextStyle(
                    fontSize: 16,
                    color: textColor,
                    fontWeight: FontWeight.w400,
                    letterSpacing: 0.2,
                  ),
              decoration: InputDecoration(
                hintText: widget.hintText,
                hintStyle:
                    widget.hintStyle ??
                    TextStyle(
                      color: hintColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0.2,
                    ),
                prefixIcon:
                    widget.prefixIcon ??
                    _buildPrefixIcon(
                      _isFocused ? focusedIconColor! : iconColor!,
                    ),
                suffixIcon: _buildSuffixIcon(iconColor!, focusedIconColor!),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding:
                    widget.padding ??
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                filled: false,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPrefixIcon(Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      child: AnimatedSwitcher(
        duration: widget.animationDuration,
        child: Icon(
          Icons.search_rounded,
          color: color,
          size: 22,
          key: ValueKey(color),
        ),
      ),
    );
  }

  Widget? _buildSuffixIcon(Color iconColor, Color focusedIconColor) {
    if (!widget.showClearButton || !_hasText) {
      return widget.suffixIcon;
    }

    return AnimatedSwitcher(
      duration: widget.animationDuration,
      child: GestureDetector(
        onTap: _clearText,
        child: Container(
          padding: const EdgeInsets.all(12),
          child: Icon(
            Icons.close_rounded,
            color: _isFocused ? focusedIconColor : iconColor,
            size: 20,
          ),
        ),
      ),
    );
  }
}

class SearchBarVariants {
  static Widget elevated({
    String hintText = 'Search products...',
    Function(String)? onChanged,
    Function(String)? onSubmitted,
    Function()? onTap,
    bool readOnly = false,
    TextEditingController? controller,
  }) {
    return BeautifulSearchBar(
      hintText: hintText,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      onTap: onTap,
      readOnly: readOnly,
      controller: controller,
      backgroundColor: Colors.white,
      focusedBackgroundColor: Colors.white,
      borderRadius: 16,
      elevation: 2,
      focusedBorderColor: const Color(0xFF8B5CF6),
      focusedIconColor: const Color(0xFF8B5CF6),
    );
  }

  static Widget outlined({
    String hintText = 'Search...',
    Function(String)? onChanged,
    Function(String)? onSubmitted,
    Function()? onTap,
    bool readOnly = false,
    TextEditingController? controller,
  }) {
    return BeautifulSearchBar(
      hintText: hintText,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      onTap: onTap,
      readOnly: readOnly,
      controller: controller,
      backgroundColor: Colors.transparent,
      focusedBackgroundColor: Colors.white,
      borderColor: Colors.grey[300]!,
      focusedBorderColor: const Color(0xFF8B5CF6),
      borderRadius: 12,
    );
  }

  static Widget compact({
    String hintText = 'Search...',
    Function(String)? onChanged,
    Function(String)? onSubmitted,
    Function()? onTap,
    bool readOnly = false,
    TextEditingController? controller,
  }) {
    return BeautifulSearchBar(
      hintText: hintText,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      onTap: onTap,
      readOnly: readOnly,
      controller: controller,
      backgroundColor: const Color(0xFFF8F9FA),
      borderRadius: 8,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    );
  }
}
