import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

const green = Color(0xFF0AAE36);
const darkGreen = Color(0xFF087C2A);
const blue = Color(0xFF173FE5);
const orange = Color(0xFFFF9800);

void main() => runApp(const RubavuMediaTvApp());

class RubavuMediaTvApp extends StatelessWidget {
  const RubavuMediaTvApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RUBAVU MEDIA TV',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: green),
        fontFamily: 'Roboto',
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int index = 0;
  final pages = const [
    HomeTab(),
    VideosTab(),
    NewsTab(),
    PhotosTab(),
    MoreTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: pages[index]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => index = i),
        indicatorColor: green.withOpacity(.16),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Ahabanza'),
          NavigationDestination(icon: Icon(Icons.play_circle_outline), selectedIcon: Icon(Icons.play_circle), label: 'Videos'),
          NavigationDestination(icon: Icon(Icons.article_outlined), selectedIcon: Icon(Icons.article), label: 'Amakuru'),
          NavigationDestination(icon: Icon(Icons.photo_library_outlined), selectedIcon: Icon(Icons.photo_library), label: 'Amafoto'),
          NavigationDestination(icon: Icon(Icons.more_horiz), label: 'Ibindi'),
        ],
      ),
    );
  }
}

class AppHeader extends StatelessWidget {
  final VoidCallback? onSearch;
  const AppHeader({super.key, this.onSearch});
  @override
  Widget build(BuildContext context) {
    return Container(
      color: green,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(children: [
        ClipRRect(borderRadius: BorderRadius.circular(10), child: Image.asset('assets/logo.jpg', width: 46, height: 46, fit: BoxFit.cover)),
        const SizedBox(width: 10),
        const Expanded(child: Text('RUBAVU MEDIA TV', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900))),
        IconButton(onPressed: onSearch, icon: const Icon(Icons.search, color: Colors.white)),
      ]),
    );
  }
}

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(slivers: [
      SliverToBoxAdapter(child: AppHeader(onSearch: () {})),
      SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(16, 16, 16, 8), child: _HeroCard())),
      const SliverToBoxAdapter(child: SectionTitle(title: 'Amakuru mashya')),
      SliverToBoxAdapter(child: SizedBox(height: 180, child: ListView.separated(padding: const EdgeInsets.symmetric(horizontal: 16), scrollDirection: Axis.horizontal, itemCount: 4, separatorBuilder: (_, __) => const SizedBox(width: 12), itemBuilder: (_, i) => NewsCard(index: i)))),
      const SliverToBoxAdapter(child: SectionTitle(title: 'Videos za RUBAVU MEDIA TV')),
      SliverList(delegate: SliverChildBuilderDelegate((_, i) => VideoTile(index: i), childCount: 3)),
      const SliverToBoxAdapter(child: SizedBox(height: 16)),
    ]);
  }
}

class _HeroCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
    height: 190,
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(18), gradient: const LinearGradient(colors: [darkGreen, green, blue], begin: Alignment.topLeft, end: Alignment.bottomRight)),
    child: Stack(children: [
      Positioned(right: -20, top: -25, child: Opacity(opacity: .22, child: Image.asset('assets/logo.jpg', width: 190, height: 190))),
      const Padding(padding: EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
        Text('RUBAVU MEDIA TV', style: TextStyle(color: Colors.white, fontSize: 27, fontWeight: FontWeight.w900)),
        SizedBox(height: 5), Text('Igihe cyose, aho hose…', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w600)),
        SizedBox(height: 18), Text('Amakuru • Videos • Amafoto • Live', style: TextStyle(color: Colors.white70, fontSize: 13)),
      ])),
    ]),
  );
}

class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle({super.key, required this.title});
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.fromLTRB(16, 20, 16, 10), child: Row(children: [Container(width: 5, height: 25, decoration: BoxDecoration(color: green, borderRadius: BorderRadius.circular(5))), const SizedBox(width: 8), Expanded(child: Text(title, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800)))]));
}

