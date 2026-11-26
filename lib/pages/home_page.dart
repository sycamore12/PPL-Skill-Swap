import 'package:flutter/material.dart';
import 'package:flutter_application/services/auth_service.dart';

import 'search_page.dart';
import 'order_detail_page.dart';
import 'layanan_page.dart';
import 'profil_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const Color primaryColor = Color(0xFF6554F0);
  static const Color lightPurple = Color(0xFFEEF0FF);
  static const Color darkColor = Color(0xFF171D2D);
  static const Color subtitleColor = Color(0xFF71809D);

  int selectedIndex = 0;
  String userName = 'Pengguna';

  @override
  void initState() {
    super.initState();
    _loadUserName();
  }

  Future<void> _loadUserName() async {
    final user = await AuthService.getCurrentUser();
    if (!mounted) return;
    if (user != null && (user['name'] ?? '').toString().isNotEmpty) {
      setState(() {
        userName = user['name'].toString();
      });
    }
  }

  void showFeatureMessage(String feature) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('$feature akan segera tersedia.')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // BODY HALAMAN
      body: selectedIndex == 1
          ? const SearchPage()
          : selectedIndex == 2
          ? const OrdersPage()
          : selectedIndex == 3
          ? const LayananPage()
          : selectedIndex == 4
          ? ProfilPage(
              onOpenLayanan: () {
                setState(() {
                  selectedIndex = 3;
                });
              },
              onOpenPesanan: () {
                setState(() {
                  selectedIndex = 2;
                });
              },
            )
          : SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // HEADER
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 20,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              border: Border.all(color: primaryColor),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.person_outline,
                              color: primaryColor,
                              size: 25,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Hello! $userName 👋',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: darkColor,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  'Selamat datang di SkillSwap',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: subtitleColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              showFeatureMessage('Notifikasi');
                            },
                            icon: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                const Icon(
                                  Icons.notifications_none,
                                  size: 25,
                                  color: darkColor,
                                ),
                                Positioned(
                                  right: 0,
                                  top: 0,
                                  child: Container(
                                    width: 8,
                                    height: 8,
                                    decoration: const BoxDecoration(
                                      color: Colors.red,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Divider(height: 1, color: Color(0xFFF1F2F6)),

                    // KATEGORI POPULER
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Kategori populer',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: darkColor,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              categoryItem(Icons.auto_awesome, 'Desain'),
                              categoryItem(Icons.hub_outlined, 'Teknologi'),
                              categoryItem(Icons.image_outlined, 'Foto'),
                              categoryItem(Icons.menu_book_outlined, 'Edukasi'),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // BANNER TAMBAH LAYANAN
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF6554F0), Color(0xFF4939CE)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(22),
                          boxShadow: [
                            BoxShadow(
                              color: primaryColor.withOpacity(0.2),
                              blurRadius: 18,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Punya keahlian?',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              'Tawarkan layananmu di SkillSwap.',
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.white70,
                              ),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  selectedIndex = 3;
                                });
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: primaryColor,
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 15,
                                  vertical: 10,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: const Text(
                                'Tambah layanan  →',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // LAYANAN TERBARU
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Layanan terbaru',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: darkColor,
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  setState(() {
                                    selectedIndex = 1;
                                  });
                                },
                                child: const Text(
                                  'Lihat semua',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: primaryColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          serviceCard(
                            title: 'Desain UI/UX Mobile',
                            provider: 'Studio Kreatif',
                            price: 'Rp75.000',
                          ),
                          const SizedBox(height: 10),
                          serviceCard(
                            title: 'Website Landing Page',
                            provider: 'Dev Studio',
                            price: 'Rp150.000',
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 22),

                    // RINGKASAN PESANAN
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Ringkasan pesanan',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: darkColor,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              Expanded(
                                child: summaryCard('1 menunggu konfirmasi'),
                              ),
                              const SizedBox(width: 10),
                              Expanded(child: summaryCard('1 sedang diproses')),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xFFF1F2F6))),
        ),
        child: BottomNavigationBar(
          currentIndex: selectedIndex,

          // NAVIGASI MENU BAWAH
          onTap: (index) {
            setState(() {
              selectedIndex = index;
            });
            if (index == 0) {
              _loadUserName();
            }
          },

          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: primaryColor,
          unselectedItemColor: const Color(0xFF91A1BC),
          selectedFontSize: 11,
          unselectedFontSize: 11,
          elevation: 0,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home_outlined),
              label: 'Beranda',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Cari'),
            BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long_outlined),
              label: 'Pesanan',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.grid_view_outlined),
              label: 'Layanan',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              label: 'Profil',
            ),
          ],
        ),
      ),
    );
  }

  // WIDGET KATEGORI
  Widget categoryItem(IconData icon, String title) {
    return GestureDetector(
      onTap: () {
        showFeatureMessage('Kategori $title');
      },
      child: SizedBox(
        width: 65,
        child: Column(
          children: [
            Container(
              width: 49,
              height: 49,
              decoration: BoxDecoration(
                color: lightPurple,
                border: Border.all(color: const Color(0xFFE0E5FF)),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Icon(icon, color: primaryColor, size: 22),
            ),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontSize: 10, color: darkColor)),
          ],
        ),
      ),
    );
  }

  // WIDGET KARTU LAYANAN
  Widget serviceCard({
    required String title,
    required String provider,
    required String price,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF0F2F7)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.025),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: lightPurple,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.auto_awesome,
              color: primaryColor,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: darkColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$provider · $price',
                  style: const TextStyle(fontSize: 10, color: subtitleColor),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // WIDGET RINGKASAN PESANAN
  Widget summaryCard(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
      decoration: BoxDecoration(
        color: lightPurple,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFE0E5FF)),
      ),
      child: Center(
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: primaryColor,
          ),
        ),
      ),
    );
  }
}

