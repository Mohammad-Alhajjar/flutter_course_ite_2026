import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/localization/l10n_extension.dart';
import '../../../books/domain/entities/book.dart';
import '../../../books/domain/entities/book_category.dart';
import '../../../books/presentation/cubit/books_catalog_cubit.dart';
import '../../../books/presentation/pages/book_catalog_page.dart';
import '../../../books/presentation/pages/book_details_page.dart';
import '../../../borrowing/presentation/cubit/borrowings_cubit.dart';
import '../../../borrowing/presentation/pages/borrowings_page.dart';
import '../../../profile/presentation/pages/profile_page.dart';
import '../cubit/home_cubit.dart';
import 'home_page.dart';

/// Main 4-tab Material 3 navigation shell matching `08_home_dashboard/code.html`.
class MainShellPage extends StatefulWidget {
  const MainShellPage({super.key, required this.onSignedOut});

  final VoidCallback onSignedOut;

  @override
  State<MainShellPage> createState() => _MainShellPageState();
}

class _MainShellPageState extends State<MainShellPage> {
  int _selectedIndex = 0;

  void _openCatalog({BookCategory? category}) {
    context.read<BooksCatalogCubit>().loadBooks(
      category: category,
      updateCategory: true,
    );
    setState(() => _selectedIndex = 1);
  }

  Future<void> _openBookDetails(Book book) async {
    final borrowed = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(builder: (_) => BookDetailsPage(book: book)),
    );
    if (borrowed == true && mounted) {
      await context.read<HomeCubit>().loadDashboard();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          HomePage(
            onOpenCatalog: () => _openCatalog(),
            onOpenCategory: (category) => _openCatalog(category: category),
            onOpenBorrowings: () {
              context.read<BorrowingsCubit>().loadBorrowings();
              setState(() => _selectedIndex = 2);
            },
            onOpenBook: _openBookDetails,
          ),
          BookCatalogPage(onOpenBook: _openBookDetails),
          const BorrowingsPage(),
          ProfilePage(onSignedOut: widget.onSignedOut),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
          if (index == 0) {
            context.read<HomeCubit>().loadDashboard();
          } else if (index == 1) {
            context.read<BooksCatalogCubit>().loadBooks();
          } else if (index == 2) {
            context.read<BorrowingsCubit>().loadBorrowings();
          }
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home_rounded),
            label: l10n.navHome,
          ),
          NavigationDestination(
            icon: const Icon(Icons.category_outlined),
            selectedIcon: const Icon(Icons.category_rounded),
            label: l10n.navExplore,
          ),
          NavigationDestination(
            icon: const Icon(Icons.auto_stories_outlined),
            selectedIcon: const Icon(Icons.auto_stories_rounded),
            label: l10n.navBorrowings,
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline_rounded),
            selectedIcon: const Icon(Icons.person_rounded),
            label: l10n.navProfile,
          ),
        ],
      ),
    );
  }
}
