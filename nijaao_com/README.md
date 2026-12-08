# Nijaao (নিজাও) — E-Commerce Web Application

> **Tagline:** Quality Products for a Better Tomorrow  
> **Campaign:** Good Things Take Time  
> **Brand Meaning:** New Identity Journey – All Access in One  

A production-ready, highly responsive e-commerce web platform for **Nijaao (নিজাও)** built using **Flutter Web**, **Material 3**, **Riverpod State Management**, **GoRouter**, and **Firebase** (Cloud Firestore, Firebase Auth, Firebase Storage).

---

## 🌟 Key Features

### 1. Brand Identity & Custom Design System
- **Nijaao Color Palette:** Dark Green (`#1B3022`), Natural Secondary Green (`#3B5323`), Warm Gold Accent (`#C5A059`), Warm Ivory (`#FAF8F2`), Charcoal Text (`#1C241E`).
- **Typography:** Google Fonts (`Playfair Display` for headlines, `Hind Siliguri` for Bengali typography, `Plus Jakarta Sans` for body).
- **Responsive Layout:** Breakpoint adaptivity for Desktop (1280px+), Tablet (600px-1024px), and Mobile devices.

### 2. Complete Storefront & Product Discovery
- **Announcement Bar:** Top notification banner with contact links and campaign message.
- **Header Navigation:** Interactive logo, navigation links, quick search button, wishlist counter badge, live shopping cart counter badge, and user account dropdown/drawer menu.
- **Hero Section:** High-resolution presentation showcasing wood-pressed mustard oils, spices, and honey with dual CTAs (*Explore Products* & *Our Story*).
- **Category Showcase:** Cards for Wood-Pressed Oils, Pure Spices, Pure Honey, and Everyday Essentials with Bengali descriptions.
- **Customer Favourites:** Interactive grid with category filter chips and quick-add actions.
- **Promotional Banner:** Campaign banner highlighting Nijaao's slow cold-pressing philosophy.
- **Brand Values:** Highlight cards for *Thoughtfully Selected*, *Quality-Focused*, *Everyday Essentials*, and *Customer First*.
- **Store Location & Outlet Info:** Displays Nijaao's exact physical store address in Patiya, Chattogram (`দোকান নম্বরঃ ০৩, অনন্তরণপ্রভা মার্কেট, কমল মুন্সিরহাট, চক্রশালা, পটিয়া`) and official Facebook page link (`https://www.facebook.com/Nijaao`).
- **Newsletter Subscription:** Email input validation, loading, success/error feedback, and Firestore backend connection.
- **Footer Section:** Deep-green footer containing full store navigation, customer support links, policy documents, and social links.

### 3. Comprehensive Inner Pages
- **Shop Page:** Filter products by category, sort by price (Low-High, High-Low), rating, or newest. Responsive filter drawer on mobile.
- **Category Page:** Dedicated showcase for all product categories.
- **Product Detail Page:** Multi-image gallery with thumbnail switcher, Bengali/English names, variant weight selection chips, quantity controls, stock indicators, delivery guarantees, and related products.
- **Search Page:** Instant live search across English & Bengali names, descriptions, and category fields with popular search suggestions.
- **Cart Page:** Itemized cart list, variant details, quantity increment/decrement, item deletion, subtotal calculation, free shipping calculator (free delivery above ৳1000 threshold or ৳60 standard delivery fee). Cart state persists locally and across sessions.
- **Checkout Page:** Form validation for recipient name, 11-digit mobile number, district selection, delivery address, notes, and payment selection (*Cash on Delivery* or *bKash / Mobile Banking*). Prevents duplicate orders and securely calculates totals.
- **Order Confirmation Page:** Displays generated order ID, delivery summary, payment status, and order tracking links.
- **Authentication Pages:** Sign In, Sign Up, and Password Reset pages with Firebase Auth & dev-mode fallback structure.
- **Account & Orders:** Profile details, order history list, order status tracker, and individual order receipt page.
- **Wishlist Page:** Grid of saved products with one-click cart transfer and wishlist toggle.
- **Legal & Information Pages:** Our Story, Contact Us (with working contact form), FAQ, Privacy Policy, Terms & Conditions, Shipping Policy, and Return Policy.

---

## 🛠 Project Structure

