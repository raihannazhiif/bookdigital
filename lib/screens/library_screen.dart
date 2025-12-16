import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/books_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/book_card.dart';
import '../widgets/loading_widget.dart';
import 'book_detail_screen.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({Key? key}) : super(key: key);

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadBooks();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadBooks() async {
    await context.read<BooksProvider>().fetchBooks();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Digital Library'),
        actions: [
          IconButton(
            icon: Icon(
              themeProvider.isDarkMode
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            onPressed: () {
              themeProvider.toggleTheme();
            },
            tooltip: 'Toggle Theme',
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'All Books', icon: Icon(Icons.library_books)),
            Tab(text: 'Favorites', icon: Icon(Icons.favorite)),
            Tab(text: 'Reading', icon: Icon(Icons.menu_book)),
          ],
        ),
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search books...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          context.read<BooksProvider>().setSearchQuery('');
                        },
                      )
                    : null,
              ),
              onChanged: (value) {
                context.read<BooksProvider>().setSearchQuery(value);
              },
            ),
          ),

          // Category Filter
          Consumer<BooksProvider>(
            builder: (context, booksProvider, child) {
              return SizedBox(
                height: 50,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: booksProvider.categories.length,
                  itemBuilder: (context, index) {
                    final category = booksProvider.categories[index];
                    final isSelected =
                        category == booksProvider.selectedCategory;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: FilterChip(
                        label: Text(category),
                        selected: isSelected,
                        onSelected: (selected) {
                          booksProvider.setCategory(category);
                        },
                      ),
                    );
                  },
                ),
              );
            },
          ),

          // Books List
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildBooksList(context, BookListType.all),
                _buildBooksList(context, BookListType.favorites),
                _buildBooksList(context, BookListType.reading),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBooksList(BuildContext context, BookListType type) {
    return Consumer<BooksProvider>(
      builder: (context, booksProvider, child) {
        if (booksProvider.isLoading) {
          return const LoadingWidget(message: 'Loading books...');
        }

        List<dynamic> books;
        switch (type) {
          case BookListType.all:
            books = booksProvider.books;
            break;
          case BookListType.favorites:
            books = booksProvider.favoriteBooks;
            break;
          case BookListType.reading:
            books = booksProvider.readingBooks;
            break;
        }

        if (books.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  type == BookListType.all
                      ? Icons.library_books_outlined
                      : type == BookListType.favorites
                          ? Icons.favorite_border
                          : Icons.menu_book_outlined,
                  size: 80,
                  color: Colors.grey,
                ),
                const SizedBox(height: 16),
                Text(
                  type == BookListType.all
                      ? 'No books found'
                      : type == BookListType.favorites
                          ? 'No favorite books yet'
                          : 'No books currently reading',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.grey,
                      ),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: _loadBooks,
          child: GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.65,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: books.length,
            itemBuilder: (context, index) {
              final book = books[index];
              return BookCard(
                book: book,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BookDetailScreen(book: book),
                    ),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}

enum BookListType { all, favorites, reading }