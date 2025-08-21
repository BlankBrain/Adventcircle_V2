# AdventCircle Wireframe Documentation

## Overview
This directory contains wireframe designs and user flow documentation for the AdventCircle app.

## Structure

### `/user_flows`
User journey diagrams showing how users navigate through key features:
- Onboarding & Member Verification Flow
- Church Discovery & Check-in Flow
- Marketplace Purchase Flow
- Donation & Tithe Flow
- Spiritual Resources Access Flow

### `/screens`
Individual screen wireframes organized by module:

#### Hierarchy Screens
- General Conference Dashboard
- Division Dashboard
- Union Dashboard
- Conference Dashboard
- Local Church Dashboard
- Member Dashboard

#### Authentication Screens
- Splash Screen
- Sign Up (with member verification)
- Login
- Role Selection
- Profile Setup

#### Church Finder Screens
- Map View with Church Pins
- Church List View
- Church Details Card
- Check-in Confirmation
- Filter Options

#### Marketplace Screens
- Browse Categories
- Service/Product Listings
- Vendor Profile
- Product Details
- Shopping Cart
- Checkout Flow
- Order Tracking

#### Spiritual Resources Screens
- Resources Hub
- Bible Reader
- Sabbath School Lessons
- Hymnal Player
- EGW Library
- 28 Fundamental Beliefs

#### Messaging Screens
- Chat List
- Direct Message Thread
- Group Chat
- Broadcast Composer

#### Donation Screens
- Tithe & Offering Calculator
- Payment Method Selection
- Donation Split Preview
- Recurring Setup
- Receipt Screen

#### Social Feed Screens
- Church Feed
- Create Post
- Post Detail with Comments

### `/components`
Reusable UI components:
- Church Card
- Service Listing Card
- Product Card
- Vendor Badge
- Chat Bubble
- Donation Widget
- Bible Verse Card
- Navigation Patterns

## Design Principles

### 1. Hierarchy Mirrors Church Structure
Every screen reinforces the organizational flow:
GC → Division → Union → Conference → Local Church → Member

### 2. One-Tap Fellowship
Critical actions require < 3 taps:
- Join worship
- Post listing
- Give tithe
- Find church

### 3. Trust by Design
- Clear verification badges
- Contextual scripture references
- No dark patterns
- Transparent privacy controls

### 4. Mobile-First
- 70% of users are mobile-only
- Touch-friendly targets (min 44x44 px)
- Bottom navigation for easy reach
- Gesture support

### 5. Accessibility
- WCAG 2.2 AA compliance
- Font size ≥ 16px base
- Contrast ratio ≥ 4.5:1
- Screen reader support

## Color System

- **Primary Blue**: #18457A (Adventist emblem)
- **Faith Gold**: #C4973F (CTAs and accents)
- **Success Green**: #3AA961
- **Error Red**: #D82424
- **Background**: #F5F5F5 (light) / #121212 (dark)

## Typography

- **Headings**: SF Pro Display / Roboto
- **Body**: SF Pro Text / Roboto
- **Base Size**: 16px
- **Line Height**: 1.5

## Spacing System

- Base unit: 8px
- Spacing scale: 4, 8, 12, 16, 24, 32, 48, 64
- Consistent padding: 16px (mobile), 24px (tablet)

## Breakpoints

- Mobile: 0-599px
- Tablet: 600-1023px
- Desktop: 1024px+

## Next Steps

1. Create low-fidelity wireframes for priority screens
2. Design user flow diagrams
3. Build component library
4. Create interactive prototypes
5. Conduct user testing with SDA community members