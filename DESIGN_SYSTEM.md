# 🎨 FarmConnect Design System Documentation

## Overview

This document outlines the complete design system for FarmConnect, ensuring consistency across all screens and components.

## 🎨 Color System

### Primary Palette - Fresh Green (Represents Growth)

The primary color represents agriculture, growth, and nature.

```dart
Primary:          #2E7D32  // Main brand color
Primary Light:    #4CAF50  // Hover states, lighter variants
Primary Dark:     #1B5E20  // Pressed states, darker variants
Primary Container: #C8E6C9  // Backgrounds, chips
```

**Usage:**
- Primary buttons
- App bar backgrounds
- Active states
- Links and CTAs
- Progress indicators

### Secondary Palette - Warm Orange (Represents Harvest)

The secondary color represents harvest, warmth, and productivity.

```dart
Secondary:          #FF9800  // Accent actions
Secondary Light:    #FFB74D  // Lighter accents
Secondary Dark:     #F57C00  // Darker accents
Secondary Container: #FFE0B2  // Backgrounds
```

**Usage:**
- Secondary buttons
- Accent elements
- Statistics cards
- Warning states
- Highlights

### Accent Palette - Sky Blue (Represents Water/Irrigation)

The accent color represents water, irrigation, and technology.

```dart
Accent:          #03A9F4  // Information, links
Accent Light:    #4FC3F7  // Lighter information
Accent Dark:     #0288D1  // Darker information
Accent Container: #B3E5FC  // Info backgrounds
```

**Usage:**
- Info messages
- Links
- Step indicators
- Selected states
- Icons

### Neutral Palette

```dart
Background:      #FAFAF8  // Main background (soft cream)
Surface:         #FFFFFF  // Cards, sheets, dialogs
Surface Variant: #F5F5F5  // Disabled fields, subtle backgrounds
```

### Status Colors

```dart
Success:       #66BB6A  // Success messages, checkmarks
Success Light: #81C784  // Lighter success states
Error:         #E53935  // Error messages, destructive actions
Error Light:   #EF5350  // Lighter error states
Warning:       #FFA726  // Warning messages
Info:          #29B6F6  // Information messages
```

### Text Colors

```dart
Text Primary:   #212121  // Main content, headings
Text Secondary: #757575  // Supporting text, labels
Text Tertiary:  #9E9E9E  // Disabled text, placeholders
Text On Primary: #FFFFFF  // Text on primary color backgrounds
Text On Secondary: #000000  // Text on secondary color backgrounds
```

### Border & Divider Colors

```dart
Divider:      #E0E0E0  // Dividers, separators
Border:       #BDBDBD  // Input borders, card outlines
Border Light: #EEEEEE  // Subtle borders
```

### Crop-Specific Colors

For visual coding and quick identification:

```dart
Wheat:     #FFD54F  // Golden yellow
Rice:      #AED581  // Light green
Corn:      #FFB74D  // Orange
Potato:    #BCAAA4  // Brown
Tomato:    #E57373  // Red
Onion:     #BA68C8  // Purple
Cotton:    #EEEEEE  // White
Sugarcane: #81C784  // Green
```

## 📝 Typography

### Font Families

- **Headings:** Poppins (Google Fonts)
- **Body Text:** Inter (Google Fonts)

### Type Scale

```dart
Display:      32sp, Bold, Poppins     // Hero titles, splash screen
Heading 1:    24sp, SemiBold, Poppins // Page titles
Heading 2:    20sp, Medium, Poppins   // Section headers
Heading 3:    18sp, Medium, Poppins   // Subsection headers
Body Large:   16sp, Regular, Inter    // Important text, buttons
Body:         14sp, Regular, Inter    // General content
Caption:      12sp, Regular, Inter    // Labels, timestamps
Overline:     10sp, SemiBold, Inter   // Small labels, badges
```

### Font Weights

```dart
Regular:  400
Medium:   500
SemiBold: 600
Bold:     700
```

### Line Heights

```dart
Display:  1.2  // Tight for large text
Headings: 1.3-1.4  // Comfortable for headings
Body:     1.5  // Readable for paragraphs
```

### Letter Spacing

```dart
Normal:   0
Button:   0.5sp  // Slightly spaced for buttons
Overline: 1.5sp  // Wide spacing for small caps
```

## 📏 Spacing System

Consistent spacing creates visual rhythm and hierarchy.

```dart
XS:   4px   // Tight spacing, icon padding
SM:   8px   // Compact spacing, chip padding
MD:   16px  // Standard spacing, card padding
LG:   24px  // Generous spacing, section gaps
XL:   32px  // Large spacing, screen padding
XXL:  48px  // Extra large spacing, hero sections
XXXL: 64px  // Maximum spacing
```

### Usage Guidelines

- **XS (4px):** Icon margins, tight element spacing
- **SM (8px):** Chip padding, compact lists
- **MD (16px):** Default padding, card content
- **LG (24px):** Section spacing, generous padding
- **XL (32px):** Screen margins, major sections
- **XXL (48px):** Hero sections, large gaps

## 🔲 Border Radius

Rounded corners create a friendly, modern feel.

```dart
XS:   4px   // Subtle rounding, badges
SM:   8px   // Buttons, chips, small cards
MD:   16px  // Cards, input fields, standard components
LG:   24px  // Modals, bottom sheets, large cards
XL:   32px  // Hero cards, special components
Full: 999px // Circular elements, pills
```

