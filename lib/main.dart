import 'package:flutter/material.dart';
import 'artist.dart';
import 'artist_profile_page.dart';
import 'main_header.dart';
import 'dart:async';
import 'package:flutter/gestures.dart';
import 'auth_state.dart';
import 'login_page.dart';
import 'register_page.dart';
import 'artist_registration_page.dart';

void main() {
  runApp(const DesignerPlatformApp());
}

class DesignerPlatformApp extends StatelessWidget {
  const DesignerPlatformApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Platforma autora',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Arial',
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Color(0xFF334155), height: 1.45),
          bodySmall: TextStyle(color: Color(0xFF64748B), height: 1.4),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF7C3AED),
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
        ),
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
  String selectedTag = 'Svi';

  final ScrollController scrollController = ScrollController();
  final GlobalKey howItWorksKey = GlobalKey();

  void refreshAuthState() {
    setState(() {});
  }


  void scrollToHowItWorks() {
    scrollController.animateTo(
      scrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOutCubic,
    );
  }
  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }
  List<String> get allTags {
    final tags = artists.expand((a) => a.tags).toSet().toList();
    return ['Svi', ...tags];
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
          selectedTag == 'Svi' || artist.tags.contains(selectedTag);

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
      endDrawer: RightMenuDrawer(
        onInfoPressed: scrollToHowItWorks,
        onAuthChanged: refreshAuthState,
      ),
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
                    controller: scrollController,
                    physics: const BouncingScrollPhysics(),
                    children: [
                      MainHeader(
                        mobile: mobile,
                        onOpenDrawer: () {
                          Scaffold.of(context).openEndDrawer();
                        },
                        onHowItWorksPressed: scrollToHowItWorks,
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
                      SectionTitle(
                        title: 'Istaknuti autori',
                        description:
                            'Pregledaj odabrane autore i pronađi stil koji odgovara tvojem projektu.',
                        mobile: mobile,
                      ),

                      ArtistGrid(
                        artists: filteredArtists.take(16).toList(),
                        mobile: mobile,
                      ),

                      ShowAllArtistsButton(mobile: mobile),
                      HowItWorksSection(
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
    smallLabel: 'Dizajn • Ilustracija • Vizualni identitet',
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
          style: TextStyle(
            fontSize: MediaQuery.of(context).size.width < 750 ? 34 : 46,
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
              hintText: 'Pretraži autore, usluge ili stilove...',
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
                selectedColor: const Color(0xFFEDE9FE),
                backgroundColor: Colors.white,
                side: BorderSide(color: selected ? const Color(0xFFC4B5FD) : const Color(0xFFE2E8F0)),
                labelStyle: TextStyle(
                  color: selected ? const Color(0xFF6D28D9) : const Color(0xFF475569),
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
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
  const ArtistGrid({super.key, required this.artists, required this.mobile});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: mobile ? 20 : 60, vertical: 24),
      child: LayoutBuilder(builder: (context, constraints) {
        if (artists.isEmpty) {
          return Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
            child: const Column(children: [
              Icon(Icons.search_off_rounded, size: 36, color: Color(0xFF7C3AED)),
              SizedBox(height: 12),
              Text('Nema pronađenih autora.', style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 6),
              Text('Pokušaj s drugim pojmom ili odaberi kategoriju „Svi”.', textAlign: TextAlign.center),
            ]),
          );
        }
        final columns = constraints.maxWidth >= 1120 ? 4 : constraints.maxWidth >= 820 ? 3 : constraints.maxWidth >= 540 ? 2 : 1;
        final width = (constraints.maxWidth - (columns - 1) * 22) / columns;
        return Wrap(
          spacing: 22,
          runSpacing: 22,
          children: artists.map((artist) => SizedBox(width: width, child: ArtistCard(artist: artist))).toList(),
        );
      }),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  final String description;
  final bool mobile;

  const SectionTitle({
    super.key,
    required this.title,
    required this.description,
    required this.mobile,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        mobile ? 20 : 60,
        35,
        mobile ? 20 : 60,
        10,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: mobile ? 30 : 40,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 10),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Text(
              description,
              style: const TextStyle(
                fontSize: 17,
                height: 1.5,
                color: Color(0xFF4B5563),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ShowAllArtistsButton extends StatelessWidget {
  final bool mobile;

  const ShowAllArtistsButton({
    super.key,
    required this.mobile,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        mobile ? 20 : 60,
        5,
        mobile ? 20 : 60,
        50,
      ),
      child: Center(
        child: ElevatedButton.icon(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const AllArtistsPage(),
              ),
            );
          },
          icon: const Icon(Icons.grid_view_rounded),
          label: const Text('Prikaži sve autore'),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(
              horizontal: 28,
              vertical: 18,
            ),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

class HowItWorksSection extends StatelessWidget {
  final bool mobile;

  const HowItWorksSection({
    super.key,
    required this.mobile,
  });

  @override
  Widget build(BuildContext context) {
    final steps = [
      {
        'icon': Icons.search_rounded,
        'title': 'Pronađi autora',
        'text':
            'Pretraži autore prema stilu, kategoriji, usluzi ili vrsti projekta koji ti treba.',
      },
      {
        'icon': Icons.person_search_rounded,
        'title': 'Pregledaj profil',
        'text':
            'Otvori profil autora, pogledaj opis, cijene, vještine i primjere radova.',
      },
      {
        'icon': Icons.mail_outline_rounded,
        'title': 'Kontaktiraj autora',
        'text':
            'Kada pronađeš autora koji ti odgovara, pošalji upit i dogovori detalje projekta.',
      },
    ];

    return Container(
      margin: EdgeInsets.fromLTRB(
        mobile ? 20 : 60,
        20,
        mobile ? 20 : 60,
        40,
      ),
      padding: EdgeInsets.all(mobile ? 24 : 40),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Kako funkcionira?',
            style: TextStyle(
              fontSize: mobile ? 30 : 40,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Platforma pomaže posjetiteljima da jednostavno pronađu autore, a autorima daje prostor za predstavljanje radova, stila i usluga.',
            style: TextStyle(
              fontSize: 17,
              height: 1.5,
              color: Color(0xFF4B5563),
            ),
          ),
          const SizedBox(height: 30),
          mobile
              ? Column(
                  children: steps.map((step) {
                    return HowItWorksCard(
                      icon: step['icon'] as IconData,
                      title: step['title'] as String,
                      text: step['text'] as String,
                    );
                  }).toList(),
                )
              : Row(
                  children: steps.map((step) {
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(right: 16),
                        child: HowItWorksCard(
                          icon: step['icon'] as IconData,
                          title: step['title'] as String,
                          text: step['text'] as String,
                        ),
                      ),
                    );
                  }).toList(),
                ),
        ],
      ),
    );
  }
}

class HowItWorksCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String text;

  const HowItWorksCard({
    super.key,
    required this.icon,
    required this.title,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F4EF),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xFF7C3AED),
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(height: 18),
          Text(
            title,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            text,
            style: const TextStyle(
              height: 1.45,
              color: Color(0xFF4B5563),
            ),
          ),
        ],
      ),
    );
  }
}

