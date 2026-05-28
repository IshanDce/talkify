import 'package:flutter/material.dart';
import 'package:talkify_flutter_app/theme/app_theme.dart';
import 'active_call_screen.dart';
import 'voice_call_screen.dart';

class CallsHistoryTab extends StatefulWidget {
  const CallsHistoryTab({super.key});

  @override
  State<CallsHistoryTab> createState() => _CallsHistoryTabState();
}

class _CallsHistoryTabState extends State<CallsHistoryTab> {
  int _selectedTabIndex = 0; // 0 for All, 1 for Missed

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: AppColors.onSurface),
          onPressed: () {},
        ),
        title: Text(
          'Talkify',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
              ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.onSurface),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: AppColors.onSurface),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Filters / Tabs
          Container(
            color: AppColors.surface,
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedTabIndex = 0),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: _selectedTabIndex == 0 ? AppColors.primaryContainer : Colors.transparent,
                            width: 2,
                          ),
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'ALL',
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(
                              color: _selectedTabIndex == 0 ? AppColors.primary : AppColors.secondary,
                              fontWeight: _selectedTabIndex == 0 ? FontWeight.bold : FontWeight.normal,
                              letterSpacing: 1.2,
                            ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedTabIndex = 1),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: _selectedTabIndex == 1 ? AppColors.primaryContainer : Colors.transparent,
                            width: 2,
                          ),
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'MISSED',
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(
                              color: _selectedTabIndex == 1 ? AppColors.primary : AppColors.secondary,
                              fontWeight: _selectedTabIndex == 1 ? FontWeight.bold : FontWeight.normal,
                              letterSpacing: 1.2,
                            ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Calls List
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8).copyWith(bottom: 80),
              children: [
                if (_selectedTabIndex == 0 || true) ...[
                  _buildCallRow(
                    name: 'Alex Rivera',
                    time: 'Today, 2:45 PM',
                    type: CallType.missed,
                    avatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCyP9Ctu8OV7AKedona6DIUfFhoyHF63WVBg0wvhfphFIL1LI5iv88A4A4yPYJILqL70WYPkn3mUByW4-Q2AyiuK2mWK0qEqiQBEYa1aroyTKWLWnYeOtuc7qYeLz2emTiv5aL6obeICJRPXlAocnmFL30lD86Ga9gDNkZ9H2AHph_GaVBRZrB1tT_zPb1JD1dL8kG0Ggqn51YtnUAfG7o_COedtAhmWAUlVrPcKL9Wbn-dNDZ8fOQrXPapdmskTmjj3Hi8wE38J8E',
                    isOnline: true,
                    actionIcon: Icons.call,
                  ),
                ],
                if (_selectedTabIndex == 0) ...[
                  _buildCallRow(
                    name: 'Sarah Blake',
                    time: 'Today, 10:15 AM',
                    type: CallType.outgoing,
                    avatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAQopB6e3vkiIfw5j_HrHwXWwubcmbdwMOX_xNg4yMSz7sZ5giVpRPX3mpjBo5oFhaFIB1vaDSWXK0VrhWM1CMBMprp5gUTkcsD1mxrbuBgztyeJInsDt0SDwlXmWre5Otlk1NbYsrcXaeDq_5pPFKmhk3kZtRblhpLmlI5Ponn9RVN6nojJGc6GkJSxjhmnmziiHrWlfQ2zRao0SVe55bcMoOorPSySBjLa9eDvWhB3ollkO1Qs10VcyKMC-Q1BZc0kr8tLB61LII',
                    actionIcon: Icons.videocam,
                  ),
                  _buildCallRow(
                    name: 'Jordan Doe',
                    time: 'Yesterday, 9:20 PM',
                    type: CallType.incoming,
                    avatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuB4RwH0MKzEzXnk0OWTrvvSPxML9-gewtO9UaOVcZcgYqIvqRURfiwq2aV0SZBpjaj82qRtkf4eU6bL-ypjgNDE8jl9PCGcS9HunNWt-l63T6dpH6Co2-FoyqhnmQiVx6X1U4Oe9Ky2FeO76oKhLnFKIJXvKKH2DGuJ5qlxJcCdv1jeiZ2Jj1Ri4S5HEAQD8Fd07Qo9m-0-qKwzjG0X9qucWKa1ffA48LrnBnlGhlYhL9uGWLDM2XCEGDxR6zDWFwnNh0qTP2F_048',
                    actionIcon: Icons.call,
                  ),
                ],
                if (_selectedTabIndex == 0 || true) ...[
                  _buildCallRow(
                    name: 'Marcus Kim',
                    time: 'Yesterday, 6:05 PM',
                    type: CallType.missed,
                    initials: 'MK',
                    actionIcon: Icons.call,
                  ),
                ],
                if (_selectedTabIndex == 0) ...[
                  _buildCallRow(
                    name: 'Emma Miller',
                    time: 'June 12, 11:30 AM',
                    type: CallType.outgoing,
                    avatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuD9ChToegsz2JH0BYXpK5r2tt-vKZwk1KJjz9W-E8VwbE4FWdFFP_Q5Aci7G1D5F9wmxfhQLg1Kj81vS5cpuOIvkkfrIiph3x9QYw0edamLoRCIU48wePWL0hUvJdOHeojChIAwHSFbE-QyBrXfTq6bkeUrvGt17JWnBlMt2u3-SIKoB1HQAMifMqyLnKnKknvh2nvdxPsNe8zraM4Kt5qAn_58ZQSb2dA78V2_6e5l9mCzwDw7oxUKxkVQca01OKyjHkszq0XE0y0',
                    actionIcon: Icons.videocam,
                  ),
                  _buildCallRow(
                    name: 'Tom Harris',
                    time: 'June 11, 4:55 PM',
                    type: CallType.incoming,
                    avatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCPQlwuC1nx1d95K_eVPGPhg2izqiVBVJjJHJcC9hCZfpTENrXIGXbxR8fnLCiTQVuXxExQ-OpHzWQJtkGzJpxqwQGvNh3sTtLGRAT4_PQGuxS6xT1dihMQaUGSGZM-LZzU2Fny75I8O6kLqzucsi4_0tXFGZ4lhq-XXxxoMYGWWifwNczpV_moFJ9gBd5h6k9QfbYPY0ZYFYSkUW7ypRFvfpEPzrdIsHbliDY5lbRhfS5Ci33kHYYke-Zj3YJBeWizAtI38A_xmEc',
                    actionIcon: Icons.call,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.primaryContainer,
        foregroundColor: AppColors.onPrimaryContainer,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.add_call, size: 28),
      ),
    );
  }

  Widget _buildCallRow({
    required String name,
    required String time,
    required CallType type,
    String? avatarUrl,
    String? initials,
    bool isOnline = false,
    required IconData actionIcon,
  }) {
    final isMissed = type == CallType.missed;
    final color = isMissed ? AppColors.error : AppColors.primary;
    IconData typeIcon;
    switch (type) {
      case CallType.missed:
        typeIcon = Icons.call_missed;
        break;
      case CallType.incoming:
        typeIcon = Icons.call_received;
        break;
      case CallType.outgoing:
        typeIcon = Icons.call_made;
        break;
    }

    // Hide if we are on missed tab and call is not missed
    if (_selectedTabIndex == 1 && !isMissed) {
      return const SizedBox.shrink();
    }

    return InkWell(
      onTap: () {
        final defaultAvatar = 'https://lh3.googleusercontent.com/aida-public/AB6AXuCyP9Ctu8OV7AKedona6DIUfFhoyHF63WVBg0wvhfphFIL1LI5iv88A4A4yPYJILqL70WYPkn3mUByW4-Q2AyiuK2mWK0qEqiQBEYa1aroyTKWLWnYeOtuc7qYeLz2emTiv5aL6obeICJRPXlAocnmFL30lD86Ga9gDNkZ9H2AHph_GaVBRZrB1tT_zPb1JD1dL8kG0Ggqn51YtnUAfG7o_COedtAhmWAUlVrPcKL9Wbn-dNDZ8fOQrXPapdmskTmjj3Hi8wE38J8E';
        if (type == CallType.incoming || type == CallType.missed) {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => VoiceCallScreen(
                name: name,
                avatarUrl: avatarUrl ?? defaultAvatar,
              ),
            ),
          );
        } else {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => ActiveCallScreen(
                name: name,
                avatarUrl: avatarUrl ?? defaultAvatar,
              ),
            ),
          );
        }
      },
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12.0),
        child: Row(
          children: [
            Stack(
              children: [
                if (avatarUrl != null)
                  CircleAvatar(
                    radius: 24,
                    backgroundImage: NetworkImage(avatarUrl),
                  )
                else
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: AppColors.secondaryContainer,
                    child: Text(
                      initials ?? '',
                      style: const TextStyle(
                        color: AppColors.onSecondaryContainer,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                if (isOnline)
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.surface, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: isMissed ? AppColors.error : AppColors.onSurface,
                        ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Icon(typeIcon, size: 16, color: color),
                      const SizedBox(width: 4),
                      Text(
                        time,
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(
                              color: AppColors.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              icon: Icon(actionIcon, color: AppColors.primary),
              onPressed: () {
                final defaultAvatar = 'https://lh3.googleusercontent.com/aida-public/AB6AXuCyP9Ctu8OV7AKedona6DIUfFhoyHF63WVBg0wvhfphFIL1LI5iv88A4A4yPYJILqL70WYPkn3mUByW4-Q2AyiuK2mWK0qEqiQBEYa1aroyTKWLWnYeOtuc7qYeLz2emTiv5aL6obeICJRPXlAocnmFL30lD86Ga9gDNkZ9H2AHph_GaVBRZrB1tT_zPb1JD1dL8kG0Ggqn51YtnUAfG7o_COedtAhmWAUlVrPcKL9Wbn-dNDZ8fOQrXPapdmskTmjj3Hi8wE38J8E';
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ActiveCallScreen(
                      name: name,
                      avatarUrl: avatarUrl ?? defaultAvatar,
                    ),
                  ),
                );
              },
              style: IconButton.styleFrom(
                hoverColor: AppColors.primaryContainer.withOpacity(0.1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum CallType { incoming, outgoing, missed }
