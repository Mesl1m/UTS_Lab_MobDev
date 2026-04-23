import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/movie.dart';

class DetailPage extends StatefulWidget {
  final Movie movie;
  DetailPage(this.movie);

  @override
  _DetailPageState createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  Movie? _detail;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchDetail();
  }

  Future<void> _fetchDetail() async {
    try {
      final url = Uri.parse(
        'http://www.omdbapi.com/?apikey=e41e42bf&i=${widget.movie.imdbId}&plot=full',
      );
      final res = await http.get(url);
      final data = jsonDecode(res.body);
      if (data['Response'] == 'True') {
        setState(() {
          _detail = Movie.fromJson(data);
          _isLoading = false;
        });
      } else {
        setState(() => _isLoading = false);
      }
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final m = _detail ?? widget.movie;

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFE040FB)),
              ),
            )
          : CustomScrollView(
              slivers: [
                // ── Hero Poster AppBar ──
                SliverAppBar(
                  expandedHeight: 420,
                  pinned: true,
                  backgroundColor: const Color(0xFF0D0D1A),
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new_rounded,
                        color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  flexibleSpace: FlexibleSpaceBar(
                    background: Stack(
                      fit: StackFit.expand,
                      children: [
                        // Poster image
                        m.poster.isNotEmpty
                            ? Image.network(m.poster, fit: BoxFit.cover)
                            : Container(color: Colors.grey[900]),

                        // Gradient overlay
                        Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.transparent,
                                Color(0xFF0D0D1A),
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              stops: [0.4, 1.0],
                            ),
                          ),
                        ),

                        // IMDb rating badge
                        if (m.rating.isNotEmpty && m.rating != 'N/A')
                          Positioned(
                            top: 60,
                            right: 16,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF5C518),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.star_rounded,
                                      color: Colors.black, size: 16),
                                  const SizedBox(width: 4),
                                  Text(
                                    m.rating,
                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),

                // ── Content ──
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title
                        Text(
                          m.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        // Year · Runtime · Language
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _chip(m.year, Icons.calendar_today_rounded),
                            _chip(m.runtime, Icons.timer_rounded),
                            _chip(m.language, Icons.language_rounded),
                            _chip(m.country, Icons.flag_rounded),
                          ],
                        ),

                        const SizedBox(height: 16),

                        // Genre tags
                        if (m.genre.isNotEmpty)
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: m.genre.split(', ').map((g) {
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFFE040FB),
                                      Color(0xFF7C4DFF)
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  g,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              );
                            }).toList(),
                          ),

                        const SizedBox(height: 24),

                        // Plot
                        const Text(
                          "Synopsis",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          m.plot.isNotEmpty ? m.plot : 'No description available.',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.75),
                            fontSize: 14,
                            height: 1.6,
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Director & Actors
                        _infoRow("Director", m.director, Icons.movie_creation_outlined),
                        const SizedBox(height: 12),
                        _infoRow("Cast", m.actors, Icons.people_alt_outlined),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  // Small info chip
  Widget _chip(String label, IconData icon) {
    if (label.isEmpty || label == 'N/A') return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white.withOpacity(0.12)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white54, size: 13),
          const SizedBox(width: 5),
          Text(label,
              style:
                  const TextStyle(color: Colors.white70, fontSize: 12)),
        ],
      ),
    );
  }

  // Director / Cast row
  Widget _infoRow(String label, String value, IconData icon) {
    if (value.isEmpty || value == 'N/A') return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFFE040FB), size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(
                        color: Colors.white54,
                        fontSize: 12,
                        fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(value,
                    style: const TextStyle(
                        color: Colors.white, fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}