class NewsCard extends StatelessWidget {
  final int index;
  const NewsCard({super.key, required this.index});
  @override
  Widget build(BuildContext context) => SizedBox(width: 230, child: Card(clipBehavior: Clip.antiAlias, elevation: 2, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Expanded(child: Container(color: [blue, orange, green, Colors.deepPurple][index], child: const Center(child: Icon(Icons.article, color: Colors.white, size: 48)))),
    Padding(padding: const EdgeInsets.all(9), child: Text(['Amakuru mashya ya Rubavu', 'Inkuru z’igihugu', 'Imikino n’imyidagaduro', 'Amakuru y’itorero'][index], maxLines: 2, style: const TextStyle(fontWeight: FontWeight.w700))),
  ]));
}

class VideoTile extends StatelessWidget {
  final int index;
  const VideoTile({super.key, required this.index});
  Future<void> openChannel() async { await launchUrl(Uri.parse('https://youtube.com/@rubavumediatv?si=TzdmNjobzZbjbq7Q'), mode: LaunchMode.externalApplication); }
  @override
  Widget build(BuildContext context) => Card(margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5), child: ListTile(leading: Container(width: 92, height: 58, decoration: BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.circular(8)), child: const Icon(Icons.play_arrow, color: Colors.white, size: 35)), title: Text(['RUBAVU MEDIA TV – Video nshya', 'Amakuru agezweho', 'Live na gahunda zacu'][index], maxLines: 2, style: const TextStyle(fontWeight: FontWeight.w700)), subtitle: const Text('Reba kuri YouTube'), trailing: const Icon(Icons.chevron_right), onTap: openChannel));
}

class VideosTab extends StatelessWidget { const VideosTab({super.key}); @override Widget build(BuildContext context) => ListView(children: [const AppHeader(), const SectionTitle(title: 'Videos'), ...List.generate(8, (i) => VideoTile(index: i % 3))]); }
class NewsTab extends StatelessWidget { const NewsTab({super.key}); @override Widget build(BuildContext context) => ListView(children: [const AppHeader(), const SectionTitle(title: 'Amakuru'), ...List.generate(8, (i) => ListTile(leading: CircleAvatar(backgroundColor: green.withOpacity(.15), child: const Icon(Icons.article, color: green)), title: Text('Inkuru ya RUBAVU MEDIA TV ${i + 1}', style: const TextStyle(fontWeight: FontWeight.w700)), subtitle: const Text('Amakuru azashyirwa hano...'), trailing: const Icon(Icons.chevron_right)))]); }
class PhotosTab extends StatelessWidget { const PhotosTab({super.key}); @override Widget build(BuildContext context) => GridView.builder(padding: const EdgeInsets.all(12), itemCount: 12, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 10), itemBuilder: (_, i) => Container(decoration: BoxDecoration(color: [green, blue, orange][i % 3], borderRadius: BorderRadius.circular(14)), child: const Icon(Icons.image, color: Colors.white, size: 48))); }
class MoreTab extends StatelessWidget { const MoreTab({super.key}); Future<void> _contact() async { await launchUrl(Uri.parse('https://youtube.com/@rubavumediatv?si=TzdmNjobzZbjbq7Q'), mode: LaunchMode.externalApplication); } @override Widget build(BuildContext context) => ListView(children: [const AppHeader(), const SizedBox(height: 15), Center(child: ClipOval(child: Image.asset('assets/logo.jpg', width: 150, height: 150, fit: BoxFit.cover))), const SizedBox(height: 12), const Center(child: Text('RUBAVU MEDIA TV', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900))), const Center(child: Text('Igihe cyose, aho hose…')), const SizedBox(height: 20), ListTile(leading: const Icon(Icons.live_tv, color: Colors.red), title: const Text('Live TV'), onTap: _contact), ListTile(leading: const Icon(Icons.info, color: blue), title: const Text('About Us'), onTap: () {}), ListTile(leading: const Icon(Icons.phone, color: green), title: const Text('Contact Us'), onTap: _contact)]); }