## 🎭 Elevation & Shadows

Elevation creates depth and hierarchy.

### Elevation Levels

```dart
Level 0: No shadow (flat elements)
Level 1: 2dp elevation (resting cards)
Level 2: 4dp elevation (raised cards, app bar)
Level 3: 6dp elevation (FAB, snackbar)
Level 4: 8dp elevation (navigation drawer)
Level 5: 24dp elevation (dialogs, modals)
```

### Shadow Colors

```dart
Light:  rgba(0, 0, 0, 0.1)  // Subtle shadows
Medium: rgba(0, 0, 0, 0.2)  // Standard shadows
Heavy:  rgba(0, 0, 0, 0.3)  // Prominent shadows
```

## 🎬 Animation System

### Duration Constants

```dart
Fast:      200ms  // Micro-interactions (button press, checkbox)
Normal:    300ms  // Standard transitions (page elements, modals)
Slow:      500ms  // Page transitions, complex animations
Very Slow: 800ms  // Hero animations, special effects
```

### Easing Curves

```dart
Standard:     Curves.easeInOut      // General purpose
Decelerate:   Curves.easeOut        // Entering elements
Accelerate:   Curves.easeIn         // Exiting elements
Sharp:        Curves.fastOutSlowIn  // Emphasized motion
```

### Animation Types

1. **Fade:** Opacity changes (0.0 to 1.0)
2. **Slide:** Position changes (bottom to top, left to right)
3. **Scale:** Size changes (0.95 to 1.0 for press)
4. **Rotate:** Rotation animations
5. **Stagger:** Sequential animations with delay

## 🔘 Component Specifications

### Buttons

#### Elevated Button (Primary)
```dart
Height:        56dp
Padding:       24dp horizontal
Border Radius: 16dp
Elevation:     2dp (resting), 4dp (hover), 1dp (pressed)
Text Style:    Body Large, SemiBold
```

#### Outlined Button (Secondary)
```dart
Height:        56dp
Padding:       24dp horizontal
Border:        2dp solid
Border Radius: 16dp
Text Style:    Body Large, SemiBold
```

#### Text Button (Tertiary)
```dart
Height:        48dp
Padding:       16dp horizontal
Text Style:    Body Large, SemiBold
```

### Input Fields

```dart
Height:        56dp
Padding:       16dp horizontal, 16dp vertical
Border:        1dp (normal), 2dp (focused)
Border Radius: 16dp
Label:         Floating label animation
Icon Size:     24dp
```

### Cards

```dart
Padding:       16dp
Border Radius: 16dp
Elevation:     2dp (resting), 4dp (hover)
Margin:        16dp horizontal, 8dp vertical
```

### Chips

```dart
Height:        32dp
Padding:       12dp horizontal, 6dp vertical
Border Radius: 8dp
Icon Size:     16dp
```

### FAB (Floating Action Button)

```dart
Size:          56dp x 56dp
Icon Size:     24dp
Elevation:     6dp
Border Radius: 16dp
```

### Avatar

```dart
Small:  32dp
Medium: 48dp
Large:  64dp
XL:     96dp
XXL:    120dp
```

## 📱 Responsive Breakpoints

```dart
Mobile:  < 600dp
Tablet:  600dp - 1200dp
Desktop: > 1200dp
```

### Responsive Padding

```dart
Mobile:  16dp
Tablet:  24dp
Desktop: 32dp
```

## ♿ Accessibility

### Minimum Touch Targets

All interactive elements must be at least **48dp x 48dp**.

### Color Contrast

- **Normal Text:** Minimum 7:1 ratio (WCAG AAA)
- **Large Text:** Minimum 4.5:1 ratio (WCAG AAA)

### Text Scaling

Support system text size settings up to 200%.

## 🎯 Usage Examples

### Example 1: Primary Button

```dart
ElevatedButton(
  onPressed: () {},
  child: Text('Register Farmer'),
)
// Uses theme automatically
```

### Example 2: Card with Proper Spacing

```dart
Card(
  child: Padding(
    padding: AppDimensions.paddingMd,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Farmer Name', style: AppTextStyles.h3),
        SizedBox(height: AppDimensions.sm),
        Text('Details', style: AppTextStyles.body),
      ],
    ),
  ),
)
```

### Example 3: Animated Transition

```dart
AnimatedContainer(
  duration: AppAnimations.normalDuration,
  curve: Curves.easeInOut,
  // ... properties
)
```

## 🎨 Design Principles

1. **Consistency:** Use design tokens consistently across all screens
2. **Hierarchy:** Clear visual hierarchy using size, weight, and color
3. **Whitespace:** Generous spacing for breathing room
4. **Feedback:** Immediate visual feedback for all interactions
5. **Accessibility:** Design for all users, including those with disabilities
6. **Performance:** Smooth 60fps animations
7. **Delight:** Subtle animations and micro-interactions

## 📚 Resources

- **Color Tool:** [Material Color Tool](https://material.io/resources/color/)
- **Typography:** [Google Fonts](https://fonts.google.com/)
- **Icons:** [Material Icons](https://fonts.google.com/icons)
- **Illustrations:** [Undraw](https://undraw.co/)
- **Animations:** [LottieFiles](https://lottiefiles.com/)

---

**Last Updated:** December 2025  
**Version:** 1.0.0
