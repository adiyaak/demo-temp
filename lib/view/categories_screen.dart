import 'package:cached_network_image/cached_network_image.dart';
import 'package:demo/models/categories_new_model.dart';
import 'package:demo/view_model/news_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final NewsViewModel newsViewModel = NewsViewModel();
  final DateFormat format = DateFormat('MMMM dd, yyyy');

  String categoryName = 'General';
  late Future<CategoriesNewsModel> categoriesFuture;

  final List<String> categoriesList = [
    'General',
    'Entertainment',
    'Health',
    'Sports',
    'Business',
    'Technology',
  ];

  @override
  void initState() {
    super.initState();
    categoriesFuture = newsViewModel.fetchCategoriesNewsApi(categoryName);
  }

  Future<void> _refresh() async {
    setState(() {
      categoriesFuture = newsViewModel.fetchCategoriesNewsApi(categoryName);
    });
    await categoriesFuture;
  }

  void _changeCategory(String newCategory) {
    if (categoryName == newCategory) return;
    setState(() {
      categoryName = newCategory;
      categoriesFuture = newsViewModel.fetchCategoriesNewsApi(categoryName);
    });
  }

  @override
  Widget build(BuildContext context) {
    // ignore: unused_local_variable
    final double width = MediaQuery.of(context).size.width;
    final double height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Categories'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          children: [
            SizedBox(
              height: 56,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: categoriesList.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final cat = categoriesList[index];
                  final isSelected = categoryName == cat;
                  return InkWell(
                    onTap: () => _changeCategory(cat),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.blue : Colors.grey.shade400,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Text(
                          cat,
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: RefreshIndicator(
                onRefresh: _refresh,
                child: FutureBuilder<CategoriesNewsModel>(
                  future: categoriesFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: SpinKitCircle(size: 50, color: Colors.blue),
                      );
                    } else if (snapshot.hasError) {
                      return ListView(
                        // allow pull-to-refresh when error
                        children: [
                          SizedBox(height: height * 0.1),
                          Center(child: Text('Error: ${snapshot.error}')),
                        ],
                      );
                    } else if (!snapshot.hasData ||
                        snapshot.data!.articles == null ||
                        snapshot.data!.articles!.isEmpty) {
                      return ListView(
                        // allow pull-to-refresh when no data
                        children: [
                          SizedBox(height: height * 0.1),
                          const Center(child: Text('No news found')),
                        ],
                      );
                    } else {
                      final articles = snapshot.data!.articles!;
                      return ListView.separated(
                        padding: const EdgeInsets.only(bottom: 16, top: 8),
                        itemCount: articles.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final article = articles[index];
                          final DateTime dateTime = DateTime.tryParse(
                                  article.publishedAt ?? '') ??
                              DateTime.now();
                          final formattedDate = format.format(dateTime);

                          return InkWell(
                            onTap: () {
                              // optional: open article.url in webview/browser
                            },
                            child: Card(
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 4.0),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                              elevation: 2,
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: CachedNetworkImage(
                                        imageUrl: article.urlToImage ?? '',
                                        height: 100,
                                        width: 120,
                                        fit: BoxFit.cover,
                                        placeholder: (c, u) => spinKit2,
                                        errorWidget: (c, u, e) =>
                                            const Icon(Icons.broken_image),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            article.title ?? '',
                                            maxLines: 3,
                                            overflow: TextOverflow.ellipsis,
                                            style: GoogleFonts.poppins(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Row(
                                            children: [
                                              Text(
                                                article.source?.name ?? '',
                                                style: GoogleFonts.poppins(
                                                  fontSize: 12,
                                                  color: Colors.black54,
                                                ),
                                              ),
                                              const SizedBox(width: 10),
                                              Text(
                                                formattedDate,
                                                style: GoogleFonts.poppins(
                                                  fontSize: 12,
                                                  color: Colors.black45,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 4),
                                          if ((article.description ?? '').isNotEmpty)
                                            Text(
                                              article.description ?? '',
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: GoogleFonts.poppins(
                                                fontSize: 13,
                                                color: Colors.black87,
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

final spinKit2 = const SpinKitFadingCircle(color: Colors.amber, size: 50);
