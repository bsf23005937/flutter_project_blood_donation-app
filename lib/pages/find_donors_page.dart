import 'package:flutter/material.dart';
import '../main.dart';

class FindDonorsPage extends StatefulWidget {
  const FindDonorsPage({super.key});

  @override
  State<FindDonorsPage> createState() => _FindDonorsPageState();
}

class _FindDonorsPageState extends State<FindDonorsPage> {
  String _activeFilter = 'Blood Type';
  bool _isMapView = false;

  final List<String> _filters = ['Blood Type', 'Distance', 'Availability', 'Urgency'];

  final List<Map<String, dynamic>> _donors = [
    {
      'name': 'Ahmed S.',
      'location': 'Nasr City, Cairo (2.4 km)',
      'bloodType': 'A+',
      'lastDonation': '3 months ago',
      'available': true,
      'initials': 'AS',
      'color': Color(0xFF3498DB),
    },
    {
      'name': 'Sarah J.',
      'location': 'Maadi, Cairo (5.1 km)',
      'bloodType': 'AB−',
      'lastDonation': '5 months ago',
      'available': false,
      'initials': 'SJ',
      'color': Color(0xFF9B59B6),
    },
    {
      'name': 'Maged H.',
      'location': 'Dokki, Giza (9.7 km)',
      'bloodType': 'O−',
      'lastDonation': '1 year ago',
      'available': true,
      'initials': 'MH',
      'color': Color(0xFF27AE60),
    },
    {
      'name': 'Laila K.',
      'location': 'Zamalek, Cairo (4.2 km)',
      'bloodType': 'B+',
      'lastDonation': '2 months ago',
      'available': true,
      'initials': 'LK',
      'color': Color(0xFFE67E22),
    },
    {
      'name': 'Omar F.',
      'location': 'Heliopolis, Cairo (6.8 km)',
      'bloodType': 'B−',
      'lastDonation': '4 months ago',
      'available': false,
      'initials': 'OF',
      'color': Color(0xFF1ABC9C),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Column(
          children: [
            // ── Header ────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Find Donors',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.textDark,
                    ),
                  ),
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryLight,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.tune_rounded,
                        color: AppTheme.primary, size: 18),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // ── Search Bar ────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(0.06),
                        blurRadius: 10,
                        offset: const Offset(0, 2)),
                  ],
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search by hospital, donor or area...',
                    prefixIcon: const Icon(Icons.search_rounded,
                        color: AppTheme.textLight),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),

            // ── Filter Chips ──────────────────────────────────────
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _filters.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, i) {
                  final active = _activeFilter == _filters[i];
                  return GestureDetector(
                    onTap: () => setState(() => _activeFilter = _filters[i]),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: active ? AppTheme.primary : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: active
                            ? [
                                BoxShadow(
                                    color: AppTheme.primary.withOpacity(0.3),
                                    blurRadius: 8,
                                    offset: const Offset(0, 3))
                              ]
                            : [],
                        border: Border.all(
                            color: active
                                ? AppTheme.primary
                                : Colors.grey.shade200),
                      ),
                      child: Text(
                        _filters[i],
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: active ? Colors.white : AppTheme.textMid,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 14),

            // ── Results Row ───────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Showing ${_donors.length} donors nearby',
                      style: const TextStyle(
                          fontSize: 12,
                          color: AppTheme.textMid,
                          fontWeight: FontWeight.w500)),
                  Row(
                    children: [
                      _ViewToggle(
                        icon: Icons.list_rounded,
                        label: 'List',
                        active: !_isMapView,
                        onTap: () => setState(() => _isMapView = false),
                      ),
                      const SizedBox(width: 6),
                      _ViewToggle(
                        icon: Icons.map_outlined,
                        label: 'Map',
                        active: _isMapView,
                        onTap: () => setState(() => _isMapView = true),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // ── Donor List ────────────────────────────────────────
            Expanded(
              child: _isMapView
                  ? _buildMapView()
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 90),
                      itemCount: _donors.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, i) => _DonorCard(donor: _donors[i]),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMapView() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 90),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Container(
          color: const Color(0xFFD9C9AA),
          child: Stack(
            children: [
              CustomPaint(
                size: const Size(double.infinity, 400),
                painter: _MapPainter(),
              ),
              ...[
                const Offset(80, 60),
                const Offset(200, 120),
                const Offset(300, 70),
                const Offset(140, 220),
                const Offset(260, 260),
              ].asMap().entries.map(
                    (e) => Positioned(
                      left: e.value.dx,
                      top: e.value.dy,
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 6)
                              ],
                            ),
                            child: Text(
                              _donors[e.key]['bloodType'],
                              style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                  color: AppTheme.primary),
                            ),
                          ),
                          const Icon(Icons.location_pin,
                              color: AppTheme.primary, size: 24),
                        ],
                      ),
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ViewToggle extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _ViewToggle(
      {required this.icon,
      required this.label,
      required this.active,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: active ? AppTheme.primaryLight : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(icon,
                size: 14,
                color: active ? AppTheme.primary : AppTheme.textLight),
            const SizedBox(width: 4),
            Text(label,
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: active ? AppTheme.primary : AppTheme.textLight)),
          ],
        ),
      ),
    );
  }
}