```
lib/
  main.dart                           # Entry point with ProviderScope, GoRouter & Firebase initialization
  app/
    core/
      constants/
        app_constants.dart            # Brand constants, store address, shipping rates
        asset_constants.dart          # Asset path references
      routing/
        app_router.dart               # GoRouter route definitions
      theme/
        app_colors.dart               # Brand palette (#1B3022, #C5A059, #FAF8F2)
        app_theme.dart                # Material 3 light theme definition
        app_typography.dart           # Font definitions (Playfair, Hind Siliguri, Plus Jakarta Sans)
      utils/
        currency_formatter.dart       # Currency formatting helper (৳)
        responsive_helper.dart        # Screen breakpoint utilities
    models/
      cart_item_model.dart            # Shopping cart item data model
      category_model.dart             # Category data model
      contact_model.dart              # Contact inquiry model
      newsletter_model.dart           # Newsletter subscriber model
      order_model.dart                # Order & order item schema
      product_model.dart              # Product & variant schema
      user_model.dart                 # Customer & address model
    providers/
      auth_provider.dart              # Riverpod auth state notifier
      cart_provider.dart              # Cart state notifier with local persistence
      order_provider.dart             # Order placement & history providers
      product_provider.dart           # Product catalog, categories & filter providers
      search_provider.dart            # Search query & results provider
      wishlist_provider.dart          # Wishlist notifier with SharedPreferences backing
    repositories/
      auth_repository.dart            # Firebase Auth + Firestore user repository
      cart_repository.dart            # Local & cloud cart persistence
      contact_repository.dart         # Contact inquiry Firestore submission
      newsletter_repository.dart      # Newsletter subscription Firestore repository
      order_repository.dart           # Order creation & retrieval
      product_repository.dart         # Cloud Firestore & sample catalog repository
      wishlist_repository.dart        # Local & cloud wishlist repository
    services/
      dummy_data.dart                 # Initial Nijaao catalog & category sample data
      firebase_service.dart           # Resilient Firebase initialization for Web & Mobile
    features/
      account/                        # Account profile, order history, order detail
      auth/                           # Sign in, Sign up, Forgot password
      cart/                           # Shopping cart screen
      checkout/                       # Delivery details & order placement
      home/                           # Responsive homepage & sections
      pages/                          # Our Story, Contact, FAQ, Legal policy screens
      product/                        # Product details, product card, quick view dialog
      search/                         # Search screen & live results
      shop/                           # Product catalog & category filtering
      wishlist/                       # Saved items page
```

---

## ⚡ How to Run locally

1. **Install Dependencies:**
   ```bash
   flutter pub get
   ```

2. **Run Web App in Development Mode:**
   ```bash
   flutter run -d chrome
   ```

3. **Execute Automated Tests:**
   ```bash
   flutter test
   ```

4. **Build Production Web Bundle:**
   ```bash
   flutter build web --release
   ```

---

## 🔒 Firebase Integration & Cloud Security Rules

The application contains full Cloud Firestore integration for products, categories, users, orders, newsletter subscriptions, and contact inquiries.

### Cloud Firestore Security Rules (`firestore.rules`):
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /products/{productId} {
      allow read: if true;
      allow write: if request.auth != null && request.auth.token.admin == true;
    }
    match /categories/{categoryId} {
      allow read: if true;
      allow write: if request.auth != null && request.auth.token.admin == true;
    }
    match /orders/{orderId} {
      allow create: if true;
      allow read: if request.auth != null && (resource.data.userId == request.auth.uid || request.auth.token.admin == true);
      allow update, delete: if request.auth != null && request.auth.token.admin == true;
    }
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    match /newsletter_subscribers/{subId} {
      allow create: if true;
      allow read, delete: if request.auth != null && request.auth.token.admin == true;
    }
    match /contact_inquiries/{inquiryId} {
      allow create: if true;
      allow read, delete: if request.auth != null && request.auth.token.admin == true;
    }
  }
}
```

---

## 🚀 Deployment Instructions (Firebase Hosting)

1. **Install Firebase CLI:**
   ```bash
   npm install -g firebase-tools
   ```

2. **Login to Firebase:**
   ```bash
   firebase login
   ```

3. **Initialize Firebase Hosting:**
   ```bash
   firebase init hosting
   ```
   - Set public directory to `build/web`
   - Configure as single-page app (`Yes`)

4. **Deploy:**
   ```bash
   flutter build web --release
   firebase deploy --only hosting
   ```

---

## 📝 License & Copyright

© ${DateTime.now().year} **Nijaao (নিজাও)**. All rights reserved.  
*Good Things Take Time — Quality Products for a Better Tomorrow.*
