import 'package:flutter/material.dart';

class OrderDetailPage extends StatefulWidget {
  final String serviceTitle;
  final String provider;
  final String status;
  final String requirement;
  final String schedule;
  final String note;

  const OrderDetailPage({
    super.key,
    required this.serviceTitle,
    required this.provider,
    required this.status,
    this.requirement = 'Desain 5 halaman aplikasi mobile',
    this.schedule = '16 November 2026',
    this.note = 'Gunakan warna ungu',
  });

  @override
  State<OrderDetailPage> createState() => _OrderDetailPageState();
}

class _OrderDetailPageState extends State<OrderDetailPage> {
  static const Color darkColor = Color(0xFF171D2D);
  static const Color subtitleColor = Color(0xFF71809D);

  bool isCancelled = false;

  Color get statusColor {
    if (isCancelled) return Colors.red;
    if (widget.status == 'Selesai') return const Color(0xFF16A875);
    if (widget.status == 'Sedang Dikerjakan') {
      return const Color(0xFF16A875);
    }
    return const Color(0xFFFFA000);
  }

  String get currentStatus {
    if (isCancelled) return 'Dibatalkan';
    return widget.status;
  }

  void cancelOrder() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          title: const Text(
            'Batalkan Pesanan?',
            style: TextStyle(fontWeight: FontWeight.bold, color: darkColor),
          ),
          content: const Text(
            'Apakah kamu yakin ingin membatalkan pesanan ini?',
            style: TextStyle(fontSize: 13),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text(
                'Tidak',
                style: TextStyle(color: subtitleColor),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  isCancelled = true;
                });
                Navigator.pop(dialogContext);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Pesanan berhasil dibatalkan.')),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE34D61),
                foregroundColor: Colors.white,
              ),
              child: const Text('Ya, Batalkan'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWaiting = widget.status == 'Menunggu Konfirmasi';
    final isFinished = widget.status == 'Selesai';
    final isWorking = widget.status == 'Sedang Dikerjakan';

    return Scaffold(
      backgroundColor: Colors.white,

      // HEADER
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFF0F2F7)),
              borderRadius: BorderRadius.circular(9),
            ),
            child: const Icon(Icons.arrow_back, color: darkColor, size: 19),
          ),
        ),
        title: const Text(
          'Detail Pesanan',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: Color(0xFFF1F2F6)),
        ),
      ),

      // KONTEN
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // STATUS PESANAN
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 13,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.10),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        currentStatus,
                        style: TextStyle(
                          color: statusColor,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // NAMA LAYANAN
                    Text(
                      widget.serviceTitle,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: darkColor,
                      ),
                    ),

                    const SizedBox(height: 6),

                    // PENYEDIA
                    RichText(
                      text: TextSpan(
                        style: const TextStyle(
                          fontSize: 11,
                          color: subtitleColor,
                        ),
                        children: [
                          const TextSpan(text: 'Penyedia: '),
                          TextSpan(
                            text: widget.provider,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF39445C),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // DETAIL KEBUTUHAN
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Detail kebutuhan',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: darkColor,
                            ),
                          ),
                          const SizedBox(height: 14),
                          detailText(widget.requirement),
                          const SizedBox(height: 12),
                          detailText('Jadwal: ${widget.schedule}'),
                          const SizedBox(height: 12),
                          detailText('Catatan: ${widget.note}'),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // PELACAKAN STATUS
                    const Text(
                      'Pelacakan status',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: darkColor,
                      ),
                    ),

                    const SizedBox(height: 16),

                    if (isCancelled)
                      trackingItem(
                        'Pesanan Dibatalkan',
                        color: Colors.red,
                        isActive: true,
                        isLast: true,
                      )
                    else ...[
                      trackingItem(
                        'Pengajuan dikirim',
                        color: const Color(0xFF16B887),
                        isActive: true,
                      ),
                      trackingItem(
                        'Menunggu konfirmasi',
                        color: isWaiting
                            ? const Color(0xFFFFA000)
                            : const Color(0xFF16B887),
                        isActive: true,
                      ),
                      trackingItem(
                        'Diterima / Ditolak',
                        color: isWaiting
                            ? const Color(0xFFB9C9DF)
                            : const Color(0xFF16B887),
                        isActive: !isWaiting,
                      ),
                      trackingItem(
                        'Sedang dikerjakan',
                        color: isWorking || isFinished
                            ? const Color(0xFF16B887)
                            : const Color(0xFFB9C9DF),
                        isActive: isWorking || isFinished,
                      ),
                      trackingItem(
                        'Selesai / Dibatalkan',
                        color: isFinished
                            ? const Color(0xFF16B887)
                            : const Color(0xFFB9C9DF),
                        isActive: isFinished,
                        isLast: true,
                      ),
                    ],
                  ],
                ),
              ),
            ),

            // BAGIAN BAWAH
            if (!isCancelled && !isFinished)
              Container(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.03),
                      blurRadius: 10,
                      offset: const Offset(0, -3),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(13),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0EDFF),
                        border: Border.all(color: const Color(0xFFE5DEFF)),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Text(
                        'Jika tidak direspons sampai batas waktu, '
                        'pesanan dibatalkan otomatis.',
                        style: TextStyle(
                          fontSize: 10,
                          height: 1.7,
                          color: Color(0xFF39445C),
                        ),
                      ),
                    ),

                    const SizedBox(height: 13),

                    SizedBox(
                      width: double.infinity,
                      height: 49,
                      child: ElevatedButton(
                        onPressed: cancelOrder,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFE34D61),
                          foregroundColor: Colors.white,
                          elevation: 5,
                          shadowColor: Colors.red.withOpacity(0.2),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(13),
                          ),
                        ),
                        child: const Text(
                          'Batalkan Pesanan',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  // TEKS DETAIL
  Widget detailText(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 11,
        color: Color(0xFF39445C),
        height: 1.4,
      ),
    );
  }

  // ITEM PELACAKAN STATUS
  Widget trackingItem(
    String title, {
    required Color color,
    required bool isActive,
    bool isLast = false,
  }) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 30,
            child: Column(
              children: [
                Container(
                  width: 13,
                  height: 13,
                  margin: const EdgeInsets.only(top: 2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isActive ? color : Colors.white,
                    border: Border.all(
                      color: isActive ? color : const Color(0xFFB9C9DF),
                      width: 1.5,
                    ),
                  ),
                  child: isActive
                      ? Center(
                          child: Container(
                            width: 5,
                            height: 5,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                          ),
                        )
                      : null,
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 1.5,
                      color: const Color(0xFFE7ECF4),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 21),
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                  color: isActive ? color : const Color(0xFF91A1BC),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
