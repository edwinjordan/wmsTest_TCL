import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../screens/dashboard_screen.dart';
import '../screens/inbound_screen.dart';
import '../screens/inventory_screen.dart';
import '../screens/scanner_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'dashboard',
      pageBuilder: (context, state) => const MaterialPage(
        child: DashboardScreen(),
      ),
    ),
    GoRoute(
      path: '/inbound',
      name: 'inbound',
      pageBuilder: (context, state) => const MaterialPage(
        child: InboundScreen(),
      ),
    ),
    GoRoute(
      path: '/inventory',
      name: 'inventory',
      pageBuilder: (context, state) => const MaterialPage(
        child: InventoryScreen(),
      ),
    ),
    GoRoute(
      path: '/scanner',
      name: 'scanner',
      pageBuilder: (context, state) => const MaterialPage(
        child: ScannerScreen(),
      ),
    ),
  ],
);