class _DonorCard extends StatelessWidget {
  final Map<String, dynamic> donor;
  const _DonorCard({required this.donor});

  @override
  Widget build(BuildContext context) {
    final available = donor['available'] as bool;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 3)),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Avatar
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: (donor['color'] as Color).withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Text(
                        donor['initials'],
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: donor['color'] as Color,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 2,
                      right: 2,
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: available ? AppTheme.green : Colors.grey,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(donor['name'],
                        style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.textDark)),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined,
                            size: 12, color: AppTheme.textLight),
                        const SizedBox(width: 2),
                        Expanded(
                          child: Text(donor['location'],
                              style: const TextStyle(
                                  fontSize: 11, color: AppTheme.textLight),
                              overflow: TextOverflow.ellipsis),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.primaryLight,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  donor['bloodType'],
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                    color: AppTheme.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1, color: Color(0xFFF0F0F0)),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('LAST DONATION',
                      style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey.shade400,
                          letterSpacing: 0.8)),
                  Text(donor['lastDonation'],
                      style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textMid)),
                ],
              ),
              available
                  ? ElevatedButton(
                      onPressed: () => _showRequestDialog(context, donor),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 8),
                        textStyle: const TextStyle(
                            fontSize: 12, fontWeight: FontWeight.w700),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                      child: const Text('REQUEST'),
                    )
                  : Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text('UNAVAILABLE',
                          style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Colors.grey.shade400)),
                    ),
            ],
          ),
        ],
      ),
    );
  }

  void _showRequestDialog(BuildContext context, Map<String, dynamic> donor) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 20),
            Text('Request ${donor['name']}',
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.textDark)),
            const SizedBox(height: 8),
            Text('Blood Type: ${donor['bloodType']}',
                style: const TextStyle(color: AppTheme.primary, fontWeight: FontWeight.w700)),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Send Request'),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

class _MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFC8B99A)
      ..strokeWidth = 8
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
        Offset(0, size.height * 0.35), Offset(size.width, size.height * 0.35), paint);
    canvas.drawLine(
        Offset(0, size.height * 0.65), Offset(size.width, size.height * 0.65), paint);
    canvas.drawLine(
        Offset(size.width * 0.3, 0), Offset(size.width * 0.3, size.height), paint);
    canvas.drawLine(
        Offset(size.width * 0.7, 0), Offset(size.width * 0.7, size.height), paint);

    final blockPaint = Paint()
      ..color = const Color(0xFFBEAD94)
      ..style = PaintingStyle.fill;

    for (final r in [
      const Rect.fromLTWH(10, 10, 70, 50),
      const Rect.fromLTWH(180, 15, 90, 55),
      const Rect.fromLTWH(10, 160, 60, 80),
      const Rect.fromLTWH(190, 170, 100, 70),
    ]) {
      canvas.drawRRect(
          RRect.fromRectAndRadius(r, const Radius.circular(6)), blockPaint);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}
