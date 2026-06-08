import 'package:flutter/material.dart';
import 'artist.dart';
import 'artist_profile_page.dart';
import 'main_header.dart';
import 'dart:async';
import 'package:flutter/gestures.dart';


void main() {
  runApp(const DesignerPlatformApp());
}

class DesignerPlatformApp extends StatelessWidget {
  const DesignerPlatformApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Designer Platform Paula',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Arial',
        scaffoldBackgroundColor: const Color(0xFFF7F4EF),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7C3AED),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String search = '';
  String selectedTag = 'All';

  List<String> get allTags {
    final tags = artists.expand((a) => a.tags).toSet().toList();
    return ['All', ...tags];
  }

  List<Artist> get filteredArtists {
    return artists.where((artist) {
      final matchesSearch =
          artist.name.toLowerCase().contains(search.toLowerCase()) ||
              artist.role.toLowerCase().contains(search.toLowerCase()) ||
              artist.tags.any(
                (tag) => tag.toLowerCase().contains(search.toLowerCase()),
              );

      final matchesTag =
          selectedTag == 'All' || artist.tags.contains(selectedTag);

      return matchesSearch && matchesTag;
    }).toList();
  }

  bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < 750;
  }

  @override
  Widget build(BuildContext context) {
    final mobile = isMobile(context);

    return Scaffold(
      endDrawer: const RightMenuDrawer(),
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: IgnorePointer(
              child: Container(
                height: 180,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0x22000000),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),

          SafeArea(
            child: Builder(
              builder: (context) {
                return ScrollConfiguration(
                  behavior: const SmoothScrollBehavior(),
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    children: [
                      MainHeader(
                        mobile: mobile,
                        onOpenDrawer: () {
                          Scaffold.of(context).openEndDrawer();
                        },
                      ),
                      HeroSection(mobile: mobile),
                      SearchAndFilters(
                        tags: allTags,
                        selectedTag: selectedTag,
                        onSearchChanged: (value) {
                          setState(() => search = value);
                        },
                        onTagSelected: (tag) {
                          setState(() => selectedTag = tag);
                        },
                      ),
                      ArtistGrid(
                        artists: filteredArtists,
                        mobile: mobile,
                      ),
                      const Footer(),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
class HeroSection extends StatefulWidget {
  final bool mobile;

  const HeroSection({super.key, required this.mobile});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection> {
  int currentSlide = 0;
  Timer? timer;

final List<HeroSlideData> slides = const [
  HeroSlideData(
    smallLabel: 'Za autore',
    title: 'Tvoji radovi. Tvoj stil. Tvoj pristup.',
    description: 'Izgradi portfolio koji predstavlja tebe.',
    icon: Icons.brush_rounded,
    color: Color(0xFFEDE9FE),
    accentColor: Color(0xFF7C3AED),
  ),
  HeroSlideData(
    smallLabel: 'Za posjetitelje',
    title: 'Pronađi nešto po svom ukusu.',
    description: 'Istražite radove hrvatskih autora.',
    icon: Icons.search_rounded,
    color: Color(0xFFFFEDD5),
    accentColor: Color(0xFFF97316),
  ),
  HeroSlideData(
    smallLabel: 'Dizajn • Ilustracija • Brending',
    title: 'Otkrij autore za svoj sljedeći projekt.',
    description:
        'Pregledaj profile, stilove, usluge i cijene autora na jednom mjestu.',
    icon: Icons.dashboard_customize_rounded,
    color: Color(0xFFDCFCE7),
    accentColor: Color(0xFF16A34A),
  ),
];

  @override
  void initState() {
    super.initState();

    timer = Timer.periodic(const Duration(seconds: 10), (_) {
      nextSlide();
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  void nextSlide() {
    setState(() {
      currentSlide = (currentSlide + 1) % slides.length;
    });
  }

  void previousSlide() {
    setState(() {
      currentSlide = (currentSlide - 1 + slides.length) % slides.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final slide = slides[currentSlide];

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: widget.mobile ? 20 : 60,
        vertical: 30,
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 450),
            child: Container(
              key: ValueKey(currentSlide),
              padding: EdgeInsets.all(widget.mobile ? 28 : 46),
              decoration: BoxDecoration(
                color: slide.color,
                borderRadius: BorderRadius.circular(32),
              ),
              child: widget.mobile
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        HeroText(slide: slide),
                        const SizedBox(height: 28),
                        HeroVisual(slide: slide),
                      ],
                    )
                  : Row(
                      children: [
                        Expanded(child: HeroText(slide: slide)),
                        const SizedBox(width: 40),
                        Expanded(child: HeroVisual(slide: slide)),
                      ],
                    ),
            ),
          ),

          Positioned(
            left: 12,
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: IconButton(
                onPressed: previousSlide,
                icon: const Icon(Icons.chevron_left),
              ),
            ),
          ),

          Positioned(
            right: 12,
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: IconButton(
                onPressed: nextSlide,
                icon: const Icon(Icons.chevron_right),
              ),
            ),
          ),

          Positioned(
            bottom: 18,
            child: Row(
              children: List.generate(slides.length, (index) {
                final selected = index == currentSlide;

                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: selected ? 22 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: selected ? slide.accentColor : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

class HeroSlideData {
  final String smallLabel;
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final Color accentColor;

  const HeroSlideData({
    required this.smallLabel,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.accentColor,
  });
}

class HeroText extends StatelessWidget {
  final HeroSlideData slide;

  const HeroText({
    super.key,
    required this.slide,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(40),
          ),
          child: Text(slide.smallLabel),
        ),
        const SizedBox(height: 20),
        Text(
          slide.title,
          style: const TextStyle(
            fontSize: 46,
            height: 1.05,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 18),
        Text(
          slide.description,
          style: const TextStyle(
            fontSize: 18,
            height: 1.5,
            color: Color(0xFF4B5563),
          ),
        ),
      ],
    );
  }
}

class HeroVisual extends StatelessWidget {
  final HeroSlideData slide;

  const HeroVisual({
    super.key,
    required this.slide,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 280,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Center(
        child: Icon(
          slide.icon,
          size: 110,
          color: slide.accentColor,
        ),
      ),
    );
  }
}



class SearchAndFilters extends StatelessWidget {
  final List<String> tags;
  final String selectedTag;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<String> onTagSelected;

  const SearchAndFilters({
    super.key,
    required this.tags,
    required this.selectedTag,
    required this.onSearchChanged,
    required this.onTagSelected,
  });

  @override
  Widget build(BuildContext context) {
    final mobile = MediaQuery.of(context).size.width < 750;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        mobile ? 20 : 60,
        20,
        mobile ? 20 : 60,
        20,
      ),
      child: Column(
        children: [
          TextField(
            onChanged: onSearchChanged,
            decoration: InputDecoration(
              hintText: 'Pretraži autore, ilustratore, logotipe, UI/UX...',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: tags.map((tag) {
              final selected = tag == selectedTag;

              return ChoiceChip(
                label: Text(tag),
                selected: selected,
                onSelected: (_) => onTagSelected(tag),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class ArtistGrid extends StatelessWidget {
  final List<Artist> artists;
  final bool mobile;

  const ArtistGrid({
    super.key,
    required this.artists,
    required this.mobile,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: mobile ? 20 : 60,
        vertical: 24,
      ),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: artists.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: mobile ? 1 : 4,
          crossAxisSpacing: 22,
          mainAxisSpacing: 22,
          childAspectRatio: mobile ? 1.25 : 0.8,
        ),
        itemBuilder: (context, index) {
          return ArtistCard(artist: artists[index]);
        },
      ),
    );
  }
}

class ArtistCard extends StatelessWidget {
  final Artist artist;

  const ArtistCard({super.key, required this.artist});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(26),
      onTap: () {
        showDialog(
          context: context,
          builder: (_) => ArtistProfileDialog(artist: artist),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(26),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 95,
                  decoration: BoxDecoration(
                    color: artist.color,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.auto_awesome_rounded,
                      size: 42,
                      color: Colors.white,
                    ),
                  ),
                ),
                Positioned(
                  left: 14,
                  bottom: -32,
                  child: CircleAvatar(
                    radius: 36,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 31,
                      backgroundColor: artist.color,
                      child: Text(
                        artist.name.substring(0, 1),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 42),
            Text(
              artist.name,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
              ),
            ),
            Text(
              artist.role,
              style: const TextStyle(color: Color(0xFF6B7280)),
            ),
            const SizedBox(height: 10),
            Text(
              artist.specialty,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Text(
              artist.bio,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const Spacer(),
            Text(
              artist.price,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
class ArtistProfileDialog extends StatelessWidget {
  final Artist artist;

  const ArtistProfileDialog({super.key, required this.artist});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF7F4EF),
            borderRadius: BorderRadius.circular(28),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      height: 170,
                      color: artist.color,
                      child: Center(
                        child: Icon(
                          Icons.palette_rounded,
                          size: 90,
                          color: Colors.white.withOpacity(0.85),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 32,
                      bottom: -45,
                      child: CircleAvatar(
                        radius: 52,
                        backgroundColor: Colors.white,
                        child: CircleAvatar(
                          radius: 45,
                          backgroundColor: artist.color,
                          child: Text(
                            artist.name.substring(0, 1),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 42,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                Padding(
                  padding: const EdgeInsets.fromLTRB(32, 58, 32, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        artist.name,
                        style: const TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text(
                        artist.role,
                        style: const TextStyle(
                          color: Color(0xFF7C3AED),
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 22),

                      const Text(
                        'Po čemu je prepoznatljiv',
                        style: TextStyle(fontWeight: FontWeight.w900),
                      ),
                      const SizedBox(height: 6),
                      Text(artist.specialty),

                      const SizedBox(height: 18),

                      const Text(
                        'Kratko predstavljanje',
                        style: TextStyle(fontWeight: FontWeight.w900),
                      ),
                      const SizedBox(height: 6),
                      Text(artist.bio),

                      const SizedBox(height: 18),

                      Text(
                        'Cijena usluge: ${artist.price}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),

                      const SizedBox(height: 18),

                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: artist.tags.map((tag) {
                          return Chip(label: Text(tag));
                        }).toList(),
                      ),

                      const SizedBox(height: 24),

                      const Text(
                        'Pregked portfolia',
                        style: TextStyle(fontWeight: FontWeight.w900),
                      ),
                      const SizedBox(height: 12),

                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: List.generate(4, (index) {
                          return Container(
                            width: 145,
                            height: 100,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Icon(
                              Icons.image_rounded,
                              color: artist.color,
                              size: 38,
                            ),
                          );
                        }),
                      ),

                      const SizedBox(height: 28),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Zatvori'),
                          ),
                          const SizedBox(width: 10),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      ArtistProfilePage(artist: artist),
                                ),
                              );
                            },
                            child: const Text('Otvori profil'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
class RightMenuDrawer extends StatelessWidget {
  const RightMenuDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFFF7F4EF),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ListView(
            children: [
              const Text(
                'Izbornik',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 30),
              DrawerButtonItem(
                icon: Icons.login_rounded,
                title: 'Prijava',
                subtitle: 'Prijava autora ili administratora',
                onTap: () {},
              ),
              DrawerButtonItem(
                icon: Icons.person_add_alt_1_rounded,
                title: 'Registracija',
                subtitle: 'Izrada korisničkog računa',
                onTap: () {},
              ),
              DrawerButtonItem(
                icon: Icons.brush_rounded,
                title: 'Registracija autora',
                subtitle: 'Prijavi se kao autor',
                onTap: () {},
              ),
              DrawerButtonItem(
                icon: Icons.info_outline_rounded,
                title: 'Informacije',
                subtitle: 'O platformi',
                onTap: () {},
              ),
              const SizedBox(height: 30),
              const Divider(),
              const SizedBox(height: 20),
              const Text(
                'Demo verzija',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Prijava i registracija trenutno služe kao prikaz. Kasnije će biti povezane s Google prijavom i profilima autora.',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DrawerButtonItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const DrawerButtonItem({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF7C3AED)),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: onTap,
      ),
    );
  }
}

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 40),
      padding: const EdgeInsets.all(30),
      color: const Color(0xFF111827),
      child: const Center(
        child: Text(
          'Platforma za autore © 2026',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
class SmoothScrollBehavior extends ScrollBehavior {
  const SmoothScrollBehavior();

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const BouncingScrollPhysics();
  }

  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.trackpad,
      };
}