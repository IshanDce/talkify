import 'package:flutter/material.dart';
import 'package:talkify_flutter_app/theme/app_theme.dart';

class NewGroupScreen extends StatefulWidget {
  const NewGroupScreen({super.key});

  @override
  State<NewGroupScreen> createState() => _NewGroupScreenState();
}

class _NewGroupScreenState extends State<NewGroupScreen> {
  final List<Map<String, String>> _selectedContacts = [
    {
      'name': 'Alex',
      'avatarUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuB7MHop1d2vNinJe5ygw3glYCnwZ67JoQtIabZVvKJ0ygkFNK9-Sq0Wen5Z1pN7K4r6nnFaL8_Sg6KdKP3fOY8_uE0W8s5CsnIG-qTKzY0ZwNCfsvR1S81VUpX843iBXG6E0KERZLPMI3Z89Z6GARIjCrFZ6mFLu5zK5QIX88LpZolx9_TwmDV96PB2o84fp1b7s-9XgO9lpfmQ6yXDmD_kHtdNtw5ofQVoXJgxpAzmoAcOw9WonodYKODXhljI1J7Aq0ces5aEs_Q',
    },
    {
      'name': 'Marcus',
      'avatarUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuDMXRSWiCRr4nmAB6dnK2JgBJvVtWisU-GxP7ETE3bgSXhsWRBBM1lr1n6xrB6Xp7pf__2VsStdSn53xTKJaZtGNNAfpmsmkuAVIfwGQrBLMW6lBY-54ZyX2bukOd3rvLyPP_ULDBQC1k61PUfakVf6eMZ-Vn4V2kcrLFmqXnLORZA5IQlIKq8NSPzHB8HCQPAyTMeaI_hrC74t0jtAKUBG99j_jrZkr7Q_J4uTj06o5xthZPLnyKzuNzQbufeSZSwqP_-vys73n-g',
    },
    {
      'name': 'Sarah',
      'avatarUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuCcPJ5yPo5FFEYhKx6x9UVqweJ93y7fH0Y1dxE7KmW5UdVJjUqGzATuy0OIg88_h1df9_SQd7ke5yYllWrFRMKcaIs0opJdkQcTlan80BHIgipbxiQoboo_xLj7OcXJlxg3kDYJKbdJaaAjQ_53O1csqRJUS9ODIOR5D21I8_O8jPUkCRT0Z9_8tsERIT4K3F5WKKo6bnEZvFXeRpAoW2LFY33fqAApb8G5AhRt1LrYDP9smuUIJC1ZdkWAR-TxNyvgTdAqxHxTSK0',
    },
  ];