class AllArtistsPage extends StatefulWidget {
  const AllArtistsPage({super.key});

  @override
  State<AllArtistsPage> createState() => _AllArtistsPageState();
}

class _AllArtistsPageState extends State<AllArtistsPage> {
  String search = '';
  String selectedTag = 'Svi';

  List<String> get allTags {
    final tags = artists.expand((a) => a.tags).toSet().toList();
    return ['Svi', ...tags];
  }

  List<Artist> get filteredArtists {
    return artists.where((artist) {
      final query = search.toLowerCase();

      final matchesSearch =
          artist.name.toLowerCase().contains(query) ||
          artist.role.toLowerCase().contains(query) ||
          artist.bio.toLowerCase().contains(query) ||
          artist.tags.any((tag) => tag.toLowerCase().contains(query));

      final matchesTag =
          selectedTag == 'Svi' || artist.tags.contains(selectedTag);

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
      backgroundColor: const Color(0xFFF7F4EF),
      appBar: AppBar(
        title: const Text('Svi autori'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(
              mobile ? 20 : 60,
              35,
              mobile ? 20 : 60,
              10,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pretraži sve autore',
                  style: TextStyle(
                    fontSize: mobile ? 32 : 44,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Ovdje možeš pregledati sve autore na platformi i filtrirati ih prema području rada.',
                  style: TextStyle(
                    fontSize: 17,
                    height: 1.5,
                    color: Color(0xFF4B5563),
                  ),
                ),
              ],
            ),
          ),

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

          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

class ArtistCard extends StatefulWidget {
  final Artist artist;
  const ArtistCard({super.key, required this.artist});

  @override
  State<ArtistCard> createState() => _ArtistCardState();
}

class _ArtistCardState extends State<ArtistCard> {
  bool highlighted = false;

  @override
  Widget build(BuildContext context) {
    final artist = widget.artist;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: highlighted ? const Color(0xFFC4B5FD) : const Color(0xFFE7E5E4)),
        boxShadow: [BoxShadow(
          color: const Color(0xFF4C1D95).withOpacity(highlighted ? 0.10 : 0.03),
          blurRadius: highlighted ? 24 : 12,
          offset: const Offset(0, 6),
        )],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(24),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onHover: (value) => setState(() => highlighted = value),
          onFocusChange: (value) => setState(() => highlighted = value),
          onTap: () => showDialog(context: context, builder: (_) => ArtistProfileDialog(artist: artist)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 110,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [artist.color.withOpacity(0.18), artist.color.withOpacity(0.42)],
                    ),
                  ),
                  child: Center(child: CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Text(artist.name.substring(0, 1), style: const TextStyle(
                      color: Color(0xFF1E293B), fontSize: 26, fontWeight: FontWeight.w800,
                    )),
                  )),
                ),
                const SizedBox(height: 18),
                Text(artist.name, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
                const SizedBox(height: 4),
                Text(artist.role, style: const TextStyle(fontSize: 13, color: Color(0xFF6D28D9), fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                Text(artist.specialty, style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                Text(artist.bio, maxLines: 3, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 13, color: Color(0xFF64748B))),
                const SizedBox(height: 16),
                Wrap(spacing: 6, runSpacing: 6, children: artist.tags.take(2).map((tag) => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(color: const Color(0xFFF5F3FF), borderRadius: BorderRadius.circular(8)),
                  child: Text(tag, style: const TextStyle(fontSize: 11, color: Color(0xFF6D28D9))),
                )).toList()),
                const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Divider(height: 1, color: Color(0xFFF1F0F4))),
                Row(children: [
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const Text('Cijena usluge', style: TextStyle(fontSize: 11, color: Color(0xFF64748B))),
                    Text(artist.price, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xFF1E293B))),
                  ])),
                  const Text('Pogledaj', style: TextStyle(color: Color(0xFF6D28D9), fontWeight: FontWeight.w700)),
                  const SizedBox(width: 4),
                  const Icon(Icons.arrow_forward_rounded, size: 18, color: Color(0xFF6D28D9)),
                ]),
              ],
            ),
          ),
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
            child: SingleChildScrollView(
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
                        'Pregled portfolia',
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
      ),
    );
  }
}
class RightMenuDrawer extends StatelessWidget {
  final VoidCallback onInfoPressed;
  final VoidCallback onAuthChanged;

