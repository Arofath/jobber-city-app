import 'package:flutter/material.dart';

// ── Static colours (light — kept for backward compatibility) ──
// These are still used by widgets that don't yet have context.
// Prefer the adaptive versions below whenever possible.
const Color bg = Colors.white;
const Color ink = Color(0xFF1A1A1A);
const Color muted = Color(0xFF8C8C8C);
const Color accent = Color(0xFF2E5BFF);
const Color inputBg = Color(0xFFF2F2F2);

// ── Adaptive helpers — use these in widgets that have context ──
Color adaptiveBg(BuildContext context) =>
    Theme.of(context).brightness == Brightness.dark
    ? const Color(0xFF0F1014)
    : Colors.white;

Color adaptiveInk(BuildContext context) =>
    Theme.of(context).brightness == Brightness.dark
    ? const Color(0xFFEDF0FF)
    : const Color(0xFF1A1A1A);

Color adaptiveMuted(BuildContext context) =>
    Theme.of(context).brightness == Brightness.dark
    ? const Color(0xFF5A6285)
    : const Color(0xFF8C8C8C);

Color adaptiveInputBg(BuildContext context) =>
    Theme.of(context).brightness == Brightness.dark
    ? const Color(0xFF1C1F2A)
    : const Color(0xFFF2F2F2);

// accent stays the same in both modes — it's vivid enough on dark bg
// Use the const directly: accent or Color(0xFF2E5BFF)
