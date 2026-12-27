import 'package:flutter/material.dart';
import 'profile_screens.dart';

class MitraColors {
  static const Color primaryGreen = Color(0xFF2E6F3E);
  static const Color mediumGreen = Color(0xFF4F8A5B);
  static const Color lightMintCard = Color(0xFFE7F6E9);
  static const Color softLimeIconBg = Color(0xFFDDF0BD);
  static const Color textGrey = Color(0xFF667085);
  static const Color hintGrey = Color(0xFF98A2B3);
}

class MitraTransactionItem {
  final String title;
  final String subtitle;
  final String weightOrAmount;
  final String categoryOrSubAmount;
  final bool isIncome;

  const MitraTransactionItem({
    required this.title,
    required this.subtitle,
    required this.weightOrAmount,
    required this.categoryOrSubAmount,
    this.isIncome = true,
  });
}

class MitraNasabahItem {
  final String name;
  final String phone;
  final double totalKg;
  final Color avatarBg;

  const MitraNasabahItem({
    required this.name,
    required this.phone,
    required this.totalKg,
    required this.avatarBg,
  });
}

class MitraPriceTier {
  final String label;
  String priceText;

  MitraPriceTier({
    required this.label,
    required this.priceText,
  });
}

class MitraMainShell extends StatefulWidget {
  final int initialIndex;
  final String? registeredName;
  final String? registeredEmail;

  const MitraMainShell({
    super.key,
    this.initialIndex = 0,
    this.registeredName,
    this.registeredEmail,
  });

  @override
  State<MitraMainShell> createState() => _MitraMainShellState();
}

class _MitraMainShellState extends State<MitraMainShell> {
  late int _currentIndex;
  final String _mitraName = 'Magot Jaya Bu Nunuk';
  late EcoPoinProfileData _profileData;

  final List<MitraNasabahItem> _nasabahList = [
    const MitraNasabahItem(
      name: 'Maman',
      phone: '081234567801',
      totalKg: 98,
      avatarBg: Color(0xFFCFD8DC),
    ),
    const MitraNasabahItem(
      name: 'Mariana',
      phone: '085743246371',
      totalKg: 360,
      avatarBg: Color(0xFFF8BBD0),
    ),
    const MitraNasabahItem(
      name: 'Jimanti',
      phone: '081234567803',
      totalKg: 78,
      avatarBg: Color(0xFFC5CAE9),
    ),
    const MitraNasabahItem(
      name: 'Hartono',
      phone: '081234567804',
      totalKg: 74,
      avatarBg: Color(0xFFFFE0B2),
    ),
    const MitraNasabahItem(
      name: 'Munir',
      phone: '081234567805',
      totalKg: 69,
      avatarBg: Color(0xFFC8E6C9),
    ),
    const MitraNasabahItem(
      name: 'Sabar',
      phone: '081234567806',
      totalKg: 67,
      avatarBg: Color(0xFFFFCDD2),
    ),
    const MitraNasabahItem(
      name: 'Dani',
      phone: '081234567807',
      totalKg: 64,
      avatarBg: Color(0xFFD1C4E9),
    ),
    const MitraNasabahItem(
      name: 'Mas Bre',
      phone: '081234567808',
      totalKg: 60,
      avatarBg: Color(0xFFF48FB1),
    ),
  ];