  const RightMenuDrawer({
    super.key,
    required this.onInfoPressed,
    required this.onAuthChanged,
  });

  Future<void> openPage(
    BuildContext context,
    Widget page,
  ) async {
    Navigator.pop(context);

    final changed = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );

    if (changed == true) {
      onAuthChanged();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFFF7F4EF),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ListView(
            children: [
              Row(
                children: [
                  const Text(
                    'Izbornik',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const Spacer(),
                  if (AuthState.isLoggedIn)
                    CircleAvatar(
                      backgroundColor: const Color(0xFF7C3AED),
                      child: Text(
                        AuthState.username!.substring(0, 1).toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),

              const SizedBox(height: 30),

              if (!AuthState.isLoggedIn) ...[
                DrawerButtonItem(
                  icon: Icons.login_rounded,
                  title: 'Prijava',
                  subtitle: 'Demo prijava: admin / admin',
                  onTap: () {
                    openPage(context, const LoginPage());
                  },
                ),
                DrawerButtonItem(
                  icon: Icons.person_add_alt_1_rounded,
                  title: 'Registracija',
                  subtitle: 'Izrada korisničkog računa',
                  onTap: () {
                    openPage(context, const RegisterPage());
                  },
                ),
                DrawerButtonItem(
                  icon: Icons.brush_rounded,
                  title: 'Registracija autora',
                  subtitle: 'Prvo izradi račun, zatim ispuni profil autora',
                  onTap: () {
                    openPage(
                      context,
                      const RegisterPage(
                        goToArtistAfterRegister: true,
                      ),
                    );
                  },
                ),
              ] else ...[
                Text(
                  'Prijavljen kao ${AuthState.username}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 18),

                if (AuthState.isAdmin)
                  DrawerButtonItem(
                    icon: Icons.brush_rounded,
                    title: 'Postani autor',
                    subtitle: 'Ispuni profil autora',
                    onTap: () {
                      openPage(context, const ArtistRegistrationPage());
                    },
                  ),

                DrawerButtonItem(
                  icon: Icons.chat_bubble_outline_rounded,
                  title: 'Poruke',
                  subtitle: 'Pregled upita i razgovora',
                  onTap: () {},
                ),

                DrawerButtonItem(
                  icon: Icons.push_pin_outlined,
                  title: 'Spremljeno',
                  subtitle: 'Autori i radovi koje si spremio',
                  onTap: () {},
                ),

                if (AuthState.isAdmin)
                  DrawerButtonItem(
                    icon: Icons.admin_panel_settings_outlined,
                    title: 'Admin dio',
                    subtitle: 'Privremeni prikaz za administratorski račun',
                    onTap: () {},
                  ),

                DrawerButtonItem(
                  icon: Icons.logout_rounded,
                  title: 'Odjava',
                  subtitle: 'Odjavi se s računa',
                  onTap: () {
                    AuthState.logout();
                    Navigator.pop(context);
                    onAuthChanged();
                  },
                ),
              ],

              DrawerButtonItem(
                icon: Icons.info_outline_rounded,
                title: 'Informacije',
                subtitle: 'O platformi',
                onTap: () {
                  Navigator.pop(context);
                  Future.delayed(
                    const Duration(milliseconds: 250),
                    onInfoPressed,
                  );
                },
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