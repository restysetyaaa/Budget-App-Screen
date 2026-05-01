import 'package:flutter/material.dart';

void main() {
  runApp(const FinanceApp());
}

class FinanceApp extends StatelessWidget {
  const FinanceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Evaluasi - Budgeting App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0A1628),
          brightness: Brightness.light,
        ),
        fontFamily: 'Poppins',
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // appbar
                  _buildAppBar(),

                  const SizedBox(height: 20),

                  // widget utama
                  _buildSaldoCard(),

                  const SizedBox(height: 20),

                  // ikon
                  _buildMenuIkon(),

                  const SizedBox(height: 20),

                  // tranaksi terakhir
                  _buildTransaksiTerakhir(),

                  const SizedBox(height: 20),
                ],
              ),
            ),

            // button catat transaksi
            Positioned(
              bottom: 24,
              left: 0,
              right: 0,
              child: Center(child: _buildFAB()),
            ),
          ],
        ),
      ),
    );
  }

  // app bar
  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Halo, Asahi!',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF9AA3B2),
                  letterSpacing: 0.2,
                ),
              ),
              const SizedBox(height: 2),
              const Text(
                'Selamat Pagi ☀️',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0D1B2A),
                  letterSpacing: -0.3,
                ),
              ),
            ],
          ),
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [Color(0xFF4F8EF7), Color(0xFF0A1628)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF4F8EF7).withOpacity(0.35),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Center(
              child: Text(
                'A',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // widget saldo
  Widget _buildSaldoCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(
            colors: [Color(0xFF0A1628), Color(0xFF1A3A5C)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF0A1628).withOpacity(0.45),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Dekorasi lingkaran latar
            Positioned(
              top: -30,
              right: -30,
              child: Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.04),
                ),
              ),
            ),
            Positioned(
              bottom: -20,
              left: -20,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.04),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Label
                  Text(
                    'Total Saldo Anda',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white.withOpacity(0.6),
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0.4,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Nominal Saldo
                  const Text(
                    'Rp 12.750.000',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Pemasukan & Pengeluaran
                  Row(
                    children: [
                      Expanded(
                        child: _buildSaldoItem(
                          icon: Icons.arrow_downward_rounded,
                          label: 'Pemasukan',
                          nominal: 'Rp 8.500.000',
                          iconColor: const Color(0xFF4ADE80),
                          bgColor: const Color(0xFF4ADE80).withOpacity(0.15),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildSaldoItem(
                          icon: Icons.arrow_upward_rounded,
                          label: 'Pengeluaran',
                          nominal: 'Rp 5.750.000',
                          iconColor: const Color(0xFFF87171),
                          bgColor: const Color(0xFFF87171).withOpacity(0.15),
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

  // icon
  Widget _buildSaldoItem({
    required IconData icon,
    required String label,
    required String nominal,
    required Color iconColor,
    required Color bgColor,
  }) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: iconColor, size: 18),
        ),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: Colors.white.withOpacity(0.55),
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              nominal,
              style: const TextStyle(
                fontSize: 13,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ikon
  Widget _buildMenuIkon() {
    final menus = [
      {
        'icon': Icons.account_balance_wallet_rounded,
        'label': 'Dompet',
        'color': const Color(0xFF4F8EF7),
      },
      {
        'icon': Icons.bar_chart_rounded,
        'label': 'Laporan',
        'color': const Color(0xFF34D399),
      },
      {
        'icon': Icons.receipt_long_rounded,
        'label': 'Tagihan',
        'color': const Color(0xFFFB923C),
      },
      {
        'icon': Icons.grid_view_rounded,
        'label': 'Lainnya',
        'color': const Color(0xFFA78BFA),
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: menus.map((m) {
            final color = m['color'] as Color;
            return Column(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Icon(m['icon'] as IconData, color: color, size: 24),
                ),
                const SizedBox(height: 8),
                Text(
                  m['label'] as String,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF4A5568),
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }

  // transaksi terakhir
  Widget _buildTransaksiTerakhir() {
    final transaksi = [
      {
        'icon': Icons.shopping_bag_rounded,
        'judul': 'Belanja Online',
        'kategori': 'Belanja',
        'nominal': '- Rp 320.000',
        'iconColor': const Color(0xFFF87171),
        'bgColor': const Color(0xFFFEE2E2),
        'isExpense': true,
      },
      {
        'icon': Icons.fastfood_rounded,
        'judul': 'Makan Siang',
        'kategori': 'Makanan',
        'nominal': '- Rp 45.000',
        'iconColor': const Color(0xFFFB923C),
        'bgColor': const Color(0xFFFFF0E6),
        'isExpense': true,
      },
      {
        'icon': Icons.account_balance_rounded,
        'judul': 'Gaji Bulanan',
        'kategori': 'Pemasukan',
        'nominal': '+ Rp 8.500.000',
        'iconColor': const Color(0xFF4ADE80),
        'bgColor': const Color(0xFFDCFCE7),
        'isExpense': false,
      },
      {
        'icon': Icons.electric_bolt_rounded,
        'judul': 'Tagihan Listrik',
        'kategori': 'Utilitas',
        'nominal': '- Rp 215.000',
        'iconColor': const Color(0xFFFBBF24),
        'bgColor': const Color(0xFFFEF9C3),
        'isExpense': true,
      },
      {
        'icon': Icons.local_taxi_rounded,
        'judul': 'Ojek Online',
        'kategori': 'Transportasi',
        'nominal': '- Rp 22.000',
        'iconColor': const Color(0xFF818CF8),
        'bgColor': const Color(0xFFEEF2FF),
        'isExpense': true,
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Transaksi Terakhir',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0D1B2A),
                    letterSpacing: -0.2,
                  ),
                ),
                Text(
                  'Lihat Semua',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF4F8EF7),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...transaksi.asMap().entries.map((entry) {
              final i = entry.key;
              final t = entry.value;
              return Column(
                children: [
                  _buildTransaksiItem(t),
                  if (i < transaksi.length - 1)
                    Divider(
                      height: 20,
                      color: const Color(0xFFF1F5F9),
                      thickness: 1,
                    ),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildTransaksiItem(Map<String, dynamic> t) {
    final isExpense = t['isExpense'] as bool;
    return Row(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: t['bgColor'] as Color,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(
            t['icon'] as IconData,
            color: t['iconColor'] as Color,
            size: 22,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                t['judul'] as String,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF0D1B2A),
                ),
              ),
              const SizedBox(height: 3),
              Text(
                t['kategori'] as String,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF9AA3B2),
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
        Text(
          t['nominal'] as String,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: isExpense
                ? const Color(0xFFF87171)
                : const Color(0xFF34D399),
          ),
        ),
      ],
    );
  }

  Widget _buildFAB() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        gradient: const LinearGradient(
          colors: [Color(0xFF1A3A5C), Color(0xFF0A1628)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0A1628).withOpacity(0.5),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(32),
          onTap: () {},
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.add_rounded, color: Colors.white, size: 20),
                SizedBox(width: 8),
                Text(
                  'Catat Transaksi',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                    letterSpacing: 0.2,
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
