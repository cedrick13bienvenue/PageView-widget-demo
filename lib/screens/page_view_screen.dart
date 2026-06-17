import 'package:flutter/material.dart';
import '../widgets/page_card.dart';

class PageViewScreen extends StatefulWidget {
  const PageViewScreen({super.key});

  @override
  State<PageViewScreen> createState() => _PageViewScreenState();
}

class _PageViewScreenState extends State<PageViewScreen> {
  // Controls which page is visible and enables programmatic navigation
  final PageController _controller = PageController();

  // Tracks the currently visible page index (0-based)
  int _currentPage = 0;

  // Data for each page — add or remove items here to change page count
  final List<Map<String, dynamic>> _pages = [
    {'color': Colors.redAccent, 'title': 'Welcome', 'icon': Icons.waving_hand},
    {'color': Colors.blueAccent, 'title': 'Explore', 'icon': Icons.explore},
    {'color': Colors.green, 'title': 'Create', 'icon': Icons.brush},
    {'color': Colors.orange, 'title': 'Launch', 'icon': Icons.rocket_launch},
    {'color': Colors.purple, 'title': "Let's Go!", 'icon': Icons.star},
  ];

  @override
  void dispose() {
    // Always dispose the controller to prevent memory leaks
    _controller.dispose();
    super.dispose();
  }

  // Smoothly animates to any page by index
  void _goToPage(int index) {
    _controller.animateToPage(
      index,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PageView Demo'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              // PROPERTY 1 — scrollDirection: sets the scroll axis
              // default: Axis.horizontal | try: Axis.vertical
              scrollDirection: Axis.horizontal,
              // PROPERTY 2 — pageSnapping: snaps to each page on release
              // default: true | try: false (pages can stop mid-way)
              pageSnapping: true,
              // PROPERTY 3 — reverse: reverses the scroll direction
              // default: false | try: true (swipe right to go forward)
              reverse: false,
              itemCount: _pages.length,
              // Fires every time a new page becomes active
              onPageChanged: (index) {
                setState(() => _currentPage = index);
              },
              // Builds each page widget on demand using its index
              itemBuilder: (context, index) => PageCard(
                color: _pages[index]['color'],
                title: _pages[index]['title'],
                icon: _pages[index]['icon'],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
            color: Colors.white,
            child: Column(
              children: [
                // Dot indicator — each dot animates width based on active page
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _pages.length,
                    (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: _currentPage == index ? 28 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _currentPage == index
                            ? _pages[index]['color']
                            : Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // onPressed: null disables the button automatically
                    ElevatedButton.icon(
                      onPressed: _currentPage > 0
                          ? () => _goToPage(_currentPage - 1)
                          : null,
                      icon: const Icon(Icons.arrow_back_ios),
                      label: const Text('Prev'),
                    ),
                    Text(
                      '${_currentPage + 1} / ${_pages.length}',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: _currentPage < _pages.length - 1
                          ? () => _goToPage(_currentPage + 1)
                          : null,
                      icon: const Icon(Icons.arrow_forward_ios),
                      label: const Text('Next'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
