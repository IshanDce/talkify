import 'package:flutter/material.dart';
import 'package:talkify_flutter_app/theme/app_theme.dart';
import 'chat_screen.dart';

class ChatsListTab extends StatefulWidget {
  const ChatsListTab({super.key});

  @override
  State<ChatsListTab> createState() => _ChatsListTabState();
}

class _ChatsListTabState extends State<ChatsListTab> {
  int _selectedFilterIndex = 0;
  final List<String> _filters = ['All', 'Chats', 'Calls', 'Groups'];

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
            icon: const Icon(Icons.camera_alt, color: AppColors.onSurfaceVariant),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.edit, color: AppColors.onSurfaceVariant),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.primary),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(24),
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search contacts or messages',
                  hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.secondary,
                      ),
                  prefixIcon: const Icon(Icons.search, color: AppColors.secondary),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
              ),
            ),
          ),
          
          // Filter Pills
          SizedBox(
            height: 48,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              scrollDirection: Axis.horizontal,
              itemCount: _filters.length,
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final isSelected = _selectedFilterIndex == index;
                return Center(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedFilterIndex = index),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primaryContainer : AppColors.surfaceContainerHigh,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 2,
                                  offset: const Offset(0, 1),
                                )
                              ]
                            : null,
                      ),
                      child: Text(
                        _filters[index],
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(
                              color: isSelected ? AppColors.onPrimaryContainer : AppColors.onSurfaceVariant,
                            ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          
          const SizedBox(height: 8),
          
          // Chat List
          Expanded(
            child: ListView(
              children: [
                _buildChatRow(
                  name: 'Rohan Mehta',
                  message: "Let's hop on a call to discuss the design updates?",
                  time: '10:45 AM',
                  unreadCount: 2,
                  isActive: true,
                  avatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDOsZrBRTWnJTMm4klkVo-9sVqI4U-HZfvecJchr7DnOg6c-bV-PJn9oRVCq16HDzmI6UngBkVbsdp0xNMWgExHLUF_vV0vGDVaYUfKC9fwQgqLS-BB4EII-e_7Z64AR6yw2AlXCTq42wJgwtMwx_h3RNW67zztVCGrgkBmYFMloaQzYDFXAe2zabZHy7d3vSylYlggDJFqlbQQOShzlaJz-pqsEUaGBjptkzwd9l9iefmcfLoSEf9HkOTe-hBFrNs5WtA5-AJIH3Y',
                  isOnline: true,
                ),
                _buildChatRow(
                  name: 'Anjali Sharma',
                  message: "The presentation looks amazing! Great job team.",
                  time: 'Yesterday',
                  avatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAnPygzAM8zx0WDzI7aukZ5hNxeR6WJyO6FQ67whHZqgWdoE209nmqHplIx2D96HYbP4D_Y7Q2XtAAU_0PdL1tBqan1L6N-J1LPkT-vnOCmoUq0_k86iuMUx25RVIQJwgtqI4Y-tgBhv1L0Hh1Cb6Hod1HMhnZEZEUX3WCf0nih8Ke0ETVI6j0HztrVvxJkCU2PWyN6ZMu9VBNxo6Q-W17sb6YCtkm13btwtRlB5CgxWTtdTFVF6yiPOGsf-i30R0piPJJ-deU8wqs',
                ),
                _buildChatRow(
                  name: 'Vikram Singh',
                  message: "Sent an image",
                  time: 'Monday',
                  hasImage: true,
                  avatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCcp9d5QIK0MLO98_flN9PJh39lFA2WlKLZunKbHcvqNwiXDM6JgE1cg9Ixqhgt7XjpdDTfyaJecdwUsSDTPG2BD4-SPKoR6eqNI3U4zCoe1SM6cKPcrSjAL6NPzaIDl1T5PTFPj3tYE4MHzRKBReDi5494NWDVU5Eyb-O-eVXAD0rqctqLntAp4QldsoRLbH9r1PL8xldJxFjb-q9MnsQc_Bf-WqjFRs-U8nmMx3cLAoq5hDYUVXTdzbuLikIWe1XPuLR4QVUPipI',
                ),
                _buildGroupChatRow(
                  name: 'Design Sprint 2024',
                  sender: 'Rahul: ',
                  message: "Check out the new wireframes...",
                  time: '08/10',
                  unreadCount: 5,
                ),
                _buildChatRow(
                  name: 'Priya Das',
                  message: "Thanks for the feedback!",
                  time: '08/09',
                  avatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAlOEYqw0cjJRl5GiUjq0QySXt5qvBxT9qXYUo4L2PUnprY5EUTjkirUWOKBWQpZkO-ndiWrgkIHhgCrpi2s8_ghfaqng2ejKwxFe7g4TiN8p4rPUNsttE0q8J0x75rykl0cXl5pCvjRAIb6xm8vEzGI9vIa3pah-Zt_cuimIimZTogzlr4aFCr46aUChs0P9dXlhAUARN2vbSqzx7nHhwI7wyriZmuqGz32ADo2KRlSurUkiGus6bDEXZFToBZyZcKx5u8w0JI51g',
                ),
                const SizedBox(height: 80), // Padding for FAB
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
        child: const Icon(Icons.add, size: 32),
      ),
    );
  }

  Widget _buildChatRow({
    required String name,
    required String message,
    required String time,
    int? unreadCount,
    bool isActive = false,
    bool isOnline = false,
    bool hasImage = false,
    required String avatarUrl,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFFF0F2F5) : Colors.transparent,
        border: isActive
            ? const Border(left: BorderSide(color: AppColors.primaryContainer, width: 3))
            : null,
      ),
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => ChatScreen(
                name: name,
                avatarUrl: avatarUrl,
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
          child: Row(
            children: [
              Stack(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 4,
                        ),
                      ],
                      image: DecorationImage(
                        image: NetworkImage(avatarUrl),
                        fit: BoxFit.cover,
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
                          color: AppColors.primaryContainer,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Container(
                  padding: isActive ? EdgeInsets.zero : const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    border: isActive
                        ? null
                        : const Border(bottom: BorderSide(color: AppColors.surfaceVariant)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              name,
                              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Text(
                            time,
                            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                  color: unreadCount != null ? AppColors.primary : AppColors.secondary,
                                  fontWeight: unreadCount != null ? FontWeight.bold : FontWeight.normal,
                                ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                if (hasImage) ...[
                                  const Icon(Icons.image, size: 16, color: AppColors.secondary),
                                  const SizedBox(width: 4),
                                ],
                                Expanded(
                                  child: Text(
                                    message,
                                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                          color: AppColors.secondary,
                                        ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (unreadCount != null)
                            Container(
                              margin: const EdgeInsets.only(left: 8),
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: const BoxDecoration(
                                color: AppColors.primaryContainer,
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                unreadCount.toString(),
                                style: const TextStyle(
                                  color: AppColors.onPrimaryContainer,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        ],
                      ),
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

  Widget _buildGroupChatRow({
    required String name,
    required String sender,
    required String message,
    required String time,
    int? unreadCount,
  }) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: AppColors.secondaryContainer,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                  ),
                ],
              ),
              child: const Icon(
                Icons.groups,
                color: AppColors.onSecondaryContainer,
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Container(
                padding: const EdgeInsets.only(bottom: 16),
                decoration: const BoxDecoration(
                  border: Border(bottom: BorderSide(color: AppColors.surfaceVariant)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            name,
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          time,
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: AppColors.secondary,
                              ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: RichText(
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            text: TextSpan(
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppColors.secondary,
                                  ),
                              children: [
                                TextSpan(
                                  text: sender,
                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                ),
                                TextSpan(text: message),
                              ],
                            ),
                          ),
                        ),
                        if (unreadCount != null)
                          Container(
                            margin: const EdgeInsets.only(left: 8),
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: const BoxDecoration(
                              color: AppColors.primaryContainer,
                              shape: BoxShape.circle,
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              unreadCount.toString(),
                              style: const TextStyle(
                                color: AppColors.onPrimaryContainer,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                      ],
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
