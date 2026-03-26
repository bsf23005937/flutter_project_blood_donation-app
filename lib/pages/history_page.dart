import 'package:flutter/material.dart';
import '../main.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  final List<Map<String, dynamic>> _donations = const [
    {
      'date': 'June 12, 2024',
      'hospital': 'Cairo University Hospital',
      'bloodType': 'A+',
      'amount': '450 ml',
      'livesSaved': 3,
      'badge': '🥇',
    },
    {
      'date': 'January 8, 2024',
      'hospital': 'Al Salama Hospital',
      'bloodType': 'A+',
      'amount': '450 ml',
      'livesSaved': 3,
      'badge': '🥈',
    },
    {
      'date': 'September 20, 2023',
      'hospital': 'Maadi Military Hospital',
      'bloodType': 'A+',
      'amount': '450 ml',
      'livesSaved': 3,
      'badge': '🥉',
    },
    {
      'date': 'May 5, 2023',
      'hospital': 'City Central Hospital',
      'bloodType': 'A+',
      'amount': '450 ml',
      'livesSaved': 3,
      'badge': '',
    },
    {
      'date': 'December 14, 2022',
      'hospital': 'Hope Medical Center',
      'bloodType': 'A+',
      'amount': '450 ml',
      'livesSaved': 3,
      'badge': '',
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
                  const Text('Donation History',
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.textDark)),
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black.withOpacity(0.06),
                              blurRadius: 8)
                        ]),
                    child: const Icon(Icons.download_rounded,
                        color: AppTheme.textDark, size: 18),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // ── Summary Cards ─────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: _SummaryCard(
                      icon: Icons.water_drop_rounded,
                      label: 'Total Donations',
                      value: '08',
                      color: AppTheme.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _SummaryCard(
                      icon: Icons.favorite_rounded,
                      label: 'Lives Saved',
                      value: '24',
                      color: AppTheme.green,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _SummaryCard(
                      icon: Icons.emoji_events_rounded,
                      label: 'Badges',
                      value: '06',
                      color: AppTheme.amber,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ── Badge Row ─────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFFF3CD), Color(0xFFFFE082)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    const Text('🏆', style: TextStyle(fontSize: 32)),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Super Donor',
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF7B5800))),
                          Text('5+ donations — You\'re a lifesaver hero!',
                              style: TextStyle(
                                  fontSize: 11, color: Color(0xFF9B7820))),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF7B5800).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text('Earned',
                          style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF7B5800))),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // ── History List ──────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  const Text('All Donations',
                      style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textDark)),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryLight,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text('A+',
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.primary)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 90),
                itemCount: _donations.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, i) =>
                    _DonationHistoryCard(data: _donations[i], index: i),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _SummaryCard(
      {required this.icon,
      required this.label,
      required this.value,
      required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2))
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(height: 8),
          Text(value,
              style: const TextStyle(
                  fontSize: 20, fontWeight: FontWeight.w900, color: AppTheme.textDark)),
          const SizedBox(height: 2),
          Text(label,
              style: const TextStyle(fontSize: 9, color: AppTheme.textLight),
              textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class _DonationHistoryCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final int index;

  const _DonationHistoryCard({required this.data, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2))
        ],
      ),
      child: Row(
        children: [
          // Number circle
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: index == 0
                  ? const Color(0xFFFFD700).withOpacity(0.15)
                  : AppTheme.primaryLight,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                data['badge'].isEmpty ? '#${index + 1}' : data['badge'],
                style: TextStyle(
                  fontSize: data['badge'].isEmpty ? 12 : 20,
                  fontWeight: FontWeight.w800,
                  color: index == 0 ? const Color(0xFFB8860B) : AppTheme.primary,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data['hospital'],
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.textDark),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
                const SizedBox(height: 3),
                Text(data['date'],
                    style: const TextStyle(
                        fontSize: 11, color: AppTheme.textLight)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(data['bloodType'],
                  style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      color: AppTheme.primary)),
              const SizedBox(height: 2),
              Text(data['amount'],
                  style: const TextStyle(
                      fontSize: 11, color: AppTheme.textLight)),
              const SizedBox(height: 2),
              Row(
                children: [
                  const Icon(Icons.favorite_rounded,
                      size: 10, color: AppTheme.green),
                  const SizedBox(width: 2),
                  Text('${data['livesSaved']} lives',
                      style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.green)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
