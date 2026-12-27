import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ProfileColors {
  static const Color primaryGreen = Color(0xFF1A6B42);
  static const Color deepGreen = Color(0xFF0F4C2E);
  static const Color softGreenAccent = Color(0xFFDDF0BD);
  static const Color lightGreenBadge = Color(0xFFE7F6E9);
  static const Color textGrey = Color(0xFF667085);
  static const Color hintGrey = Color(0xFF98A2B3);
  static const Color borderGrey = Color(0xFFEAECF0);
}

class EcoPoinProfileData {
  String displayName;
  String fullName;
  String email;
  String castag;
  String accountNumber;
  String mobileNumber;
  String idNo;
  String npwpStatus;
  String primaryDevice;
  String appVersion;
  bool onlinePayment;
  bool atmWithdrawals;
  bool paymentAbroad;
  bool turnOffCard;
  bool darkTheme;

  EcoPoinProfileData({
    required this.displayName,
    required this.fullName,
    required this.email,
    required this.castag,
    required this.accountNumber,
    required this.mobileNumber,
    required this.idNo,
    required this.npwpStatus,
    required this.primaryDevice,
    required this.appVersion,
    this.onlinePayment = true,
    this.atmWithdrawals = true,
    this.paymentAbroad = false,
    this.turnOffCard = false,
    this.darkTheme = false,
  });

  factory EcoPoinProfileData.fromRegistration({
    required String registeredName,
    String? registeredEmail,
    String? registeredPhone,
  }) {
    final cleanName = registeredName.trim().isEmpty
        ? 'Mariana S.'
        : registeredName.trim();
    final cleanEmail = (registeredEmail == null || registeredEmail.trim().isEmpty)
        ? 'marianasword@gmail.com'
        : registeredEmail.trim();
    final cleanPhone = (registeredPhone == null || registeredPhone.trim().isEmpty)
        ? '+6289617923533'
        : registeredPhone.trim();

    return EcoPoinProfileData(
      displayName: cleanName,
      fullName: cleanName,
      email: cleanEmail,
      castag: '\$nextarui',
      accountNumber: '903402383011',
      mobileNumber: cleanPhone,
      idNo: '120394828412',
      npwpStatus: 'Already Uploaded',
      primaryDevice: 'Redmi M2004',
      appVersion: '3.0.2(7722)',
    );
  }

  EcoPoinProfileData copy() {
    return EcoPoinProfileData(
      displayName: displayName,
      fullName: fullName,
      email: email,
      castag: castag,
      accountNumber: accountNumber,
      mobileNumber: mobileNumber,
      idNo: idNo,
      npwpStatus: npwpStatus,
      primaryDevice: primaryDevice,
      appVersion: appVersion,
      onlinePayment: onlinePayment,
      atmWithdrawals: atmWithdrawals,
      paymentAbroad: paymentAbroad,
      turnOffCard: turnOffCard,
      darkTheme: darkTheme,
    );
  }
}

class EcoPoinProfileScreen extends StatefulWidget {
  final String? registeredName;
  final String? registeredEmail;
  final String? registeredPhone;
  final EcoPoinProfileData? initialProfile;
  final ValueChanged<EcoPoinProfileData>? onProfileChanged;
  final VoidCallback? onBack;
  final bool showBackButton;

  const EcoPoinProfileScreen({
    super.key,
    this.registeredName,
    this.registeredEmail,
    this.registeredPhone,
    this.initialProfile,
    this.onProfileChanged,
    this.onBack,
    this.showBackButton = false,
  });

  @override
  State<EcoPoinProfileScreen> createState() => _EcoPoinProfileScreenState();
}

class _EcoPoinProfileScreenState extends State<EcoPoinProfileScreen> {
  late EcoPoinProfileData _profile;
  bool _isAccountCardExpanded = false;

  @override
  void initState() {
    super.initState();
    if (widget.initialProfile != null) {
      _profile = widget.initialProfile!.copy();
      if (widget.registeredName != null &&
          widget.registeredName!.trim().isNotEmpty) {
        _profile.displayName = widget.registeredName!.trim();
        _profile.fullName = widget.registeredName!.trim();
      }
      if (widget.registeredEmail != null &&
          widget.registeredEmail!.trim().isNotEmpty) {
        _profile.email = widget.registeredEmail!.trim();
      }
    } else {
      _profile = EcoPoinProfileData.fromRegistration(
        registeredName: widget.registeredName ?? 'Mariana S.',
        registeredEmail: widget.registeredEmail,
        registeredPhone: widget.registeredPhone,
      );
    }
  }

