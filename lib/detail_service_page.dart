import 'package:flutter/material.dart';

const Color primaryColor = Color(0xFF5145E5);
const Color darkColor = Color(0xFF171D2D);
const Color subtitleColor = Color(0xFF71809D);

class DetailServicePage extends StatelessWidget {
  final String serviceTitle;

  const DetailServicePage({super.key, required this.serviceTitle});

  void showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // HEADER
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: darkColor),
        ),
        title: const Text(
          'Detail Layanan',
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: Color(0xFFF1F1F1)),
        ),
      ),

      // TOMBOL BAWAH
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 12,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: SizedBox(
          height: 54,
          child: ElevatedButton(
            onPressed: () {
              showMessage(context, 'Fitur pemesanan akan segera tersedia.');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              foregroundColor: Colors.white,
              elevation: 5,
              shadowColor: primaryColor.withOpacity(0.3),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Pesan Sekarang',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                SizedBox(width: 10),
                Icon(Icons.arrow_forward, size: 19),
              ],
            ),
          ),
        ),
      ),

      // KONTEN DETAIL
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // BANNER LAYANAN
              Container(
                width: double.infinity,
                height: 151,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF7774F8),
                      Color(0xFF5145E5),
                      Color(0xFF8278F3),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.4),
                            ),
                          ),
                          child: const Text(
                            'UNGGULAN',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const CircleAvatar(
                          radius: 12,
                          backgroundColor: Color(0x55FFFFFF),
                          child: Icon(
                            Icons.auto_awesome,
                            color: Colors.white,
                            size: 13,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    const Center(
                      child: Text(
                        'DESAIN UI/UX',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Center(
                      child: Text(
                        'High-Fidelity Prototype & System',
                        style: TextStyle(color: Colors.white, fontSize: 10),
                      ),
                    ),
                    const Spacer(),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              // NAMA LAYANAN (DINAMIS)
              Text(
                serviceTitle,
                style: const TextStyle(
                  color: darkColor,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              // INFORMASI PENYEDIA
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                children: [
                  const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Studio Kreatif',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF39445C),
                        ),
                      ),
                      SizedBox(width: 3),
                      Icon(Icons.verified, color: Color(0xFF426DEB), size: 12),
                    ],
                  ),
                  const Text('•', style: TextStyle(color: Color(0xFFB9C3D5))),
                  const Text(
                    'Medan',
                    style: TextStyle(fontSize: 11, color: subtitleColor),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF9EC),
                      border: Border.all(color: const Color(0xFFFFE4A6)),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.star, color: Color(0xFFFFB800), size: 12),
                        SizedBox(width: 4),
                        Text(
                          '4.9 (28)',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: darkColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 26),

              // DESKRIPSI
              const Text(
                'DESKRIPSI',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: darkColor,
                  letterSpacing: 0.5,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Desain antarmuka aplikasi mobile modern, responsif, '
                'dan mudah digunakan. Dikerjakan dengan riset pengguna, '
                'design system terstruktur, dan komponen Figma siap pakai developer.',
                style: TextStyle(
                  fontSize: 11,
                  height: 1.65,
                  color: Color(0xFF4F5F7C),
                ),
              ),

              const SizedBox(height: 24),

              // PORTOFOLIO
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'PORTOFOLIO',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: darkColor,
                      letterSpacing: 0.5,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      showMessage(context, 'Halaman semua portofolio.');
                    },
                    child: const Text(
                      'Lihat Semua',
                      style: TextStyle(
                        fontSize: 11,
                        color: primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 2),

              // KARTU PORTOFOLIO
              Row(
                children: [
                  Expanded(
                    child: portfolioCard(
                      'Fintech Wallet',
                      Icons.phone_iphone,
                      const Color(0xFFE8EBFF),
                      const Color(0xFF6255FF),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: portfolioCard(
                      'E-Commerce',
                      Icons.shopping_bag_outlined,
                      const Color(0xFFF0E9FF),
                      const Color(0xFF9747FF),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: portfolioCard(
                      'Health App',
                      Icons.favorite_border,
                      const Color(0xFFF6E9FF),
                      const Color(0xFFB43CFF),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 26),

              // HARGA
              const Text(
                'Harga mulai',
                style: TextStyle(
                  fontSize: 11,
                  color: subtitleColor,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 7),

              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    'Rp75.000',
                    style: TextStyle(
                      fontSize: 21,
                      color: primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Padding(
                    padding: EdgeInsets.only(bottom: 3),
                    child: Text(
                      '/ layar',
                      style: TextStyle(fontSize: 10, color: Color(0xFF91A0B9)),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // LAPORKAN LAYANAN
              GestureDetector(
                onTap: () {
                  showMessage(
                    context,
                    'Fitur laporan layanan akan segera tersedia.',
                  );
                },
                child: const Row(
                  children: [
                    Icon(
                      Icons.warning_amber_rounded,
                      size: 13,
                      color: Colors.redAccent,
                    ),
                    SizedBox(width: 5),
                    Text(
                      'Lapor layanan ini',
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.redAccent,
                        fontWeight: FontWeight.w600,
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
  }

  // WIDGET KARTU PORTOFOLIO
  Widget portfolioCard(
    String title,
    IconData icon,
    Color backgroundColor,
    Color iconColor,
  ) {
    return Container(
      height: 113,
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: backgroundColor.withOpacity(0.65),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: backgroundColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(7),
            ),
            child: Icon(icon, color: iconColor, size: 13),
          ),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 8,
              fontWeight: FontWeight.w600,
              color: Color(0xFF39445C),
            ),
          ),
        ],
      ),
    );
  }
}
