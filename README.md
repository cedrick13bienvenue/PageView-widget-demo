# PageView Widget Demo

A Flutter demo project built to demonstrate how the `PageView` widget works — covering page navigation, controller setup, state management, and animated indicators.

## Widget Reference

Official Flutter documentation:
[PageView class — Flutter API](https://api.flutter.dev/flutter/widgets/PageView-class.html)

## What This Demo Shows

- `PageView.builder` for lazy, index-based page rendering
- `PageController` for programmatic navigation between pages
- `onPageChanged` callback to track the current page
- Animated dot indicator that updates as you navigate
- Prev / Next buttons that auto-disable at the first and last page

## Project Structure

```
lib/
├── main.dart                      # App entry point
├── screens/
│   └── page_view_screen.dart      # PageView logic and state
└── widgets/
    └── page_card.dart             # Reusable single page widget
```
