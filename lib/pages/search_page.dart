import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_application/detail_service_page.dart';
import 'package:http/http.dart' as http;

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  static const Color primaryColor = Color(0xFF6554F0);
  static const Color lightPurple = Color(0xFFEEF0FF);
  static const Color darkColor = Color(0xFF171D2D);
  static const Color subtitleColor = Color(0xFF71809D);

  static const String baseUrl =
      'https://www.emsifa.com/api-wilayah-indonesia/v2';

  final TextEditingController searchController = TextEditingController();

  String selectedCategory = 'Semua';
  String selectedProvinceId = '';
  String selectedProvinceName = '';
  String selectedRegencyId = '';
  String selectedRegencyName = '';

  List<Map<String, dynamic>> provinces = [];
  List<Map<String, dynamic>> regencies = [];

  bool isLoadingProvince = false;
  bool isLoadingRegency = false;
  String? locationError;

  final List<Map<String, dynamic>> services = [
    {
      'title': 'Desain UI/UX Mobile',
      'location': 'Medan',
      'rating': '4.9',
      'price': 'Rp75.000',
      'category': 'Desain',
    },
    {
      'title': 'Website Landing Page',
      'location': 'Medan',
      'rating': '4.8',
      'price': 'Rp150.000',
      'category': 'Teknologi',
    },
    {
      'title': 'Les Matematika',
      'location': 'Medan',
      'rating': '4.9',
      'price': 'Rp50.000',
      'category': 'Edukasi',
    },
    {
      'title': 'Desain Logo',
      'location': 'Jakarta',
      'rating': '4.7',
      'price': 'Rp60.000',
      'category': 'Desain',
    },
    {
      'title': 'Pembuatan Aplikasi',
      'location': 'Medan',
      'rating': '4.8',
      'price': 'Rp200.000',
      'category': 'Teknologi',
    },
  ];

  @override
  void initState() {
    super.initState();
    loadProvinces();
  }

  // MENGAMBIL SELURUH PROVINSI INDONESIA
  Future<void> loadProvinces() async {
    setState(() {
      isLoadingProvince = true;
      locationError = null;
    });

    try {
      final response = await http.get(Uri.parse('$baseUrl/provinces.json'));

      if (response.statusCode != 200) {
        throw Exception('Gagal mengambil data provinsi.');
      }

      final jsonData = jsonDecode(response.body);
      final List data = jsonData['data'];

      if (!mounted) return;

      setState(() {
        provinces = data.map<Map<String, dynamic>>((item) {
          return {'id': item['id'].toString(), 'name': item['name'].toString()};
        }).toList();

        isLoadingProvince = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoadingProvince = false;
        locationError =
            'Tidak dapat memuat provinsi. Periksa koneksi internet.';
      });
    }
  }

  // MENGAMBIL KABUPATEN/KOTA BERDASARKAN PROVINSI
  Future<void> loadRegencies(String provinceId) async {
    setState(() {
      isLoadingRegency = true;
      regencies = [];
      selectedRegencyId = '';
      selectedRegencyName = '';
      locationError = null;
    });

    try {
      final response = await http.get(
        Uri.parse('$baseUrl/regencies/$provinceId.json'),
      );

      if (response.statusCode != 200) {
        throw Exception('Gagal mengambil data kabupaten/kota.');
      }

      final jsonData = jsonDecode(response.body);
      final List data = jsonData['data'];

      if (!mounted) return;

      setState(() {
        regencies = data.map<Map<String, dynamic>>((item) {
          return {'id': item['id'].toString(), 'name': item['name'].toString()};
        }).toList();

        isLoadingRegency = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoadingRegency = false;
        locationError = 'Gagal memuat kabupaten/kota.';
      });
    }
  }

  // FILTER HASIL PENCARIAN
  List<Map<String, dynamic>> get filteredServices {
    return services.where((service) {
      final keyword = searchController.text.toLowerCase();

      final matchesSearch =
          service['title'].toString().toLowerCase().contains(keyword) ||
          service['category'].toString().toLowerCase().contains(keyword) ||
          service['location'].toString().toLowerCase().contains(keyword);

      final matchesCategory =
          selectedCategory == 'Semua' ||
          service['category'] == selectedCategory;

      final matchesLocation =
          selectedRegencyName.isEmpty ||
          service['location'].toString().toLowerCase() ==
              selectedRegencyName.toLowerCase();

      return matchesSearch && matchesCategory && matchesLocation;
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final results = filteredServices;

    return SafeArea(
      child: Column(
        children: [
          // HEADER
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 20),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Color(0xFFF1F2F6))),
            ),
            child: const Text(
              'Cari Layanan',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // SEARCH BAR
                  TextField(
                    controller: searchController,
                    onChanged: (value) {
                      setState(() {});
                    },
                    decoration: InputDecoration(
                      hintText: 'Cari jasa, kategori, atau penyedia',
                      hintStyle: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF9AAAC2),
                      ),
                      prefixIcon: const Icon(
                        Icons.search,
                        color: Color(0xFF91A1BC),
                      ),
                      suffixIcon: searchController.text.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.close),
                              onPressed: () {
                                searchController.clear();
                                setState(() {});
                              },
                            )
                          : null,
                      contentPadding: const EdgeInsets.symmetric(vertical: 16),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: const BorderSide(color: Color(0xFFDCE4EF)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: const BorderSide(color: Color(0xFFDCE4EF)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: const BorderSide(color: primaryColor),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // KATEGORI
                  const Text(
                    'Kategori',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: darkColor,
                    ),
                  ),

                  const SizedBox(height: 10),

                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        categoryChip('Semua'),
                        categoryChip('Desain'),
                        categoryChip('Teknologi'),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // PROVINSI
                  const Text(
                    'Provinsi',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: darkColor,
                    ),
                  ),

                  const SizedBox(height: 10),

                  locationDropdown(
                    value: selectedProvinceId,
                    hint: 'Semua provinsi',
                    isLoading: isLoadingProvince,
                    items: provinces,
                    onChanged: (value) {
                      if (value == null) return;

                      setState(() {
                        selectedProvinceId = value;

                        if (value.isEmpty) {
                          selectedProvinceName = '';
                          selectedRegencyId = '';
                          selectedRegencyName = '';
                          regencies = [];
                        } else {
                          selectedProvinceName = provinces.firstWhere(
                            (item) => item['id'] == value,
                          )['name'];
                        }
                      });

                      if (value.isNotEmpty) {
                        loadRegencies(value);
                      }
                    },
                  ),

                  const SizedBox(height: 16),

                  // KABUPATEN / KOTA
                  const Text(
                    'Kabupaten / Kota',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: darkColor,
                    ),
                  ),

                  const SizedBox(height: 10),

                  locationDropdown(
                    value: selectedRegencyId,
                    hint: selectedProvinceId.isEmpty
                        ? 'Pilih provinsi terlebih dahulu'
                        : 'Semua kabupaten/kota',
                    isLoading: isLoadingRegency,
                    enabled: selectedProvinceId.isNotEmpty && !isLoadingRegency,
                    items: regencies,
                    onChanged: (value) {
                      if (value == null) return;

                      setState(() {
                        selectedRegencyId = value;

                        if (value.isEmpty) {
                          selectedRegencyName = '';
                        } else {
                          selectedRegencyName = regencies.firstWhere(
                            (item) => item['id'] == value,
                          )['name'];
                        }
                      });
                    },
                  ),

                  if (locationError != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      locationError!,
                      style: const TextStyle(color: Colors.red, fontSize: 11),
                    ),
                    TextButton(
                      onPressed: () {
                        if (selectedProvinceId.isEmpty) {
                          loadProvinces();
                        } else {
                          loadRegencies(selectedProvinceId);
                        }
                      },
                      child: const Text('Coba lagi'),
                    ),
                  ],

                  const SizedBox(height: 22),

                  // HASIL PENCARIAN
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Hasil pencarian',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: darkColor,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: lightPurple,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${results.length} layanan',
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),

                  // DAFTAR LAYANAN
                  if (results.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 45),
                      child: Center(
                        child: Column(
                          children: [
                            Icon(
                              Icons.search_off,
                              size: 45,
                              color: Color(0xFF9AAAC2),
                            ),
                            SizedBox(height: 10),
                            Text(
                              'Layanan tidak ditemukan.',
                              style: TextStyle(
                                fontSize: 12,
                                color: subtitleColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    ...results.map((service) {
                      return serviceCard(service);
                    }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // WIDGET DROPDOWN LOKASI
  Widget locationDropdown({
    required String value,
    required String hint,
    required List<Map<String, dynamic>> items,
    required bool isLoading,
    required ValueChanged<String?> onChanged,
    bool enabled = true,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFDCE4EF)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          hint: Text(
            hint,
            style: const TextStyle(fontSize: 12, color: subtitleColor),
          ),
          icon: isLoading
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.keyboard_arrow_down, color: Color(0xFF91A1BC)),
          style: const TextStyle(fontSize: 12, color: darkColor),
          items: [
            DropdownMenuItem<String>(value: '', child: Text(hint)),
            ...items.map((item) {
              return DropdownMenuItem<String>(
                value: item['id'].toString(),
                child: Text(item['name'].toString()),
              );
            }),
          ],
          onChanged: enabled && !isLoading ? onChanged : null,
        ),
      ),
    );
  }

  // FILTER KATEGORI
  Widget categoryChip(String title) {
    final isSelected = selectedCategory == title;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = title;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: 9),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
        decoration: BoxDecoration(
          color: isSelected ? lightPurple : Colors.white,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: isSelected
                ? const Color(0xFFD7D9FF)
                : const Color(0xFFDCE4EF),
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 11,
            color: isSelected ? primaryColor : subtitleColor,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  // KARTU LAYANAN
  Widget serviceCard(Map<String, dynamic> service) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                const DetailServicePage(serviceTitle: 'DetailServicePage'),
          ),
        );
      },
      borderRadius: BorderRadius.circular(15),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: const Color(0xFFE2E6EF)),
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
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFFE8E9FF),
                borderRadius: BorderRadius.circular(13),
              ),
              child: const Icon(
                Icons.auto_awesome,
                color: primaryColor,
                size: 21,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    service['title'],
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: darkColor,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 6,
                    children: [
                      Text(
                        service['location'],
                        style: const TextStyle(
                          fontSize: 10,
                          color: subtitleColor,
                        ),
                      ),
                      const Text('·', style: TextStyle(color: subtitleColor)),
                      const Icon(
                        Icons.star,
                        size: 12,
                        color: Color(0xFFFFB52E),
                      ),
                      Text(
                        service['rating'],
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: darkColor,
                        ),
                      ),
                      const Text('·', style: TextStyle(color: subtitleColor)),
                      Text(
                        service['price'],
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: darkColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