// =====================================================
// HALAMAN PESANAN SAYA
// =====================================================

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  static const Color primaryColor = Color(0xFF5145E5);
  static const Color darkColor = Color(0xFF171D2D);
  static const Color subtitleColor = Color(0xFF71809D);

  int selectedRole = 0;

  final List buyerOrders = [
    {
      'title': 'Desain UI/UX Mobile',
      'provider': 'Studio Kreatif',
      'status': 'Menunggu Konfirmasi',
      'date': 'Tenggat: 28 Okt 2024',
      'requirement': 'Desain 5 halaman aplikasi mobile',
      'schedule': '16 November 2026',
      'note': 'Gunakan warna ungu',
      'icon': Icons.phone_iphone,
      'iconColor': Color(0xFF5145E5),
      'iconBg': Color(0xFFEEF0FF),
      'statusColor': Color(0xFFFFF9EC),
      'statusTextColor': Color(0xFFE58A00),
    },
    {
      'title': 'Website Landing Page',
      'provider': 'Studio Kreatif',
      'status': 'Selesai',
      'date': 'Selesai: 21 Okt 2024',
      'requirement': 'Pembuatan website landing page',
      'schedule': '21 Oktober 2024',
      'note': 'Desain modern dan responsif',
      'icon': Icons.web_outlined,
      'iconColor': Color(0xFFB43CFF),
      'iconBg': Color(0xFFF8EEFF),
      'statusColor': Color(0xFFE8FFF5),
      'statusTextColor': Color(0xFF16A875),
    },
    {
      'title': 'Les Matematika',
      'provider': 'Studio Kreatif',
      'status': 'Menunggu Jadwal',
      'date': 'Sesi: 2x Per Pekan',
      'requirement': 'Bimbingan belajar matematika',
      'schedule': '2 kali per pekan',
      'note': 'Materi aljabar dan kalkulus',
      'icon': Icons.menu_book_outlined,
      'iconColor': Color(0xFF3977FF),
      'iconBg': Color(0xFFEEF5FF),
      'statusColor': Color(0xFFF0F3F8),
      'statusTextColor': Color(0xFF53627A),
    },
  ];

  final List sellerOrders = [
    {
      'title': 'Pembuatan Website',
      'provider': 'Pelanggan: Andi',
      'status': 'Sedang Dikerjakan',
      'date': 'Tenggat: 30 Okt 2024',
      'requirement': 'Pembuatan website bisnis',
      'schedule': '30 Oktober 2024',
      'note': 'Website dengan desain profesional',
      'icon': Icons.web_outlined,
      'iconColor': Color(0xFF5145E5),
      'iconBg': Color(0xFFEEF0FF),
      'statusColor': Color(0xFFFFF9EC),
      'statusTextColor': Color(0xFFE58A00),
    },
    {
      'title': 'Desain Logo',
      'provider': 'Pelanggan: Sinta',
      'status': 'Selesai',
      'date': 'Selesai: 20 Okt 2024',
      'requirement': 'Desain logo brand',
      'schedule': '20 Oktober 2024',
      'note': 'Logo minimalis dan modern',
      'icon': Icons.palette_outlined,
      'iconColor': Color(0xFFB43CFF),
      'iconBg': Color(0xFFF8EEFF),
      'statusColor': Color(0xFFE8FFF5),
      'statusTextColor': Color(0xFF16A875),
    },
  ];

  @override
  Widget build(BuildContext context) {
    final orders = selectedRole == 0 ? buyerOrders : sellerOrders;

    return SafeArea(
      child: Column(
        children: [
          // HEADER
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 22),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Color(0xFFF1F2F6))),
            ),
            child: const Center(
              child: Text(
                'Pesanan Saya',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
              child: Column(
                children: [
                  // TAB PENCARI DAN PENYEDIA
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0F2F7),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: roleButton(title: 'Sebagai pencari', index: 0),
                        ),
                        Expanded(
                          child: roleButton(
                            title: 'Sebagai penyedia',
                            index: 1,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // DAFTAR PESANAN
                  ...orders.map((order) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: orderCard(order),
                    );
                  }),

                  if (orders.isEmpty)
                    const Padding(
                      padding: EdgeInsets.only(top: 50),
                      child: Text(
                        'Belum ada pesanan.',
                        style: TextStyle(color: subtitleColor, fontSize: 12),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // TOMBOL TAB
  Widget roleButton({required String title, required int index}) {
    final isSelected = selectedRole == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedRole = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFEAE6FF) : Colors.transparent,
          borderRadius: BorderRadius.circular(11),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 11,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? primaryColor : const Color(0xFF53627A),
            ),
          ),
        ),
      ),
    );
  }

  // KARTU PESANAN
  Widget orderCard(Map order) {
    return Container(
      padding: const EdgeInsets.fromLTRB(13, 14, 13, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF0F2F7)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.025),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // IKON LAYANAN
              Container(
                width: 35,
                height: 35,
                margin: const EdgeInsets.only(top: 5),
                decoration: BoxDecoration(
                  color: order['iconBg'],
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(order['icon'], color: order['iconColor'], size: 18),
              ),

              const SizedBox(width: 11),

              // NAMA DAN PENYEDIA
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order['title'],
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: darkColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: selectedRole == 0 ? 'Penyedia: ' : '',
                            style: const TextStyle(color: subtitleColor),
                          ),
                          TextSpan(
                            text: order['provider'],
                            style: const TextStyle(color: Color(0xFF39445C)),
                          ),
                        ],
                      ),
                      style: const TextStyle(fontSize: 10),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 5),

              // STATUS
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: order['statusColor'],
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: order['statusTextColor'].withOpacity(0.2),
                    ),
                  ),
                  child: Text(
                    order['status'],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 8,
                      color: order['statusTextColor'],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 13),

          const Divider(height: 1, color: Color(0xFFF1F2F6)),

          const SizedBox(height: 10),

          // TANGGAL DAN LIHAT DETAIL
          Row(
            children: [
              const Icon(
                Icons.calendar_today_outlined,
                size: 12,
                color: Color(0xFF91A1BC),
              ),
              const SizedBox(width: 5),

              Expanded(
                child: Text(
                  order['date'],
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFF91A1BC),
                  ),
                ),
              ),

              // NAVIGASI KE DETAIL PESANAN
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => OrderDetailPage(
                        serviceTitle: order['title'],
                        provider: order['provider'],
                        status: order['status'],
                        requirement: order['requirement'],
                        schedule: order['schedule'],
                        note: order['note'],
                      ),
                    ),
                  );
                },
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Lihat Detail',
                      style: TextStyle(
                        fontSize: 10,
                        color: primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 3),
                    Icon(Icons.chevron_right, color: primaryColor, size: 17),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