  void _notifyChange() {
    widget.onProfileChanged?.call(_profile.copy());
  }

  void _copyValue(String label, String value) {
    Clipboard.setData(ClipboardData(text: value));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$label ($value) disalin ke clipboard.'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  Future<void> _openDetailProfileSheet() async {
    final updated = await showModalBottomSheet<EcoPoinProfileData>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _DetailProfileModalSheet(profile: _profile.copy()),
    );

    if (updated != null) {
      setState(() {
        _profile = updated;
        if (_profile.displayName.trim().isEmpty) {
          _profile.displayName = _profile.fullName;
        }
      });
      _notifyChange();
    }
  }

  Future<void> _openSettingsPage() async {
    final updated = await Navigator.push<EcoPoinProfileData>(
      context,
      MaterialPageRoute(
        builder: (_) => EcoPoinProfileSettingsScreen(profile: _profile.copy()),
      ),
    );

    if (updated != null) {
      setState(() => _profile = updated);
      _notifyChange();
    }
  }

  void _openHelpSupportSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 38,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD0D5DD),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Help Support',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Butuh bantuan terkait akun, setoran sampah, atau keamanan?',
                style: TextStyle(fontSize: 13, color: ProfileColors.textGrey),
              ),
              const SizedBox(height: 16),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: ProfileColors.lightGreenBadge,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.support_agent_rounded,
                    color: ProfileColors.primaryGreen,
                  ),
                ),
                title: const Text(
                  'Pusat Bantuan EcoPoin',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14.5),
                ),
                subtitle: const Text(
                  'support@ecopoin.id • Senin - Minggu (08.00 - 21.00)',
                  style: TextStyle(fontSize: 12, color: ProfileColors.hintGrey),
                ),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _copyValue('Email Bantuan', 'support@ecopoin.id');
                },
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                height: 46,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(sheetContext),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ProfileColors.primaryGreen,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
                    ),
                  ),
                  child: const Text(
                    'Tutup',
                    style: TextStyle(fontWeight: FontWeight.w600),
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
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF1B7347),
                    Color(0xFF145A37),
                    Color(0xFF0D4227),
                  ],
                ),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(28),
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 26),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              if (widget.showBackButton) ...[
                                GestureDetector(
                                  onTap: widget.onBack ??
                                      () => Navigator.maybePop(context),
                                  child: const Padding(
                                    padding: EdgeInsets.only(right: 10),
                                    child: Icon(
                                      Icons.arrow_back_rounded,
                                      color: Colors.white,
                                      size: 22,
                                    ),
                                  ),
                                ),
                              ],
                              const Text(
                                'Profile',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          IconButton(
                            onPressed: _openSettingsPage,
                            tooltip: 'Settings',
                            icon: const Icon(
                              Icons.settings_outlined,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      GestureDetector(
                        onTap: _openDetailProfileSheet,
                        child: Container(
                          width: 78,
                          height: 78,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2.5),
                            color: const Color(0xFFAED581),
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              'assets/images/avatar_profile.png',
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => const Icon(
                                Icons.person_rounded,
                                size: 46,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _profile.displayName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _profile.email,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.fromLTRB(18, 16, 18, 10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.08),
                              blurRadius: 14,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Personal Account Information',
                                  style: TextStyle(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.black87,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: _openDetailProfileSheet,
                                  child: const Text(
                                    'Detail',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: ProfileColors.primaryGreen,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  '\$Castag',
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    color: ProfileColors.hintGrey,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Text(
                                      _profile.castag,
                                      style: const TextStyle(
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    GestureDetector(
                                      onTap: () => _copyValue(
                                        '\$Castag',
                                        _profile.castag,
                                      ),
                                      child: const Icon(
                                        Icons.copy_rounded,
                                        size: 16,
                                        color: ProfileColors.textGrey,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Account Number',
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    color: ProfileColors.hintGrey,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Text(
                                      _profile.accountNumber,
                                      style: const TextStyle(
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    GestureDetector(
                                      onTap: () => _copyValue(
                                        'Account Number',
                                        _profile.accountNumber,
                                      ),
                                      child: const Icon(
                                        Icons.copy_rounded,
                                        size: 16,
                                        color: ProfileColors.textGrey,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            if (_isAccountCardExpanded) ...[
                              const Divider(
                                height: 20,
                                color: ProfileColors.borderGrey,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Mobile Number',
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      color: ProfileColors.hintGrey,
                                    ),
                                  ),
                                  Text(
                                    _profile.mobileNumber,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'NPWP',
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      color: ProfileColors.hintGrey,
                                    ),
                                  ),
                                  Text(
                                    _profile.npwpStatus,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: ProfileColors.primaryGreen,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                            const SizedBox(height: 6),
                            GestureDetector(
                              onTap: () => setState(
                                () => _isAccountCardExpanded =
                                    !_isAccountCardExpanded,
                              ),
                              child: Icon(
                                _isAccountCardExpanded
                                    ? Icons.keyboard_arrow_up_rounded
                                    : Icons.keyboard_arrow_down_rounded,
                                color: Colors.black87,
                                size: 22,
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
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'General',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: ProfileColors.textGrey,
                    ),
                  ),
                  const SizedBox(height: 14),
                  _GeneralSwitchRow(
                    icon: Icons.credit_score_rounded,
                    title: 'Online Payment',
                    subtitle: 'Unblock PIN or CVV and more',
                    value: _profile.onlinePayment,
                    onChanged: (val) {
                      setState(() => _profile.onlinePayment = val);
                      _notifyChange();
                    },
                  ),
                  const SizedBox(height: 16),
                  _GeneralSwitchRow(
                    icon: Icons.payments_outlined,
                    title: 'ATM Withdrawals',
                    subtitle: 'Enable cash withdrawals',
                    value: _profile.atmWithdrawals,
                    onChanged: (val) {
                      setState(() => _profile.atmWithdrawals = val);
                      _notifyChange();
                    },
                  ),
                  const SizedBox(height: 16),
                  _GeneralSwitchRow(
                    icon: Icons.account_balance_wallet_outlined,
                    title: 'Payment Abroad',
                    subtitle: 'Enable this card abroad',
                    value: _profile.paymentAbroad,
                    onChanged: (val) {
                      setState(() => _profile.paymentAbroad = val);
                      _notifyChange();
                    },
                  ),
                  const SizedBox(height: 22),
                  InkWell(
                    onTap: _openHelpSupportSheet,
                    borderRadius: BorderRadius.circular(10),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Help Support',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: ProfileColors.textGrey,
                            ),
                          ),
                          Icon(
                            Icons.chevron_right_rounded,
                            color: ProfileColors.textGrey,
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

class _GeneralSwitchRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _GeneralSwitchRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: const Color(0xFFF2F4F7),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: ProfileColors.textGrey,
            size: 22,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 12,
                  color: ProfileColors.hintGrey,
                ),
              ),
            ],
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: Colors.white,
          activeTrackColor: ProfileColors.primaryGreen,
          inactiveThumbColor: Colors.white,
          inactiveTrackColor: const Color(0xFFD0D5DD),
        ),
      ],
    );
  }
}

class _DetailProfileModalSheet extends StatefulWidget {
  final EcoPoinProfileData profile;

  const _DetailProfileModalSheet({required this.profile});

  @override
  State<_DetailProfileModalSheet> createState() =>
      _DetailProfileModalSheetState();
}

class _DetailProfileModalSheetState extends State<_DetailProfileModalSheet> {
  bool _isEditing = false;

  late final TextEditingController _nameCtrl;
  late final TextEditingController _castagCtrl;
  late final TextEditingController _accountCtrl;
  late final TextEditingController _emailCtrl;
  late final TextEditingController _mobileCtrl;
  late final TextEditingController _idNoCtrl;
  late final TextEditingController _npwpCtrl;
  late final TextEditingController _deviceCtrl;
  late final TextEditingController _versionCtrl;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.profile.fullName);
    _castagCtrl = TextEditingController(text: widget.profile.castag);
    _accountCtrl = TextEditingController(text: widget.profile.accountNumber);
    _emailCtrl = TextEditingController(text: widget.profile.email);
    _mobileCtrl = TextEditingController(text: widget.profile.mobileNumber);
    _idNoCtrl = TextEditingController(text: widget.profile.idNo);
    _npwpCtrl = TextEditingController(text: widget.profile.npwpStatus);
    _deviceCtrl = TextEditingController(text: widget.profile.primaryDevice);
    _versionCtrl = TextEditingController(text: widget.profile.appVersion);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _castagCtrl.dispose();
    _accountCtrl.dispose();
    _emailCtrl.dispose();
    _mobileCtrl.dispose();
    _idNoCtrl.dispose();
    _npwpCtrl.dispose();
    _deviceCtrl.dispose();
    _versionCtrl.dispose();
    super.dispose();
  }

  void _saveChanges() {
    final updated = widget.profile.copy()
      ..fullName = _nameCtrl.text.trim().isEmpty
          ? widget.profile.fullName
          : _nameCtrl.text.trim()
      ..displayName = _nameCtrl.text.trim().isEmpty
          ? widget.profile.displayName
          : _nameCtrl.text.trim()
      ..castag = _castagCtrl.text.trim().isEmpty
          ? widget.profile.castag
          : _castagCtrl.text.trim()
      ..accountNumber = _accountCtrl.text.trim().isEmpty
          ? widget.profile.accountNumber
          : _accountCtrl.text.trim()
      ..email = _emailCtrl.text.trim().isEmpty
          ? widget.profile.email
          : _emailCtrl.text.trim()
      ..mobileNumber = _mobileCtrl.text.trim().isEmpty
          ? widget.profile.mobileNumber
          : _mobileCtrl.text.trim()
      ..idNo = _idNoCtrl.text.trim().isEmpty
          ? widget.profile.idNo
          : _idNoCtrl.text.trim()
      ..npwpStatus = _npwpCtrl.text.trim().isEmpty
          ? widget.profile.npwpStatus
          : _npwpCtrl.text.trim()
      ..primaryDevice = _deviceCtrl.text.trim().isEmpty
          ? widget.profile.primaryDevice
          : _deviceCtrl.text.trim()
      ..appVersion = _versionCtrl.text.trim().isEmpty
          ? widget.profile.appVersion
          : _versionCtrl.text.trim();

    Navigator.pop(context, updated);
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(top: 54, bottom: bottomInset),
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          children: [
            const SizedBox(height: 10),
            Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFD0D5DD),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 16, 22, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Detail Profile',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      if (_isEditing) {
                        _saveChanges();
                      } else {
                        setState(() => _isEditing = true);
                      }
                    },
                    child: Text(
                      _isEditing ? 'Save' : 'Edit',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: ProfileColors.primaryGreen,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(22, 6, 22, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _DetailFieldRow(
                      label: 'Name',
                      controller: _nameCtrl,
                      isEditing: _isEditing,
                    ),
                    _DetailFieldRow(
                      label: '\$Castag',
                      controller: _castagCtrl,
                      isEditing: _isEditing,
                    ),
                    _DetailFieldRow(
                      label: 'Account Number',
                      controller: _accountCtrl,
                      isEditing: _isEditing,
                      keyboardType: TextInputType.number,
                    ),
                    const Divider(height: 28, color: ProfileColors.borderGrey),
                    const Text(
                      'Personal Information',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 14),
                    _DetailFieldRow(
                      label: 'Email',
                      controller: _emailCtrl,
                      isEditing: _isEditing,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    _DetailFieldRow(
                      label: 'Mobile Number',
                      controller: _mobileCtrl,
                      isEditing: _isEditing,
                      keyboardType: TextInputType.phone,
                    ),
                    _DetailFieldRow(
                      label: 'ID No',
                      controller: _idNoCtrl,
                      isEditing: _isEditing,
                      keyboardType: TextInputType.number,
                    ),
                    _DetailFieldRow(
                      label: 'Npwp',
                      controller: _npwpCtrl,
                      isEditing: _isEditing,
                    ),
                    const Divider(height: 28, color: ProfileColors.borderGrey),
                    const Text(
                      'Device Information',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 14),
                    _DetailFieldRow(
                      label: 'Primary Device',
                      controller: _deviceCtrl,
                      isEditing: _isEditing,
                    ),
                    _DetailFieldRow(
                      label: 'App Version',
                      controller: _versionCtrl,
                      isEditing: _isEditing,
                    ),
                    if (_isEditing) ...[
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: _saveChanges,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ProfileColors.primaryGreen,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                            ),
                          ),
                          child: const Text(
                            'SIMPAN PERUBAHAN',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                    ],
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

class _DetailFieldRow extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool isEditing;
  final TextInputType keyboardType;

  const _DetailFieldRow({
    required this.label,
    required this.controller,
    required this.isEditing,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 12.5,
                color: ProfileColors.hintGrey,
              ),
            ),
          ),
          Expanded(
            child: isEditing
                ? TextField(
                    controller: controller,
                    keyboardType: keyboardType,
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                    decoration: InputDecoration(
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(
                          color: ProfileColors.primaryGreen,
                        ),
                      ),
                    ),
                  )
                : Text(
                    controller.text,
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class EcoPoinProfileSettingsScreen extends StatefulWidget {
  final EcoPoinProfileData profile;

  const EcoPoinProfileSettingsScreen({super.key, required this.profile});

  @override
  State<EcoPoinProfileSettingsScreen> createState() =>
      _EcoPoinProfileSettingsScreenState();
}

class _EcoPoinProfileSettingsScreenState
    extends State<EcoPoinProfileSettingsScreen> {
  late EcoPoinProfileData _draft;

  @override
  void initState() {
    super.initState();
    _draft = widget.profile.copy();
  }

  void _showActionDialog(String title, String hint) {
    final ctrl = TextEditingController();
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: ctrl,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('$title berhasil diperbarui.')),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: ProfileColors.primaryGreen,
              foregroundColor: Colors.white,
            ),
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ProfileColors.primaryGreen,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context, _draft),
                    child: const Padding(
                      padding: EdgeInsets.all(6),
                      child: Icon(
                        Icons.arrow_back_rounded,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'settings',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Security',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                    const SizedBox(height: 12),
                    _SettingsItemTile(
                      icon: Icons.verified_user_rounded,
                      title: 'Change PIN',
                      onTap: () =>
                          _showActionDialog('Change PIN', 'Masukkan PIN baru'),
                    ),
                    _SettingsItemTile(
                      icon: Icons.vpn_key_rounded,
                      title: 'Change Password',
                      onTap: () => _showActionDialog(
                        'Change Password',
                        'Masukkan password baru',
                      ),
                    ),
                    _SettingsItemTile(
                      icon: Icons.fingerprint_rounded,
                      title: 'Change fingerprint',
                      onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Biometrik sidik jari siap dikonfigurasi.'),
                        ),
                      ),
                    ),
                    _SettingsItemTile(
                      icon: Icons.credit_card_rounded,
                      title: 'Turn Off Card',
                      trailing: Switch(
                        value: _draft.turnOffCard,
                        onChanged: (v) => setState(() => _draft.turnOffCard = v),
                        activeThumbColor: Colors.white,
                        activeTrackColor: const Color(0xFF4F8A5B),
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Language',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                    const SizedBox(height: 12),
                    _SettingsItemTile(
                      icon: Icons.translate_rounded,
                      title: 'Change Language',
                      onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Bahasa diatur ke Bahasa Indonesia.'),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Other',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                    const SizedBox(height: 12),
                    _SettingsItemTile(
                      icon: Icons.format_paint_rounded,
                      title: 'Dark Theme',
                      trailing: Switch(
                        value: _draft.darkTheme,
                        onChanged: (v) => setState(() => _draft.darkTheme = v),
                        activeThumbColor: Colors.white,
                        activeTrackColor: const Color(0xFF4F8A5B),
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

class _SettingsItemTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback? onTap;
  final Widget? trailing;

  const _SettingsItemTile({
    required this.icon,
    required this.title,
    this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(vertical: 5),
      leading: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: ProfileColors.softGreenAccent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          color: ProfileColors.primaryGreen,
          size: 24,
        ),
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: trailing ??
          const Icon(Icons.chevron_right_rounded, color: Colors.white),
    );
  }
}