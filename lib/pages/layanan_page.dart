import 'package:flutter/material.dart';

class LayananPage extends StatefulWidget {
  const LayananPage({super.key});

  @override
  State<LayananPage> createState() => _LayananPageState();
}

class _LayananPageState extends State<LayananPage> {
  final Color primaryColor = const Color(0xFF6554F0);
  final Color lightPurple = const Color(0xFFEEEAFF);
  final Color darkColor = const Color(0xFF171D2D);
  final Color subtitleColor = const Color(0xFF71809D);

  int selectedTab = 0;

  final List<Map<String, dynamic>> activeServices = [
    {'title': 'Desain UI/UX Mobile', 'price': 'Rp75.000'},
    {'title': 'Website Landing Page', 'price': 'Rp150.000'},
  ];

  final List<Map<String, dynamic>> draftServices = [];

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  void manageService(int index, String action) {
    setState(() {
      if (action == 'nonaktifkan') {
        draftServices.add(activeServices[index]);
        activeServices.removeAt(index);
      } else if (action == 'aktifkan') {
        activeServices.add(draftServices[index]);
        draftServices.removeAt(index);
      } else if (action == 'hapus') {
        if (selectedTab == 0) {
          activeServices.removeAt(index);
        } else {
          draftServices.removeAt(index);
        }
      }
    });

    if (action == 'hapus') {
      showMessage('Layanan berhasil dihapus');
    } else if (action == 'nonaktifkan') {
      showMessage('Layanan dipindahkan ke Draf / Nonaktif');
    } else {
      showMessage('Layanan berhasil diaktifkan');
    }
  }

  Widget serviceCard(Map<String, dynamic> service, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF0F1F5)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.025),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: lightPurple,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.auto_awesome, color: primaryColor, size: 22),
          ),
          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  service['title'],
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: darkColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  service['price'],
                  style: TextStyle(fontSize: 11, color: subtitleColor),
                ),
              ],
            ),
          ),

          PopupMenuButton<String>(
            icon: Icon(Icons.more_horiz, color: primaryColor),
            color: Colors.white,
            onSelected: (value) {
              if (value == 'hapus') {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Hapus Layanan?'),
                    content: const Text(
                      'Apakah kamu yakin ingin menghapus layanan ini?',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Batal'),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                          manageService(index, 'hapus');
                        },
                        child: const Text(
                          'Hapus',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    ],
                  ),
                );
              } else {
                manageService(index, value);
              }
            },
            itemBuilder: (context) {
              if (selectedTab == 0) {
                return const [
                  PopupMenuItem(
                    value: 'nonaktifkan',
                    child: Text('Nonaktifkan'),
                  ),
                  PopupMenuItem(value: 'hapus', child: Text('Hapus')),
                ];
              }

              return const [
                PopupMenuItem(value: 'aktifkan', child: Text('Aktifkan')),
                PopupMenuItem(value: 'hapus', child: Text('Hapus')),
              ];
            },
          ),
        ],
      ),
    );
  }

  Widget tabButton(String title, int index) {
    final bool isSelected = selectedTab == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedTab = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? lightPurple : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: isSelected ? primaryColor : subtitleColor,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final services = selectedTab == 0 ? activeServices : draftServices;

    return SafeArea(
      child: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 20),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Color(0xFFF3F3F5))),
            ),
            child: const Center(
              child: Text(
                'Layanan Saya',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 20),
              child: Column(
                children: [
                  // Tombol Tambah Layanan
                  SizedBox(
                    width: double.infinity,
                    height: 47,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        showMessage('Halaman Tambah Layanan belum tersedia');
                      },
                      icon: const Icon(Icons.add, size: 19),
                      label: const Text(
                        'Tambah Layanan',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        foregroundColor: Colors.white,
                        elevation: 5,
                        shadowColor: primaryColor.withOpacity(0.3),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Tab Aktif dan Draf
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0F2F6),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      children: [
                        tabButton('Aktif (${activeServices.length})', 0),
                        tabButton('Draf / Nonaktif', 1),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Daftar layanan
                  if (services.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 35),
                      child: Column(
                        children: [
                          Icon(
                            Icons.inventory_2_outlined,
                            size: 38,
                            color: subtitleColor,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Belum ada layanan',
                            style: TextStyle(
                              color: subtitleColor,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    ...services.asMap().entries.map(
                      (entry) => serviceCard(entry.value, entry.key),
                    ),

                  const SizedBox(height: 5),

                  // Informasi aksi pengelolaan
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F2FF),
                      border: Border.all(color: const Color(0xFFE5DCFF)),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Aksi pengelolaan',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: darkColor,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Pilih layanan untuk mengedit atau menghapus.',
                          style: TextStyle(fontSize: 11, color: subtitleColor),
                        ),
                      ],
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
}
