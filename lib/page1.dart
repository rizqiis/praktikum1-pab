import 'package:flutter/material.dart';

class Page1 extends StatefulWidget {
  const Page1({super.key});
  @override State<Page1> createState() => _Page1State();
}

class _Page1State extends State<Page1> {
  int? _selGenreIdx; int _selMovieIdx = 0;
  final List<Map<String, dynamic>> _data = [
    {'name': 'Sci-Fi', 'pic': 'https://tse1.mm.bing.net/th/id/OIP.y7HW5iGcn3oMJ-SVIQLN0wHaDt?pid=Api&P=0&h=180', 'movies': ['Dune : Part Two (2024)', 'Oppenheimer(2023)', 'Parasite (2019)', 'The Godfather (1972)', 'The Dark Knight']},
    {'name': 'Comedy', 'pic': 'https://tse4.mm.bing.net/th/id/OIP.7dcYjtfwyY7l8XZRr7qB0AHaD4?pid=Api&P=0&h=180', 'movies': ['The Prestige (2006)', 'Free Guy (2021)', 'Barbie (2023)', 'Knives Out (2019)']},
    {'name': 'Drama', 'pic': 'https://tse1.mm.bing.net/th/id/OIP.-k6J6PMqZxU7sMifJcupQgHaEO?pid=Api&P=0&h=180', 'movies': ['Oppenheimer(2023)', 'The Godfather (1972)', 'Parasite (2019)']},
    {'name': 'Action', 'pic': 'https://tse3.mm.bing.net/th/id/OIP.LXb7wySpnj1Vw1XrQBlSggHaEO?pid=Api&P=0&h=180', 'movies': ['The Dark Knight', 'Inception (2010)', 'Mad Max: Fury Road (2015)']}
  ];

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 500;
    return Scaffold(
      backgroundColor: isMobile ? Colors.white : Colors.blueGrey[50],
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: isMobile ? double.infinity : 400),
          child: Container(
            margin: isMobile ? EdgeInsets.zero : const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            padding: const EdgeInsets.all(36),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(isMobile ? 0 : 50), boxShadow: isMobile ? null : const [BoxShadow(color: Colors.black12, blurRadius: 30, offset: Offset(0, 10))]),
            child: Column(
              children: [
                Row(children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.black),
                    onPressed: () => setState(() { if (_selGenreIdx != null) { _selGenreIdx = null; } else { Navigator.pop(context); } }),
                  ),
                  const Text('CINEFRAME', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                ]),
                const Divider(color: Colors.black12, thickness: 1),
                Expanded(child: _selGenreIdx == null ? _buildGrid() : _buildDetail()),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGrid() {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 0.72),
      itemCount: _data.length,
      itemBuilder: (context, i) => Column(children: [
        Expanded(child: Container(
          decoration: BoxDecoration(border: Border.all(color: Colors.black, width: 1.2), borderRadius: BorderRadius.circular(4)),
          clipBehavior: Clip.antiAlias, child: Image.network(_data[i]['pic'], width: double.infinity, fit: BoxFit.cover, errorBuilder: (c, e, s) => Container(color: Colors.grey[200])),
        )),
        const SizedBox(height: 8),
        MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: () => setState(() { _selGenreIdx = i; _selMovieIdx = 0; }),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 6),
              decoration: BoxDecoration(border: Border.all(color: Colors.black, width: 1.2), borderRadius: BorderRadius.circular(4)),
              alignment: Alignment.center,
              child: Text(_data[i]['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            ),
          ),
        ),
      ]),
    );
  }

  Widget _buildDetail() {
    final g = _data[_selGenreIdx!]; final movies = g['movies'] as List<String>;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Container(
        height: 140, decoration: BoxDecoration(border: Border.all(color: Colors.black, width: 1.2), borderRadius: BorderRadius.circular(4)),
        clipBehavior: Clip.antiAlias, child: Image.network(g['pic'], fit: BoxFit.cover, errorBuilder: (c, e, s) => Container(color: Colors.grey[200])),
      ),
      const SizedBox(height: 10),
      Expanded(child: ListView.separated(
        padding: EdgeInsets.zero, itemCount: movies.length,
        separatorBuilder: (c, i) => const Divider(color: Colors.black26, thickness: 1, height: 1),
        itemBuilder: (c, i) => ListTile(
          dense: true, contentPadding: const EdgeInsets.symmetric(horizontal: 8),
          title: Text(movies[i], style: TextStyle(fontSize: 14, fontWeight: _selMovieIdx == i ? FontWeight.bold : FontWeight.normal)),
          onTap: () => setState(() => _selMovieIdx = i),
        ),
      )),
      const SizedBox(height: 10),
      ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1E1E1E), foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 44), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)), elevation: 0),
        onPressed: () {}, child: const Text('WATCH TRAILER', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
      ),
      const SizedBox(height: 8),
      OutlinedButton(
        style: OutlinedButton.styleFrom(foregroundColor: Colors.black, side: const BorderSide(color: Colors.black, width: 1.2), minimumSize: const Size(double.infinity, 44), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4))),
        onPressed: () {}, child: const Text('MORE DETAILS', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
      ),
    ]);
  }
}