  final List<MitraTransactionItem> _transactions = [
    const MitraTransactionItem(
      title: 'Maman',
      subtitle: '15.30 - 17 Januari 2025',
      weightOrAmount: '0,7 Kg',
      categoryOrSubAmount: 'Setor Sampah Organik',
    ),
    const MitraTransactionItem(
      title: 'Maman',
      subtitle: '12.02 - 17 Januari 2025',
      weightOrAmount: '0,3 Kg',
      categoryOrSubAmount: 'Setor Sampah Organik',
    ),
    const MitraTransactionItem(
      title: 'Mariana',
      subtitle: '09.20 - 17 Januari 2025',
      weightOrAmount: '2,7 Kg',
      categoryOrSubAmount: 'Setor Sampah Organik',
    ),
    const MitraTransactionItem(
      title: 'Jimanti',
      subtitle: '14.34 - 16 Januari 2025',
      weightOrAmount: '1 Kg',
      categoryOrSubAmount: 'Setor Sampah Organik',
    ),
    const MitraTransactionItem(
      title: 'Munir',
      subtitle: '11.10 - 16 Januari 2025',
      weightOrAmount: '0,2 Kg',
      categoryOrSubAmount: 'Setor Sampah Organik',
    ),
    const MitraTransactionItem(
      title: 'Hartono',
      subtitle: '09.32 - 16 Januari 2025',
      weightOrAmount: '0,3 Kg',
      categoryOrSubAmount: 'Setor Sampah Organik',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _profileData = EcoPoinProfileData.fromRegistration(
      registeredName: widget.registeredName ?? 'Mariana S.',
      registeredEmail: widget.registeredEmail,
    );
  }

  void _openScanBarcode() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MitraScanBarcodeScreen(
          nasabahList: _nasabahList,
          onTransactionAdded: (newTx, addedKg, nasabahName) {
            setState(() {
              _transactions.insert(0, newTx);
              final idx = _nasabahList.indexWhere((n) => n.name == nasabahName);
              if (idx != -1) {
                final old = _nasabahList[idx];
                _nasabahList[idx] = MitraNasabahItem(
                  name: old.name,
                  phone: old.phone,
                  totalKg: old.totalKg + addedKg,
                  avatarBg: old.avatarBg,
                );
              }
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      MitraDashboardTab(
        mitraName: _mitraName,
        nasabahList: _nasabahList,
        transactions: _transactions,
        onNavigateTab: (index) => setState(() => _currentIndex = index),
        onOpenNasabah: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => MitraNasabahScreen(nasabahList: _nasabahList),
            ),
          );
        },
        onOpenPengaturan: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => EcoPoinProfileSettingsScreen(
                profile: _profileData.copy(),
              ),
            ),
          );
        },
        onOpenHarga: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const MitraPengaturanHargaScreen(),
            ),
          );
        },
      ),
      MitraKeuanganScreen(
        mitraName: _mitraName,
        showBackButton: true,
        onBack: () => setState(() => _currentIndex = 0),
        onAddIncome: (tx) => setState(() => _transactions.insert(0, tx)),
      ),
      const SizedBox.shrink(),
      MitraTransaksiScreen(
        transactions: _transactions,
        showBackButton: true,
        onBack: () => setState(() => _currentIndex = 0),
      ),
      EcoPoinProfileScreen(
        initialProfile: _profileData,
        onProfileChanged: (updated) {
          setState(() {
            _profileData = updated;
          });
        },
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 12,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 68,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavIconButton(
                  icon: Icons.home_rounded,
                  active: _currentIndex == 0,
                  onTap: () => setState(() => _currentIndex = 0),
                ),
                _NavIconButton(
                  icon: Icons.pie_chart_rounded,
                  active: _currentIndex == 1,
                  onTap: () => setState(() => _currentIndex = 1),
                ),
                GestureDetector(
                  onTap: _openScanBarcode,
                  child: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: MitraColors.primaryGreen,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.qr_code_scanner_rounded,
                      color: Colors.white,
                      size: 26,
                    ),
                  ),
                ),
                _NavIconButton(
                  icon: Icons.account_balance_wallet_rounded,
                  active: _currentIndex == 3,
                  onTap: () => setState(() => _currentIndex = 3),
                ),
                _NavIconButton(
                  icon: Icons.person_rounded,
                  active: _currentIndex == 4,
                  onTap: () => setState(() => _currentIndex = 4),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavIconButton extends StatelessWidget {
  final IconData icon;
  final bool active;
  final VoidCallback onTap;

  const _NavIconButton({
    required this.icon,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      icon: Icon(
        icon,
        size: 26,
        color: active ? MitraColors.primaryGreen : const Color(0xFFB0B7C3),
      ),
    );
  }
}

class MitraDashboardTab extends StatefulWidget {
  final String mitraName;
  final List<MitraNasabahItem> nasabahList;
  final List<MitraTransactionItem> transactions;
  final ValueChanged<int> onNavigateTab;
  final VoidCallback onOpenNasabah;
  final VoidCallback onOpenPengaturan;
  final VoidCallback onOpenHarga;

  const MitraDashboardTab({
    super.key,
    this.mitraName = 'Magot Jaya Bu Nunuk',
    required this.nasabahList,
    required this.transactions,
    required this.onNavigateTab,
    required this.onOpenNasabah,
    required this.onOpenPengaturan,
    required this.onOpenHarga,
  });

  @override
  State<MitraDashboardTab> createState() => _MitraDashboardTabState();
}

class _MitraDashboardTabState extends State<MitraDashboardTab> {
  bool _obscureSaldo = false;

  @override
  Widget build(BuildContext context) {
    final activeNasabah = widget.nasabahList.take(4).toList();

    return Column(
      children: [
        Container(
          color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
          child: SafeArea(
            bottom: false,
            child: SizedBox(
              height: 44,
              width: double.infinity,
              child: Center(
                child: OverflowBox(
                  maxWidth: double.infinity,
                  maxHeight: double.infinity,
                  child: Transform.scale(
                    scale: 1.75,
                    child: Image.asset(
                      'assets/images/banner_ecopoin.png',
                      height: 70,
                      fit: BoxFit.contain,
                      filterQuality: FilterQuality.high,
                      errorBuilder: (_, __, ___) => const Text(
                        'EcoPoin',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          color: MitraColors.primaryGreen,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: Container(
            color: MitraColors.primaryGreen,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(
                        children: [
                          const CircleAvatar(
                            radius: 26,
                            backgroundColor: Color(0xFF7EC8E3),
                            child: Icon(
                              Icons.person_rounded,
                              color: Colors.white,
                              size: 30,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Welcome',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: MitraColors.textGrey,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  widget.mitraName,
                                  style: const TextStyle(
                                    fontSize: 19,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.black87,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: MitraColors.mediumGreen.withValues(alpha: 0.72),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const SizedBox(width: 24),
                              const Text(
                                'Total Pemasukan',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                ),
                              ),
                              GestureDetector(
                                onTap: () => setState(
                                  () => _obscureSaldo = !_obscureSaldo,
                                ),
                                child: Icon(
                                  _obscureSaldo
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility_outlined,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _obscureSaldo
                                ? 'Rp. ••••••••••'
                                : 'Rp.12.075.000,00',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.4,
                            ),
                          ),
                          const Divider(
                            color: Colors.white24,
                            height: 20,
                            thickness: 1,
                          ),
                          const Text(
                            'Total Sampah Bulan Ini',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            '940 Kg',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 18),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _ShortcutTile(
                                label: 'Transaksi',
                                icon: Icons.login_rounded,
                                onTap: () => widget.onNavigateTab(3),
                              ),
                              _ShortcutTile(
                                label: 'Nasabah',
                                icon: Icons.groups_rounded,
                                onTap: widget.onOpenNasabah,
                              ),
                              _ShortcutTile(
                                label: 'Keuangan',
                                icon: Icons.account_balance_wallet_rounded,
                                onTap: () => widget.onNavigateTab(1),
                              ),
                              _ShortcutTile(
                                label: 'Pengaturan',
                                icon: Icons.grid_view_rounded,
                                onTap: widget.onOpenPengaturan,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(28),
                      ),
                    ),
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Container(
                            width: 36,
                            height: 4,
                            decoration: BoxDecoration(
                              color: const Color(0xFFD0D5DD),
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Nasabah Paling aktif',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: MitraColors.textGrey,
                              ),
                            ),
                            GestureDetector(
                              onTap: widget.onOpenHarga,
                              child: const Text(
                                'Atur Harga',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: MitraColors.primaryGreen,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: activeNasabah.map((n) {
                            return Column(
                              children: [
                                Container(
                                  width: 56,
                                  height: 56,
                                  decoration: BoxDecoration(
                                    color: n.avatarBg,
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: const Icon(
                                    Icons.person_rounded,
                                    color: Colors.white,
                                    size: 32,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  n.name,
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black87,
                                  ),
                                ),
                              ],
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 22),
                        const Text(
                          'Transaksi',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: MitraColors.textGrey,
                          ),
                        ),
                        const SizedBox(height: 10),
                        if (widget.transactions.isNotEmpty)
                          _TransactionRowTile(item: widget.transactions.first),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ShortcutTile extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _ShortcutTile({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: MitraColors.softLimeIconBg,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              icon,
              color: MitraColors.primaryGreen,
              size: 26,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _TransactionRowTile extends StatelessWidget {
  final MitraTransactionItem item;

  const _TransactionRowTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color(0xFFEAECF0), width: 1),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: MitraColors.lightMintCard,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              item.isIncome
                  ? Icons.receipt_long_rounded
                  : Icons.north_east_rounded,
              color: MitraColors.primaryGreen,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: MitraColors.hintGrey,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                item.weightOrAmount,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                item.categoryOrSubAmount,
                style: const TextStyle(
                  fontSize: 11.5,
                  color: MitraColors.hintGrey,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class MitraNasabahScreen extends StatelessWidget {
  final List<MitraNasabahItem> nasabahList;

  const MitraNasabahScreen({super.key, required this.nasabahList});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _SubPageHeader(title: 'Nasabah'),
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 8, 20, 8),
              child: Text(
                'Total 59 orang',
                style: TextStyle(
                  fontSize: 13.5,
                  color: MitraColors.textGrey,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: nasabahList.length,
                separatorBuilder: (_, __) => const Divider(
                  height: 1,
                  color: Color(0xFFEAECF0),
                ),
                itemBuilder: (context, index) {
                  final item = nasabahList[index];
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(vertical: 8),
                    leading: CircleAvatar(
                      radius: 26,
                      backgroundColor: item.avatarBg,
                      child: const Icon(
                        Icons.person_rounded,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                    title: Text(
                      item.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    subtitle: Text(
                      '${item.totalKg.toStringAsFixed(0)} Kg',
                      style: const TextStyle(
                        fontSize: 13,
                        color: MitraColors.textGrey,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.chevron_right_rounded,
                      color: Colors.black87,
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => MitraSetorSampahScreen(
                            nasabah: item,
                            recentTransactions: const [],
                            onSaveSetor: (_, __) {},
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MitraTransaksiScreen extends StatefulWidget {
  final List<MitraTransactionItem> transactions;
  final bool showBackButton;
  final VoidCallback? onBack;

  const MitraTransaksiScreen({
    super.key,
    required this.transactions,
    this.showBackButton = true,
    this.onBack,
  });

  @override
  State<MitraTransaksiScreen> createState() => _MitraTransaksiScreenState();
}

class _MitraTransaksiScreenState extends State<MitraTransaksiScreen> {
  String _selectedFilter = 'Semua';

  @override
  Widget build(BuildContext context) {
    final filtered = widget.transactions.where((t) {
      if (_selectedFilter == 'Uang Masuk') return t.isIncome;
      if (_selectedFilter == 'Uang Keluar') return !t.isIncome;
      return true;
    }).toList();

    return SafeArea(
      child: Column(
        children: [
          _SubPageHeader(
            title: 'Transaksi',
            showBackButton: widget.showBackButton,
            onBack: widget.onBack,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              children: [
                _FilterChipBtn(
                  label: 'Semua',
                  selected: _selectedFilter == 'Semua',
                  onTap: () => setState(() => _selectedFilter = 'Semua'),
                ),
                const SizedBox(width: 8),
                _FilterChipBtn(
                  label: 'Uang Masuk',
                  selected: _selectedFilter == 'Uang Masuk',
                  onTap: () => setState(() => _selectedFilter = 'Uang Masuk'),
                ),
                const SizedBox(width: 8),
                _FilterChipBtn(
                  label: 'Uang Keluar',
                  selected: _selectedFilter == 'Uang Keluar',
                  onTap: () => setState(() => _selectedFilter = 'Uang Keluar'),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Text(
                    'Filter',
                    style: TextStyle(
                      color: Color(0xFF1877F2),
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                  label: const Icon(
                    Icons.filter_alt_rounded,
                    size: 16,
                    color: Color(0xFF1877F2),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                return _TransactionRowTile(item: filtered[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChipBtn extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChipBtn({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected
                ? MitraColors.primaryGreen
                : const Color(0xFFD0D5DD),
            width: selected ? 1.4 : 1,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            color: selected ? Colors.black87 : MitraColors.hintGrey,
          ),
        ),
      ),
    );
  }
}

class MitraKeuanganScreen extends StatefulWidget {
  final String mitraName;
  final bool showBackButton;
  final VoidCallback? onBack;
  final ValueChanged<MitraTransactionItem>? onAddIncome;

  const MitraKeuanganScreen({
    super.key,
    this.mitraName = 'Magot Jaya Bu Nunuk',
    this.showBackButton = true,
    this.onBack,
    this.onAddIncome,
  });

  @override
  State<MitraKeuanganScreen> createState() => _MitraKeuanganScreenState();
}

class _MitraKeuanganScreenState extends State<MitraKeuanganScreen> {
  String _selectedPeriod = 'Semua';

  final List<MitraTransactionItem> _financeList = [
    const MitraTransactionItem(
      title: 'Jual Magot',
      subtitle: '05.30 - 19 Januari 2025',
      weightOrAmount: 'Rp. 600.000',
      categoryOrSubAmount: '100 Kg',
      isIncome: true,
    ),
    const MitraTransactionItem(
      title: 'Kotoran Magot',
      subtitle: '12.35 - 18 Januari 2025',
      weightOrAmount: 'Rp. 900.000',
      categoryOrSubAmount: '150 Kg',
      isIncome: true,
    ),
    const MitraTransactionItem(
      title: 'Pupuk',
      subtitle: '09.30 - 17 Januari 2025',
      weightOrAmount: 'Rp. 1.200.000',
      categoryOrSubAmount: '200 Kg',
      isIncome: true,
    ),
  ];

  void _openTambahPemasukanSheet() {
    final tanggalCtrl = TextEditingController();
    final jumlahCtrl = TextEditingController();
    final jenisCtrl = TextEditingController();
    final timbanganCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            24,
            24,
            24,
            MediaQuery.of(sheetContext).viewInsets.bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: tanggalCtrl,
                decoration: InputDecoration(
                  hintText: 'Tanggal',
                  hintStyle: const TextStyle(color: MitraColors.hintGrey),
                  suffixIcon: const Icon(
                    Icons.calendar_month_outlined,
                    color: MitraColors.textGrey,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Color(0xFFD0D5DD)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: MitraColors.primaryGreen,
                      width: 1.5,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: jumlahCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: 'Jumlah uang masuk (Rp.)',
                  hintStyle: const TextStyle(color: MitraColors.hintGrey),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Color(0xFFD0D5DD)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: MitraColors.primaryGreen,
                      width: 1.5,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: jenisCtrl,
                decoration: InputDecoration(
                  hintText: 'Jenis Transaksi',
                  hintStyle: const TextStyle(color: MitraColors.hintGrey),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Color(0xFFD0D5DD)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: MitraColors.primaryGreen,
                      width: 1.5,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: timbanganCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: 'Timbangan (Kg)',
                  hintStyle: const TextStyle(color: MitraColors.hintGrey),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Color(0xFFD0D5DD)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: MitraColors.primaryGreen,
                      width: 1.5,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    final jenis = jenisCtrl.text.trim().isEmpty
                        ? 'Pemasukan Mitra'
                        : jenisCtrl.text.trim();
                    final jumlah = jumlahCtrl.text.trim().isEmpty
                        ? 'Rp. 250.000'
                        : 'Rp. ${jumlahCtrl.text.trim()}';
                    final kg = timbanganCtrl.text.trim().isEmpty
                        ? '25 Kg'
                        : '${timbanganCtrl.text.trim()} Kg';
                    final tgl = tanggalCtrl.text.trim().isEmpty
                        ? 'Hari ini'
                        : tanggalCtrl.text.trim();

                    final newItem = MitraTransactionItem(
                      title: jenis,
                      subtitle: tgl,
                      weightOrAmount: jumlah,
                      categoryOrSubAmount: kg,
                      isIncome: true,
                    );

                    setState(() => _financeList.insert(0, newItem));
                    widget.onAddIncome?.call(newItem);
                    Navigator.pop(sheetContext);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: MitraColors.primaryGreen,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  child: const Text(
                    'SIMPAN',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final periods = ['Semua', 'Bulan ini', 'Bulan lalu', 'Pilih bulan'];

    return SafeArea(
      child: Column(
        children: [
          _SubPageHeader(
            title: 'Keuangan',
            showBackButton: widget.showBackButton,
            onBack: widget.onBack,
          ),
          Expanded(
            child: Container(
              color: MitraColors.primaryGreen,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 14),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          children: [
                            const CircleAvatar(
                              radius: 26,
                              backgroundColor: Color(0xFF7EC8E3),
                              child: Icon(
                                Icons.person_rounded,
                                color: Colors.white,
                                size: 30,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Welcome',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: MitraColors.textGrey,
                                  ),
                                ),
                                Text(
                                  widget.mitraName,
                                  style: const TextStyle(
                                    fontSize: 19,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.black87,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      child: Row(
                        children: periods.map((p) {
                          final active = _selectedPeriod == p;
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: GestureDetector(
                              onTap: () => setState(() => _selectedPeriod = p),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: active
                                      ? Colors.white
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: Colors.white70),
                                ),
                                child: Row(
                                  children: [
                                    Text(
                                      p,
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w600,
                                        color: active
                                            ? MitraColors.primaryGreen
                                            : Colors.white,
                                      ),
                                    ),
                                    if (p == 'Pilih bulan') ...[
                                      const SizedBox(width: 4),
                                      Icon(
                                        Icons.keyboard_arrow_down_rounded,
                                        size: 16,
                                        color: active
                                            ? MitraColors.primaryGreen
                                            : Colors.white,
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: MitraColors.mediumGreen.withValues(alpha: 0.72),
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: Column(
                          children: [
                            const Text(
                              'Pemasukan',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CircleAvatar(
                                  radius: 14,
                                  backgroundColor: Colors.white,
                                  child: Icon(
                                    Icons.arrow_upward_rounded,
                                    color: Colors.redAccent,
                                    size: 18,
                                  ),
                                ),
                                SizedBox(width: 10),
                                Text(
                                  'Rp.12.075.000,00',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 27,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                            const Divider(color: Colors.white24, height: 22),
                            const Text(
                              'Pengeluaran',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CircleAvatar(
                                  radius: 14,
                                  backgroundColor: Colors.white,
                                  child: Icon(
                                    Icons.arrow_downward_rounded,
                                    color: MitraColors.primaryGreen,
                                    size: 18,
                                  ),
                                ),
                                SizedBox(width: 10),
                                Text(
                                  'Rp.4.805.000,00',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 27,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(28),
                        ),
                      ),
                      padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: ElevatedButton(
                              onPressed: _openTambahPemasukanSheet,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: MitraColors.primaryGreen,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(24),
                                ),
                              ),
                              child: const Text(
                                'TAMBAH PEMASUKAN',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.4,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 18),
                          const Text(
                            'Transaksi',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: MitraColors.textGrey,
                            ),
                          ),
                          const SizedBox(height: 8),
                          ..._financeList.map(
                            (item) => ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                vertical: 4,
                              ),
                              leading: CircleAvatar(
                                radius: 18,
                                backgroundColor: const Color(0xFFFFEBEE),
                                child: const Icon(
                                  Icons.arrow_upward_rounded,
                                  color: Colors.redAccent,
                                  size: 18,
                                ),
                              ),
                              title: Text(
                                item.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                ),
                              ),
                              subtitle: Text(
                                item.subtitle,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: MitraColors.hintGrey,
                                ),
                              ),
                              trailing: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    item.weightOrAmount,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 14.5,
                                    ),
                                  ),
                                  Text(
                                    item.categoryOrSubAmount,
                                    style: const TextStyle(
                                      fontSize: 11.5,
                                      color: MitraColors.hintGrey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MitraScanBarcodeScreen extends StatefulWidget {
  final List<MitraNasabahItem> nasabahList;
  final void Function(
    MitraTransactionItem newTx,
    double addedKg,
    String nasabahName,
  ) onTransactionAdded;

  const MitraScanBarcodeScreen({
    super.key,
    required this.nasabahList,
    required this.onTransactionAdded,
  });

  @override
  State<MitraScanBarcodeScreen> createState() => _MitraScanBarcodeScreenState();
}

class _MitraScanBarcodeScreenState extends State<MitraScanBarcodeScreen> {
  late MitraNasabahItem _scannedNasabah;

  @override
  void initState() {
    super.initState();
    _scannedNasabah = widget.nasabahList.firstWhere(
      (n) => n.name == 'Mariana',
      orElse: () => widget.nasabahList.first,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2E6F3E),
      body: SafeArea(
        child: Column(
          children: [
            const _SubPageHeader(title: 'Scan Barcode'),
            Expanded(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: double.infinity,
                    height: double.infinity,
                    color: const Color(0xFF3E7B4C),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 210,
                          height: 210,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: Colors.white,
                              width: 3,
                            ),
                          ),
                          child: const Icon(
                            Icons.qr_code_2_rounded,
                            size: 165,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 110),
                      ],
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(24, 24, 24, 28),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(28),
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: MitraColors.primaryGreen,
                                width: 1.2,
                              ),
                            ),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 24,
                                  backgroundColor: _scannedNasabah.avatarBg,
                                  child: const Icon(
                                    Icons.person_rounded,
                                    color: Colors.white,
                                    size: 28,
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _scannedNasabah.name,
                                      style: const TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.w700,
                                        color: MitraColors.primaryGreen,
                                      ),
                                    ),
                                    Text(
                                      _scannedNasabah.phone,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: MitraColors.hintGrey,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => MitraSetorSampahScreen(
                                      nasabah: _scannedNasabah,
                                      recentTransactions: const [
                                        MitraTransactionItem(
                                          title: 'Mariana',
                                          subtitle: '09.32 - 16 Januari 2025',
                                          weightOrAmount: '0,3 Kg',
                                          categoryOrSubAmount:
                                              'Setor Sampah Organik',
                                        ),
                                        MitraTransactionItem(
                                          title: 'Mariana',
                                          subtitle: '09.30 - 16 Januari 2025',
                                          weightOrAmount: '0,4 Kg',
                                          categoryOrSubAmount:
                                              'Setor Sampah Organik',
                                        ),
                                      ],
                                      onSaveSetor: (newTx, addedKg) {
                                        widget.onTransactionAdded(
                                          newTx,
                                          addedKg,
                                          _scannedNasabah.name,
                                        );
                                      },
                                    ),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: MitraColors.primaryGreen,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(24),
                                ),
                              ),
                              child: const Text(
                                'SETOR',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                          ),
                        ],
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
}

class MitraSetorSampahScreen extends StatefulWidget {
  final MitraNasabahItem nasabah;
  final List<MitraTransactionItem> recentTransactions;
  final void Function(MitraTransactionItem newTx, double addedKg) onSaveSetor;

  const MitraSetorSampahScreen({
    super.key,
    required this.nasabah,
    required this.recentTransactions,
    required this.onSaveSetor,
  });

  @override
  State<MitraSetorSampahScreen> createState() => _MitraSetorSampahScreenState();
}

class _MitraSetorSampahScreenState extends State<MitraSetorSampahScreen> {
  final TextEditingController _beratCtrl = TextEditingController();
  late double _currentTotalKg;
  late List<MitraTransactionItem> _items;

  @override
  void initState() {
    super.initState();
    _currentTotalKg = widget.nasabah.totalKg;
    _items = List.from(widget.recentTransactions);
  }

  @override
  void dispose() {
    _beratCtrl.dispose();
    super.dispose();
  }

  void _simpanSetor() {
    final parsed = double.tryParse(_beratCtrl.text.replaceAll(',', '.').trim());
    if (parsed == null || parsed <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Masukkan berat sampah (Kg) yang valid.')),
      );
      return;
    }

    final formattedKg = '${parsed.toString().replaceAll('.', ',')} Kg';
    final newTx = MitraTransactionItem(
      title: widget.nasabah.name,
      subtitle: 'Baru saja - Setor Sampah',
      weightOrAmount: formattedKg,
      categoryOrSubAmount: 'Setor Sampah Organik',
    );

    setState(() {
      _currentTotalKg += parsed;
      _items.insert(0, newTx);
      _beratCtrl.clear();
    });

    widget.onSaveSetor(newTx, parsed);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Setoran $formattedKg atas nama ${widget.nasabah.name} disimpan.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MitraColors.primaryGreen,
      body: SafeArea(
        child: Column(
          children: [
            const _SubPageHeader(title: 'Setor Sampah'),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: MitraColors.lightMintCard,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 30,
                              backgroundColor: widget.nasabah.avatarBg,
                              child: const Icon(
                                Icons.person_rounded,
                                color: Colors.white,
                                size: 34,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'nasabah',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: MitraColors.mediumGreen,
                                    ),
                                  ),
                                  Text(
                                    widget.nasabah.name,
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w700,
                                      color: MitraColors.primaryGreen,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'total sampah',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: MitraColors.mediumGreen,
                                  ),
                                ),
                                Text(
                                  '${_currentTotalKg.toStringAsFixed(0)} Kg',
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w700,
                                    color: MitraColors.primaryGreen,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Timbangan Sampah',
                              style: TextStyle(
                                fontSize: 12.5,
                                color: MitraColors.textGrey,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 10),
                            TextField(
                              controller: _beratCtrl,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                decimal: true,
                              ),
                              decoration: InputDecoration(
                                hintText: 'Berat Sampah (Kg)',
                                hintStyle: const TextStyle(
                                  color: MitraColors.hintGrey,
                                ),
                                filled: true,
                                fillColor: const Color(0xFFF2F4F7),
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 16,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            SizedBox(
                              width: double.infinity,
                              height: 52,
                              child: ElevatedButton(
                                onPressed: _simpanSetor,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: MitraColors.primaryGreen,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(26),
                                  ),
                                ),
                                child: const Text(
                                  'SIMPAN',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(28),
                        ),
                      ),
                      padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Transaksi',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: MitraColors.textGrey,
                            ),
                          ),
                          const SizedBox(height: 8),
                          ..._items.map((t) => _TransactionRowTile(item: t)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MitraPengaturanHargaScreen extends StatefulWidget {
  const MitraPengaturanHargaScreen({super.key});

  @override
  State<MitraPengaturanHargaScreen> createState() =>
      _MitraPengaturanHargaScreenState();
}

class _MitraPengaturanHargaScreenState
    extends State<MitraPengaturanHargaScreen> {
  final _bobotCtrl = TextEditingController();
  final _hargaCtrl = TextEditingController();

  final List<MitraPriceTier> _tiers = [
    MitraPriceTier(label: 'Harga HOREKA', priceText: 'Rp. 0'),
    MitraPriceTier(label: 'Harga Umum', priceText: 'Rp. 500/kg'),
    MitraPriceTier(label: 'Harga Petani', priceText: 'Rp. 1000/kg'),
  ];

  @override
  void dispose() {
    _bobotCtrl.dispose();
    _hargaCtrl.dispose();
    super.dispose();
  }

  void _tambahHarga() {
    if (_hargaCtrl.text.trim().isEmpty) return;
    final label = _bobotCtrl.text.trim().isEmpty
        ? 'Harga Tambahan'
        : 'Harga ${_bobotCtrl.text.trim()} Kg';
    setState(() {
      _tiers.add(
        MitraPriceTier(
          label: label,
          priceText: 'Rp. ${_hargaCtrl.text.trim()}/kg',
        ),
      );
      _bobotCtrl.clear();
      _hargaCtrl.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MitraColors.primaryGreen,
      body: SafeArea(
        child: Column(
          children: [
            const _SubPageHeader(title: 'Pengaturan Harga'),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    ...List.generate(_tiers.length, (index) {
                      final tier = _tiers[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 14),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: MitraColors.lightMintCard,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 56,
                              height: 44,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(
                                Icons.payments_outlined,
                                color: MitraColors.primaryGreen,
                                size: 28,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    tier.label,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: MitraColors.primaryGreen,
                                    ),
                                  ),
                                  Text(
                                    tier.priceText,
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w700,
                                      color: MitraColors.primaryGreen,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () {},
                              icon: const Icon(
                                Icons.edit_square,
                                color: Color(0xFF1565C0),
                              ),
                            ),
                            IconButton(
                              onPressed: () =>
                                  setState(() => _tiers.removeAt(index)),
                              icon: const Icon(
                                Icons.delete_rounded,
                                color: Color(0xFFE53935),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Ubah Harga',
                            style: TextStyle(
                              fontSize: 12.5,
                              color: MitraColors.textGrey,
                            ),
                          ),
                          const SizedBox(height: 10),
                          TextField(
                            controller: _bobotCtrl,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              hintText: 'Bobot (Kg)',
                              hintStyle:
                                  const TextStyle(color: MitraColors.hintGrey),
                              filled: true,
                              fillColor: const Color(0xFFF2F4F7),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            controller: _hargaCtrl,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              hintText: 'Harga (Rp.)',
                              hintStyle:
                                  const TextStyle(color: MitraColors.hintGrey),
                              filled: true,
                              fillColor: const Color(0xFFF2F4F7),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                          const SizedBox(height: 18),
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: _tambahHarga,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: MitraColors.primaryGreen,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(24),
                                ),
                              ),
                              child: const Text(
                                'TAMBAH',
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                            ),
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
      ),
    );
  }
}

class _SubPageHeader extends StatelessWidget {
  final String title;
  final bool showBackButton;
  final VoidCallback? onBack;

  const _SubPageHeader({
    required this.title,
    this.showBackButton = true,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          if (showBackButton) ...[
            GestureDetector(
              onTap: onBack ?? () => Navigator.maybePop(context),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFEAECF0)),
                ),
                child: const Icon(
                  Icons.chevron_left_rounded,
                  size: 24,
                  color: Colors.black87,
                ),
              ),
            ),
            const SizedBox(width: 14),
          ],
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}