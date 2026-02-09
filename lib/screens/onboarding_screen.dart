import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  final VoidCallback? onComplete;
  
  const OnboardingScreen({super.key, this.onComplete});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingPage> _pages = [
    OnboardingPage(
      title: 'Discover Trends',
      description: 'Find the latest styles and curated looks that match your unique personality.',
      imageAsset: 'assets/images/onboarding_1.png',
      isCircularImage: true,
    ),
    OnboardingPage(
      title: 'Seamless Checkout',
      description: 'Experience the fastest way to shop. Our secure payment integration ensures your data is safe while you breeze through purchases.',
      imageAsset: 'assets/images/onboarding_2.png',
      isCircularImage: false,
    ),
    OnboardingPage(
      title: 'Fast Delivery',
      description: 'Order from the comfort of your home and get your package delivered to your doorstep within 24 hours.',
      imageAsset: 'assets/images/onboarding_3.png',
      isCircularImage: false,
    ),
  ];

  void _onNextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _onGetStarted();
    }
  }

  void _onGetStarted() {
    widget.onComplete?.call();
  }

  void _onSkip() {
    _pageController.animateToPage(
      _pages.length - 1,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Skip button
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextButton(
                  onPressed: _onSkip,
                  child: Text(
                    'Skip',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
            // Page content
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  return _buildPageContent(_pages[index]);
                },
              ),
            ),
            // Bottom section with dots and button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Page indicators
                  Row(
                    children: List.generate(
                      _pages.length,
                      (index) => _buildDotIndicator(index),
                    ),
                  ),
                  // Next/Get Started button
                  _buildActionButton(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPageContent(OnboardingPage page) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32.0),
      child: Column(
        children: [
          const SizedBox(height: 40),
          // Image - fixed height container
          SizedBox(
            height: 220,
            child: Center(child: _buildImage(page)),
          ),
          const SizedBox(height: 48),
          // Title
          Text(
            page.title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          // Description - fixed height to prevent layout shift
          SizedBox(
            height: 80,
            child: Text(
              page.description,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  height: 1.5,
                ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImage(OnboardingPage page) {
    // Using placeholder colored containers since we don't have actual assets
    // In production, use Image.asset(page.imageAsset)
    Widget imageWidget;
    
    // Define colors that look good in both modes or adapt
    // For placeholders, keeping them colorful is fine, but maybe adjust intensity?
    
    if (page.isCircularImage) {
      // Circular image for first page (fashion/person)
      imageWidget = Container(
        width: 200,
        height: 200,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipOval(
          child: _getPlaceholderContent(page.title),
        ),
      );
    } else {
      // Rounded rectangle image for other pages
      imageWidget = Container(
        width: 220,
        height: 200,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: page.title.contains('Checkout') 
              ? const Color(0xFFE8D5C4) // Keep these as "illustration" colors
              : const Color(0xFFE3F2FD), // Or maybe adapt them slightly?
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Center(
          child: _getPlaceholderContent(page.title),
        ),
      );
    }

    return imageWidget;
  }

  Widget _getPlaceholderContent(String title) {
    IconData icon;
    Color iconColor;

    if (title.contains('Trends')) {
      icon = Icons.person_outline;
      iconColor = Colors.teal.shade700;
    } else if (title.contains('Checkout')) {
      icon = Icons.shopping_bag_outlined;
      iconColor = Colors.brown.shade600;
    } else {
      icon = Icons.delivery_dining;
      iconColor = Colors.orange.shade700;
    }

    return Icon(
      icon,
      size: 80,
      color: iconColor,
    );
  }

  Widget _buildDotIndicator(int index) {
    bool isActive = index == _currentPage;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.only(right: 8),
      width: isActive ? 24 : 8,
      height: 8,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: isActive 
            ? Theme.of(context).colorScheme.primary 
            : Theme.of(context).colorScheme.outlineVariant,
      ),
    );
  }

  Widget _buildActionButton() {
    bool isLastPage = _currentPage == _pages.length - 1;
    
    return ElevatedButton(
      onPressed: isLastPage ? _onGetStarted : _onNextPage,
      style: ElevatedButton.styleFrom(
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        elevation: 0,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            isLastPage ? 'Get Started' : 'Next',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.arrow_forward, size: 18),
        ],
      ),
    );
  }
}

class OnboardingPage {
  final String title;
  final String description;
  final String imageAsset;
  final bool isCircularImage;

  OnboardingPage({
    required this.title,
    required this.description,
    required this.imageAsset,
    this.isCircularImage = false,
  });
}
