import 'package:material_ui/material_ui.dart';
import '../theme/app_colors.dart';

class OfficialInfoScreen extends StatelessWidget {
  const OfficialInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final licenses = [
      {'title': 'ASTINDO Membership', 'no': 'No : 0260/ATD-DKI/VIII/2012'},
      {'title': 'ASITA Membership', 'no': 'No. 1440/III/ASITA JAKARTA/2011'},
      {'title': 'IATA INTERNASIONAL', 'no': '15-3.1168.2'},
      {'title': 'IATA DOMESTIK', 'no': '15-0.8220.8'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Perizinan Resmi & Kontak')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Perizinan Resmi Travel', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            const Text(
              'Beroperasi secara legal dan terdaftar di berbagai asosiasi penerbangan dan pariwisata nasional maupun internasional.',
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary, height: 1.5),
            ),
            const SizedBox(height: 14),
            ...licenses.map((item) {
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.cardWhite,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.borderLight),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: AppColors.softGoldBg,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.check_rounded, color: AppColors.primaryGoldDark, size: 18),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item['title']!, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                        Text(item['no']!, style: const TextStyle(fontSize: 11.5, color: AppColors.textSecondary)),
                      ],
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 20),
            const Text('Kontak Layanan', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.cardWhite,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.borderLight),
              ),
              child: const Column(
                children: [
                  _ContactRow(
                    icon: Icons.location_on_outlined,
                    label: 'Alamat Kantor',
                    value: 'WIRAUSAHA BUILDING Lt. 1 Unit 104, Jl. HR. Rasuna Said C-5 Kuningan, Jakarta Selatan',
                  ),
                  Divider(height: 22),
                  _ContactRow(
                    icon: Icons.phone_in_talk_outlined,
                    label: 'No. Telepon / WhatsApp',
                    value: '0822 2525 9256',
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

class _ContactRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _ContactRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(9),
          decoration: BoxDecoration(
            color: AppColors.darkSurface,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: AppColors.primaryGold, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
              const SizedBox(height: 2),
              Text(value, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, height: 1.4)),
            ],
          ),
        ),
      ],
    );
  }
}