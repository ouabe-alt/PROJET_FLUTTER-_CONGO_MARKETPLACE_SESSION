import 'package:flutter/material.dart';
import '../core/app_state.dart';
import '../theme.dart';
import 'home_screen.dart';
import 'categories_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';
import 'shop_management_screen.dart';

class MainNavigation extends StatefulWidget {
  final AppState appState;
  final int? initialIndex;

  const MainNavigation({super.key, required this.appState, this.initialIndex});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  late int _currentIndex;
  int _cartItemCount = 0;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex ?? 0;
    _loadCartCount();
  }

  Future<void> _loadCartCount() async {
    final user = widget.appState.currentUser;
    if (user != null && user.canBuy) {
      try {
        final cart = await widget.appState.cartService.getOrCreateCart(user);
        if (mounted) {
          setState(() {
            _cartItemCount = cart.totalItems;
          });
        }
      } catch (e) {
        // Ignore errors
      }
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Recharger le compteur quand on change d'écran
    if (_currentIndex == 2) {
      _loadCartCount();
    }
  }

  List<Widget> get _screens {
    final user = widget.appState.currentUser;
    final isSeller = user?.canSell == true;

    if (isSeller) {
      return [
        HomeScreen(appState: widget.appState),
        CategoriesScreen(appState: widget.appState),
        CartScreen(appState: widget.appState),
        ShopManagementScreen(appState: widget.appState),
        ProfileScreen(appState: widget.appState),
      ];
    } else {
      return [
        HomeScreen(appState: widget.appState),
        CategoriesScreen(appState: widget.appState),
        CartScreen(appState: widget.appState),
        ProfileScreen(appState: widget.appState),
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppTheme.surfaceColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, -4),
            ),
          ],
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          child: BottomNavigationBar(
            currentIndex: _currentIndex,
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.transparent,
            elevation: 0,
            selectedItemColor: AppTheme.primaryColor,
            unselectedItemColor: AppTheme.textTertiary,
            selectedFontSize: 12,
            unselectedFontSize: 12,
            selectedLabelStyle: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
            unselectedLabelStyle: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
              if (index == 2) {
                _loadCartCount();
              }
            },
            items: _navItems,
          ),
        ),
      ),
    );
  }

  Widget _buildCartIcon() {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: _currentIndex == 2
            ? AppTheme.primaryColor.withOpacity(0.15)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: _currentIndex == 2
            ? Border.all(
                color: AppTheme.primaryColor.withOpacity(0.3),
                width: 1.5,
              )
            : null,
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Icon(
            Icons.shopping_cart,
            size: 24,
            color: _currentIndex == 2
                ? AppTheme.primaryColor
                : AppTheme.textTertiary,
          ),
          if (_cartItemCount > 0)
            Positioned(
              right: -8,
              top: -8,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppTheme.errorColor,
                      AppTheme.errorColor.withOpacity(0.8),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.surfaceColor, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.errorColor.withOpacity(0.4),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
                child: Text(
                  _cartItemCount > 99 ? '99+' : '$_cartItemCount',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
        ],
      ),
    );
  }

  List<BottomNavigationBarItem> get _navItems {
    final user = widget.appState.currentUser;
    final isSeller = user?.canSell == true;

    final items = <BottomNavigationBarItem>[];

    // Accueil
    items.add(
      BottomNavigationBarItem(
        icon: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: _currentIndex == 0
                ? AppTheme.primaryColor.withOpacity(0.1)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            Icons.home,
            size: 24,
            color: _currentIndex == 0
                ? AppTheme.primaryColor
                : AppTheme.textTertiary,
          ),
        ),
        label: 'Accueil',
      ),
    );

    // Catégories
    items.add(
      BottomNavigationBarItem(
        icon: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: _currentIndex == 1
                ? AppTheme.primaryColor.withOpacity(0.1)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            Icons.category,
            size: 24,
            color: _currentIndex == 1
                ? AppTheme.primaryColor
                : AppTheme.textTertiary,
          ),
        ),
        label: 'Catégories',
      ),
    );

    // Panier
    items.add(BottomNavigationBarItem(icon: _buildCartIcon(), label: 'Panier'));

    // Gérer ma boutique (uniquement pour les vendeurs)
    if (isSeller) {
      items.add(
        BottomNavigationBarItem(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: _currentIndex == 3
                  ? AppTheme.accentColor.withOpacity(0.1)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
              border: _currentIndex == 3
                  ? Border.all(
                      color: AppTheme.accentColor.withOpacity(0.3),
                      width: 1.5,
                    )
                  : null,
            ),
            child: Icon(
              Icons.store_outlined,
              size: 24,
              color: _currentIndex == 3
                  ? AppTheme.accentColor
                  : AppTheme.textTertiary,
            ),
          ),
          label: 'Ma boutique',
        ),
      );
    }

    // Profil
    items.add(
      BottomNavigationBarItem(
        icon: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: _currentIndex == (isSeller ? 4 : 3)
                ? AppTheme.primaryColor.withOpacity(0.1)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            Icons.person,
            size: 24,
            color: _currentIndex == (isSeller ? 4 : 3)
                ? AppTheme.primaryColor
                : AppTheme.textTertiary,
          ),
        ),
        label: 'Profil',
      ),
    );

    return items;
  }
}
