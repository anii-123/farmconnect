/// Animation duration constants for consistent timing
class AppAnimations {
  // Duration Constants
  static const int fast = 200; // milliseconds - micro-interactions
  static const int normal = 300; // milliseconds - standard transitions
  static const int slow = 500; // milliseconds - page transitions
  static const int verySlow = 800; // milliseconds - complex animations

  // Duration objects
  static const Duration fastDuration = Duration(milliseconds: fast);
  static const Duration normalDuration = Duration(milliseconds: normal);
  static const Duration slowDuration = Duration(milliseconds: slow);
  static const Duration verySlowDuration = Duration(milliseconds: verySlow);

  // Stagger delays for list animations
  static const Duration staggerDelay = Duration(milliseconds: 50);
  static const Duration staggerDelayLong = Duration(milliseconds: 100);

  // Debounce durations
  static const Duration debounceShort = Duration(milliseconds: 300);
  static const Duration debounceMedium = Duration(milliseconds: 500);
  static const Duration debounceLong = Duration(milliseconds: 1000);

  // Auto-dismiss durations
  static const Duration snackbarDuration = Duration(seconds: 3);
  static const Duration toastDuration = Duration(seconds: 2);
  static const Duration splashDuration = Duration(seconds: 2);

  // Loading timeouts
  static const Duration apiTimeout = Duration(seconds: 30);
  static const Duration shortTimeout = Duration(seconds: 10);
  static const Duration longTimeout = Duration(seconds: 60);
}
