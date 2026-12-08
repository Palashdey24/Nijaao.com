import 'package:go_router/go_router.dart';
import 'package:nijaao_com/app/features/home/home_page.dart';
import 'package:nijaao_com/app/features/shop/shop_page.dart';
import 'package:nijaao_com/app/features/shop/category_page.dart';
import 'package:nijaao_com/app/features/product/product_detail_page.dart';
import 'package:nijaao_com/app/features/search/search_page.dart';
import 'package:nijaao_com/app/features/cart/cart_page.dart';
import 'package:nijaao_com/app/features/checkout/checkout_page.dart';
import 'package:nijaao_com/app/features/checkout/order_success_page.dart';
import 'package:nijaao_com/app/features/auth/login_page.dart';
import 'package:nijaao_com/app/features/auth/signup_page.dart';
import 'package:nijaao_com/app/features/auth/forgot_password_page.dart';
import 'package:nijaao_com/app/features/account/account_page.dart';
import 'package:nijaao_com/app/features/account/orders_page.dart';
import 'package:nijaao_com/app/features/account/order_detail_page.dart';
import 'package:nijaao_com/app/features/wishlist/wishlist_page.dart';
import 'package:nijaao_com/app/features/pages/our_story_page.dart';
import 'package:nijaao_com/app/features/pages/contact_page.dart';
import 'package:nijaao_com/app/features/pages/faq_page.dart';
import 'package:nijaao_com/app/features/pages/privacy_policy_page.dart';
import 'package:nijaao_com/app/features/pages/terms_page.dart';
import 'package:nijaao_com/app/features/pages/shipping_policy_page.dart';
import 'package:nijaao_com/app/features/pages/return_policy_page.dart';
import 'package:nijaao_com/app/features/pages/not_found_page.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  errorBuilder: (context, state) => const NotFoundPage(),
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: '/shop',
      builder: (context, state) {
        final catId = state.uri.queryParameters['category'];
        return ShopPage(initialCategoryId: catId);
      },
    ),
    GoRoute(
      path: '/categories',
      builder: (context, state) => const CategoryPage(),
    ),
    GoRoute(
      path: '/product/:id',
      builder: (context, state) {
        final id = state.pathParameters['id'] ?? '';
        return ProductDetailPage(productId: id);
      },
    ),
    GoRoute(
      path: '/search',
      builder: (context, state) => const SearchPage(),
    ),
    GoRoute(
      path: '/cart',
      builder: (context, state) => const CartPage(),
    ),
    GoRoute(
      path: '/checkout',
      builder: (context, state) => const CheckoutPage(),
    ),
    GoRoute(
      path: '/order-success/:id',
      builder: (context, state) {
        final id = state.pathParameters['id'] ?? '';
        return OrderSuccessPage(orderId: id);
      },
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: '/signup',
      builder: (context, state) => const SignupPage(),
    ),
    GoRoute(
      path: '/forgot-password',
      builder: (context, state) => const ForgotPasswordPage(),
    ),
    GoRoute(
      path: '/account',
      builder: (context, state) => const AccountPage(),
    ),
    GoRoute(
      path: '/account/orders',
      builder: (context, state) => const OrdersPage(),
    ),
    GoRoute(
      path: '/account/orders/:id',
      builder: (context, state) {
        final id = state.pathParameters['id'] ?? '';
        return OrderDetailPage(orderId: id);
      },
    ),
    GoRoute(
      path: '/wishlist',
      builder: (context, state) => const WishlistPage(),
    ),
    GoRoute(
      path: '/our-story',
      builder: (context, state) => const OurStoryPage(),
    ),
    GoRoute(
      path: '/contact',
      builder: (context, state) => const ContactPage(),
    ),
    GoRoute(
      path: '/faq',
      builder: (context, state) => const FAQPage(),
    ),
    GoRoute(
      path: '/privacy-policy',
      builder: (context, state) => const PrivacyPolicyPage(),
    ),
    GoRoute(
      path: '/terms',
      builder: (context, state) => const TermsPage(),
    ),
    GoRoute(
      path: '/shipping-policy',
      builder: (context, state) => const ShippingPolicyPage(),
    ),
    GoRoute(
      path: '/return-policy',
      builder: (context, state) => const ReturnPolicyPage(),
    ),
  ],
);
