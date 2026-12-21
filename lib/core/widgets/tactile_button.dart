import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

/// Tactile moulded button inspired by Hallmark's Dose design language:
/// 54dp height, subtle top bevel, crisp bottom lip that sinks on press.
class TactileButton extends StatefulWidget {
  const TactileButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.isPrimary = true,
    this.isDanger = false,
    this.height = 54,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isPrimary;
  final bool isDanger;
  final double height;
  final bool expand;

  @override
  State<TactileButton> createState() => _TactileButtonState();
}

class _TactileButtonState extends State<TactileButton> {
  bool _pressed = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final enabled = widget.onPressed != null;
    final reduceMotion = MediaQuery.maybeOf(context)?.disableAnimations ?? false;

    final Color bg;
    final Color rim;
    final Color fg;

    if (!enabled) {
      bg = p.paperAlt;
      rim = p.rule;
      fg = p.muted;
    } else if (widget.isDanger) {
      bg = p.medicalAlert;
      rim = p.medicalAlert.withValues(alpha: 0.72);
      fg = p.onPrimary;
    } else if (widget.isPrimary) {
      bg = p.primary;
      rim = p.primaryDeep;
      fg = p.onPrimary;
    } else {
      bg = p.surface;
      rim = p.rule;
      fg = p.ink;
    }

    final lip = enabled && !_pressed ? 3.0 : 0.0;
    final offsetY = enabled && _pressed ? 2.5 : 0.0;

    final content = AnimatedContainer(
      duration: reduceMotion ? Duration.zero : const Duration(milliseconds: 110),
      curve: Curves.easeOut,
      transform: Matrix4.translationValues(0, offsetY, 0),
      constraints: BoxConstraints(minHeight: widget.height, minWidth: 56),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppTheme.radiusControl),
        border: Border.all(
          color: _focused ? p.primary : rim,
          width: _focused ? 2.0 : 1.0,
        ),
        boxShadow: lip > 0
            ? [
                BoxShadow(
                  color: rim,
                  offset: Offset(0, lip),
                  blurRadius: 0,
                ),
              ]
            : null,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        mainAxisSize: widget.expand ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (widget.icon != null) ...[
            Icon(widget.icon, color: fg, size: 20),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Text(
              widget.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: AppTheme.fontFamily,
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: fg,
                height: 1.25,
              ),
            ),
          ),
        ],
      ),
    );

    return FocusableActionDetector(
      onShowFocusHighlight: (v) => setState(() => _focused = v),
      child: Semantics(
        button: true,
        enabled: enabled,
        label: widget.label,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: enabled ? (_) => setState(() => _pressed = true) : null,
          onTapUp: enabled ? (_) => setState(() => _pressed = false) : null,
          onTapCancel: enabled ? () => setState(() => _pressed = false) : null,
          onTap: widget.onPressed,
          child: widget.expand
              ? SizedBox(width: double.infinity, child: content)
              : content,
        ),
      ),
    );
  }
}