  final List<Map<String, dynamic>> _allContacts = [
    {
      'name': 'David Chen',
      'status': "Hey there! I'm using Talkify.",
      'avatarUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuAIZQgxa8b4Db7oyPspLopFy2InXjnSj21L68_HKdz2VyTmuexsWZoLgqNvkGPr0G0g3Ytyxjg7MmOQeraMAKo2wJ950Ea7TIhw-ieIFqD_gALWVjd9raC65lyY4dvt6Gb_ABVTct1eVZR2u-GKXl2IhWbjCx5uquYLQa0x_OfciQcPxO6p_LXY-_U9INYlR_V0d_18k74PbtiPix0vyl2UWOtRzdEYH1l3YSAu_e-8PpKSkjU_fLnJsY7QLq8LfTp_1dSO9jmDs_U',
      'isSelected': true,
    },
    {
      'name': 'Elena Rodriguez',
      'status': 'Available',
      'avatarUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuBdy-_86DOb6_A8M8kyKSg97redTUv_onRHQqSJNMNOCl-r6XVZ9cJFeWMaEPV3w8oFjlpiEHMDe6QLfbtzpRN0cDiyXPx_z3n-5jSfsZlid8A5T3HN6aaGOpZDYhafV1FPitrOAiDV1L6per0ED3LTAJGhU8o9wfcAD1wcxO0FZPMx6uD0pvrri4nw3oObIp1qzT19IeHinf_lKed_oGCXB0_AfWtVaAxWE3nSI9hooAaFnwOrjKlg2ox5jyZAWHdUoXinpnrMqjk',
      'isSelected': false,
    },
    {
      'name': 'James Wilson',
      'status': 'At the gym 🏋️‍♂️',
      'avatarUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuD3lV_wSRiZjdWzLgJxe4a_plyjisLAfGxER7NaeyxzHy9P_QBTsYuaWesbfmLljrROuwDSxQ2SEGsPUCL5mZRdvLtoGcl1mgrHZWm4zS7EfGM-UCK22OkRUX-gN2HqtxwbkoPeflX6DIwjtZqkHYh0oVylTco4N6COFtYUqzQTRC8IPa0quYr874QKkwboDV24pNV0kHPNxaEXo2z_7C0zm9IuuHh0yGdyoIRodxU7oJ8HZdZEZ9teCmGYJ_ddx5yvcsNxq4EHKWs',
      'isSelected': false,
    },
    {
      'name': 'Kelly Thompson',
      'status': 'Busy',
      'avatarUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuDzDKDJzM_RL01ibArqpKNlQRqGXlH_-91-CHWLd63NUkcy7oIuPwRdBqLc8gDO9NCiQVG1KQc4dUPLV0apShac2Rxhq-b8dmgVp631RYk0nb7gR2FFVRzqKv1W_Za-oFbQrhtFfMsLQkRCdHCOzd6K43Ndu75ymDUj6PSNpImjx1DDChKrfFz52mgc0GhTNHR9JimUe_mojoEhrDfOdoGgmsqMj7OpWn1_a2FXUmzlwOMeBtz-spkhJMciiIZ31LKCRSOyCJT1sQ0',
      'isSelected': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.onSurface),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'New Group',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            Text(
              '${_selectedContacts.length}/100 selected',
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
              foregroundColor: AppColors.primary,
              textStyle: const TextStyle(fontWeight: FontWeight.bold),
            ),
            child: const Text('Create'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Selected Participants
          if (_selectedContacts.isNotEmpty)
            Container(
              decoration: BoxDecoration(
                color: AppColors.surface,
                border: Border(
                  bottom: BorderSide(
                    color: AppColors.outlineVariant.withOpacity(0.2),
                  ),
                ),
              ),
              child: SizedBox(
                height: 100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  itemCount: _selectedContacts.length,
                  itemBuilder: (context, index) {
                    final contact = _selectedContacts[index];
                    return Padding(
                      padding: const EdgeInsets.only(right: 16.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              CircleAvatar(
                                radius: 28,
                                backgroundImage: NetworkImage(contact['avatarUrl']!),
                              ),
                              Positioned(
                                top: -4,
                                right: -4,
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _selectedContacts.removeAt(index);
                                    });
                                  },
                                  child: Container(
                                    width: 20,
                                    height: 20,
                                    decoration: BoxDecoration(
                                      color: AppColors.onSurface,
                                      shape: BoxShape.circle,
                                      border: Border.all(color: AppColors.surface, width: 2),
                                    ),
                                    child: const Icon(
                                      Icons.close,
                                      size: 12,
                                      color: AppColors.surface,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            contact['name']!,
                            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                  color: AppColors.onSurface,
                                ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),

          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.surfaceContainer,
                borderRadius: BorderRadius.circular(24),
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search contacts',
                  hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                  prefixIcon: const Icon(Icons.search, color: AppColors.onSurfaceVariant),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
              ),
            ),
          ),

          // Contact List
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Text(
              'SUGGESTED',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.primary,
                    letterSpacing: 1.2,
                  ),
            ),
          ),
          
          Expanded(
            child: ListView.builder(
              itemCount: _allContacts.length,
              itemBuilder: (context, index) {
                final contact = _allContacts[index];
                final isSelected = contact['isSelected'] as bool;
                
                return InkWell(
                  onTap: () {
                    setState(() {
                      contact['isSelected'] = !isSelected;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 24,
                          backgroundImage: NetworkImage(contact['avatarUrl']),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                contact['name'],
                                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                              Text(
                                contact['status'],
                                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                      color: AppColors.onSurfaceVariant,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.primary : Colors.transparent,
                            shape: BoxShape.circle,
                            border: isSelected ? null : Border.all(color: AppColors.outlineVariant, width: 2),
                          ),
                          child: isSelected
                              ? const Icon(Icons.check, color: AppColors.surface, size: 16)
                              : null,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
