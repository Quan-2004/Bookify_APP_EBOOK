import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/colors.dart';
import 'book_detail_screen.dart';
import 'library_screen.dart';
import 'store_screen.dart';
import 'profile_screen.dart';
import 'ai_chat_screen.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeContentScreen(),
    const LibraryScreen(),
    const StoreScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Stack(
        children: [
          _screens[_selectedIndex],
          // Bottom Navigation (Custom floating)
          Align(
            alignment: Alignment.bottomCenter,
            child: _buildBottomNav(),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      margin: const EdgeInsets.all(24),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(32),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20)],
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _navItem(Icons.home, "Home", 0),
          _navItem(Icons.local_library, "Library", 1),
          _navItem(Icons.storefront, "Store", 2),
          _navItem(Icons.person, "Profile", 3),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, String label, int index) {
    final isActive = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: isActive ? AppColors.primary : AppColors.subText, size: 26),
          Text(label, style: GoogleFonts.plusJakartaSans(
            fontSize: 10, fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
            color: isActive ? AppColors.primary : AppColors.subText
          ))
        ],
      ),
    );
  }
}

// Tách nội dung trang Home ra thành widget riêng
class HomeContentScreen extends StatelessWidget {
  const HomeContentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        bottom: false,
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 100), // Chừa chỗ cho BottomNav
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Header
                  _buildHeader(context),
                  const SizedBox(height: 24),

                  // 2. Search Bar
                  _buildSearchBar(context),
                  const SizedBox(height: 32),

                  // 3. Hero Section (Spring Sale)
                  _buildHeroSection(),
                  const SizedBox(height: 32),

                  // 4. Categories
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text("Explore Genres", style: _headerStyle()),
                  ),
                  const SizedBox(height: 20),
                  _buildCategories(),

                  // 5. AI Daily Picks
                  const SizedBox(height: 32),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Text("AI Daily Picks", style: _headerStyle()),
                            const SizedBox(width: 8),
                            const Icon(Icons.auto_awesome, color: Colors.purple, size: 20),
                          ],
                        ),
                        Text("See all", style: GoogleFonts.plusJakartaSans(
                          color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 14
                        )),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  _buildAIPicksList(context),
                ],
              ),
            ),
          ],
        ),
      );
  }

  // --- Widgets con ---

  TextStyle _headerStyle() => GoogleFonts.plusJakartaSans(
    fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark
  );

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Hey, Alex!", style: GoogleFonts.plusJakartaSans(
                fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textDark
              )),
              Text("Ready for a new adventure?", style: GoogleFonts.plusJakartaSans(
                fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.subText
              )),
            ],
          ),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.chat_bubble_outline),
                color: AppColors.textDark,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const AIChatScreen()),
                  );
                },
              ),
              const CircleAvatar(
                radius: 24,
                backgroundImage: NetworkImage('https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?ixlib=rb-4.0.3&auto=format&fit=crop&w=100&q=80'),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const SearchScreen()),
          );
        },
        child: Container(
          height: 56,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 2))],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              const Icon(Icons.search, color: AppColors.subText),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  "Search titles, authors...",
                  style: GoogleFonts.plusJakartaSans(color: AppColors.subText),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.mic, color: AppColors.primary, size: 20),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeroSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        height: 220,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFFFE4D6), Color(0xFFD6F5E9)], // Gradient cam nhạt sang xanh mint
          ),
          boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 4))],
        ),
        child: Stack(
          children: [
            Positioned(
              left: 24, top: 30,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text("SPRING SALE", style: GoogleFonts.plusJakartaSans(
                      fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.primary
                    )),
                  ),
                  const SizedBox(height: 12),
                  Text("Get lost in a\ngood story.", style: GoogleFonts.plusJakartaSans(
                    fontSize: 24, fontWeight: FontWeight.w800, height: 1.15, color: AppColors.textDark
                  )),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    ),
                    child: Text("Explore Deals", style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.bold, color: Colors.white)),
                  )
                ],
              ),
            ),
            // Ảnh sách giả lập
            Positioned(
              right: -10, bottom: -20,
              child: Transform.rotate(
                angle: -0.15,
                child: Container(
                  width: 140, height: 180,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: const DecorationImage(
                      image: NetworkImage('https://images.unsplash.com/photo-1544947950-fa07a98d237f?auto=format&fit=crop&q=80&w=300'),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 20, offset: const Offset(0, 10))],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildCategories() {
    final categories = [
      {'name': 'Fiction', 'icon': Icons.menu_book, 'color': AppColors.pastelYellow, 'iconColor': Colors.amber},
      {'name': 'Sci-Fi', 'icon': Icons.rocket_launch, 'color': AppColors.pastelPurple, 'iconColor': Colors.purple},
      {'name': 'Arts', 'icon': Icons.palette, 'color': AppColors.pastelPink, 'iconColor': Colors.pink},
      {'name': 'Bio', 'icon': Icons.person, 'color': AppColors.pastelBlue, 'iconColor': Colors.blue},
      {'name': 'Romance', 'icon': Icons.favorite, 'color': AppColors.pastelOrange, 'iconColor': Colors.orange},
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.only(left: 24),
      child: Row(
        children: categories.map((cat) {
          return Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Column(
              children: [
                Container(
                  width: 72, height: 72,
                  decoration: BoxDecoration(
                    color: cat['color'] as Color,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(cat['icon'] as IconData, color: cat['iconColor'] as Color, size: 28),
                ),
                const SizedBox(height: 8),
                Text(cat['name'] as String, style: GoogleFonts.plusJakartaSans(
                  fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textDark
                )),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildAIPicksList(BuildContext context) {
    // Demo data
    final books = [
      {'title': 'Midnight Library', 'author': 'Matt Haig', 'img': 'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?auto=format&fit=crop&q=80&w=300'},
      {'title': 'Project Hail Mary', 'author': 'Andy Weir', 'img': 'https://images.unsplash.com/photo-1614544048536-0d28caf77f41?auto=format&fit=crop&q=80&w=300'},
      {'title': 'Klara and the Sun', 'author': 'Kazuo Ishiguro', 'img': 'https://images.unsplash.com/photo-1589829085413-56de8ae18c73?auto=format&fit=crop&q=80&w=300'},
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.only(left: 24),
      child: Row(
        children: books.map((book) {
          return GestureDetector(
            onTap: () {
               Navigator.push(context, MaterialPageRoute(builder: (context) => const BookDetailScreen()));
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      Container(
                        width: 140, height: 210,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          image: DecorationImage(
                            image: NetworkImage(book['img']!),
                            fit: BoxFit.cover,
                          ),
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
                        ),
                      ),
                      Positioned(
                        top: 8, left: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF3E8FF).withOpacity(0.95),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.auto_awesome, size: 10, color: Colors.purple),
                              const SizedBox(width: 4),
                              Text("Recommended", style: GoogleFonts.plusJakartaSans(
                                fontSize: 10, fontWeight: FontWeight.bold, color: Colors.purple
                              )),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: 140,
                    child: Text(book['title']!, overflow: TextOverflow.ellipsis, style: GoogleFonts.plusJakartaSans(
                      fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textDark
                    )),
                  ),
                  Text(book['author']!, style: GoogleFonts.plusJakartaSans(
                    fontSize: 12, color: AppColors.subText
                  )),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}