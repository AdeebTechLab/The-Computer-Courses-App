import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/core.dart';

class BooksScreen extends StatefulWidget {
  const BooksScreen({super.key});

  @override
  State<BooksScreen> createState() => _BooksScreenState();
}

class _BooksScreenState extends State<BooksScreen> {
  int _selectedTab = 0;
  final _tabs = const ['All Books', 'Basic Computer', 'Office Work'];

  final _books = const [
    ('Basic Computer', 'Learn Fundamental Computer Skills', 'assets/images/books/OFFICE WORK IT.png', 'https://drive.google.com/drive/folders/15sA6LTlol20uAkg7Gt04LdtsXIzgaNtp'),
    ('Office Work (IT)', 'Learn Fundamental Computer Skills', 'assets/images/books/OFFICE WORK IT.png', 'https://drive.google.com/drive/folders/1Q-9ZjoQf8DvMosclBOSkgfjanNNmbBiW'),
    ('UI/UX Design', 'Learn Fundamental Computer Skills', 'assets/images/books/Ui Ux.png', 'https://drive.google.com/drive/folders/1Ku1MGlBRo7H0NloFV6UUYXWekbX2Za2B'),
    ('Digital Marketing', 'Learn Fundamental Computer Skills', 'assets/images/books/Digital Marketing.png', 'https://drive.google.com/drive/folders/1XUhCwR-ZUcDvhzegGMgCJbA6fCpOCJED'),
    ('Web Development', 'Learn Fundamental Computer Skills', 'assets/images/books/web Development.png', 'https://drive.google.com/drive/folders/1XaZ8YOjlZM2tmCTtQtRz2Ez3Xxas60-F'),
    ('Graphic Design', 'Learn Fundamental Computer Skills', '', 'https://drive.google.com/drive/folders/1XjkYR1kIckBAoEY0UxuICl7jNwlwDkhz'),
    ('SEO', 'Learn Fundamental Computer Skills', 'assets/images/books/seo.png', 'https://drive.google.com/drive/folders/1aasyg6osStQ5-nT_TsJ99Md_YspaIW_P'),
    ('Video Editing', 'Learn Fundamental Computer Skills', 'assets/images/books/Video Editing.png', 'https://drive.google.com/drive/folders/146kjbmvcQwOjny-JKl0OT9yR4fXIfJtC'),
    ('Truck Dispatching', 'Learn Fundamental Computer Skills', 'assets/images/books/Truck Dispatching.png', 'https://drive.google.com/drive/folders/1l1LJeKK_KsVQEde5hj35uf0m19kHFJCW'),
    ('Trading', 'Learn Fundamental Computer Skills', 'assets/images/books/Trading.png', 'https://drive.google.com/drive/folders/1k675uhh3QjlpB7YSqkgP2DyuhkZ-5RvT'),
    ('Taxation', 'Learn Fundamental Computer Skills', 'assets/images/books/Taxation.png', 'https://drive.google.com/drive/folders/1CFUz5R8Beg6heuwgc-ICCL8r7VX7aRaW'),
    ('Programming', 'Learn Fundamental Computer Skills', 'assets/images/books/Programming.png', 'https://drive.google.com/drive/folders/1xDez7qHhoTKiJIZHYgkcJsMv7Tk7MVqt'),
    ('Internet of Things (IoT)', 'Learn Fundamental Computer Skills', 'assets/images/books/Internet of Things (IoT).png', 'https://drive.google.com/drive/folders/1rR22yRSvH4ukoLIZgWFS1safwfB6RtQn'),
    ('Machine Learning', 'Learn Fundamental Computer Skills', 'assets/images/books/Machine Learning.png', 'https://drive.google.com/drive/folders/1M1wNMAFIgInEH7hZkEQ-SEUdsGN5wt8Q'),
    ('Cyber Security', 'Learn Fundamental Computer Skills', 'assets/images/books/Cyber Security.png', 'https://drive.google.com/drive/folders/1UDYUKlImu8KXSGvTXzOAJQzxlhvRPp7d'),
    ('Web Dev Without Coding', 'Learn Fundamental Computer Skills', 'assets/images/books/web devep without coding.png', 'https://drive.google.com/drive/folders/1fGo3qWR999KQ61mw6zTzuDs94A2Q3AfS'),
    ('App Dev Without Coding', 'Learn Fundamental Computer Skills', 'assets/images/books/APP DEVE WITHOUT CODING.jpeg', 'https://drive.google.com/drive/folders/1MEaGWzjN1xs7u5thlKcg521LJabBc8VD'),
    ('App Development', 'Learn Fundamental Computer Skills', 'assets/images/books/App dev with coding.png', 'https://drive.google.com/drive/folders/1-5pRQhRyyMDALwPAuAGYNc86YhgD5KeP'),
    ('Home Architecture', 'Learn Fundamental Computer Skills', 'assets/images/books/home architecture.png', 'https://drive.google.com/drive/folders/1U2E4-4PrPP33WpBYNleC5yBmAlybgEhP'),
    ('Youtuber Course', 'Learn Fundamental Computer Skills', 'assets/images/books/youtube.png', 'https://drive.google.com/drive/folders/1lk8hYEqpINef4Pi_9Ow_VdTpKLQ4xsn5'),
    ('E-commerce', 'Learn Fundamental Computer Skills', '', 'https://drive.google.com/drive/folders/1qFDtFVb6PlY49tHvxOSnojqj4ARFMX9T'),
    ('Software Development', 'Learn Fundamental Computer Skills', '', 'https://drive.google.com/drive/folders/1vObuZrkeyTNk4VVgf-GDQc9nP1mLln6s'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    _buildHeroBanner(),
                    const SizedBox(height: 16),
                    _buildSearchBar(),
                    const SizedBox(height: 14),
                    FilterTabBar(
                      tabs: _tabs,
                      selectedIndex: _selectedTab,
                      onTabChanged: (i) => setState(() => _selectedTab = i),
                    ),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'All Books (${_books.length})',
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {},
                            child: const Text(
                              'View All',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    ..._books.map(
                      (b) => BookCard(
                        title: b.$1,
                        subtitle: b.$2,
                        imageUrl: b.$3,
                        onViewNow: () {
                          context.push(
                            '/webview',
                            extra: {
                              'url': b.$4,
                              'title': b.$1,
                            },
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          const Spacer(),
          Column(
            children: [
              const Text(
                'The Computer Courses',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
              Text(
                'BAHAWALPUR, ISLAMABAD',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: AppColors.orange,
                ),
              ),
            ],
          ),
          const Spacer(),
        ],
      ),
    );
  }

  Widget _buildHeroBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.grey200),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Books',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Explore Our Collection Of Computer and Technology Books.',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.menu_book,
              size: 36,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search books...',
          prefixIcon: const Icon(Icons.search, color: AppColors.grey400),
          filled: true,
          fillColor: AppColors.grey100,
          contentPadding: const EdgeInsets.symmetric(vertical: 0),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
