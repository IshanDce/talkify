import 'package:flutter/material.dart';
import 'package:talkify_flutter_app/theme/app_theme.dart';
import 'new_group_screen.dart';

class GroupsListTab extends StatelessWidget {
  const GroupsListTab({super.key});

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
            icon: const Icon(Icons.search, color: AppColors.onSurfaceVariant),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Search & Filter Bar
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
                  hintText: 'Search groups...',
                  hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.secondary,
                      ),
                  prefixIcon: const Icon(Icons.filter_list, color: AppColors.secondary),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
              ),
            ),
          ),
          
          // Groups List
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(top: 8, bottom: 80),
              children: [
                _buildGroupRow(
                  context,
                  title: 'Team Sync',
                  time: '10:42 AM',
                  sender: 'Alex: ',
                  message: "The Q4 roadmap looks solid! Let's finalize it.",
                  unreadCount: 3,
                  isHighlight: true,
                  avatarWidget: Container(
                    decoration: BoxDecoration(
                      color: AppColors.secondaryContainer,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Stack(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Image.network(
                                'https://lh3.googleusercontent.com/aida-public/AB6AXuBi8_pRs-ovuD35hKUCfRQdAnO5E4i3eMdZ7o8Oslkx8Upc7KbpsOfcmqLKkGAZpmbiniUzxRrV9mqjaDWHGzCv1b86dt_z7b5D4KA6ZOUKUpEekRWmn9gg0lULFwhnPbmmrpypkgBJtURvg-yLK0_lT59EVWAoDqku4O25okl_nPRbhD6fU_ObI47LfJdc9CBZPGKko4eVQgvXaj8GFTZqNOINxUtwoFPMLH5yUtllYyrUI5YDpzC97EV7Sp5RjYvgbnLaiUkF118',
                                fit: BoxFit.cover,
                                height: double.infinity,
                              ),
                            ),
                            const SizedBox(width: 2),
                            Expanded(
                              child: Column(
                                children: [
                                  Expanded(
                                    child: Image.network(
                                      'https://lh3.googleusercontent.com/aida-public/AB6AXuAzO88YF3Jrd5OEU4OT6-uY-04_xpV7QxtBqfC1NknpmmfYmV8s3-XI6qUQexAJcovX3C2GohM9jWdcV_uS0UOHjrI_-iF_Md70_McUpDGi7UStT-qlT81-6EtZWESsdBRrX6KFrJWkVzh-ninD6pa80aTbm59-vKemcCJqCGoeBfR5W7wkT5e1rPinJ2fDQo22BZd7APAIFzTGX73xNywS8HSCMBz_3ZPwrqYfuzlBBsoSBIgYimtc-9YVeuJyaeFwLXJSCMAeQs8',
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Expanded(
                                    child: Container(
                                      color: AppColors.primary,
                                      alignment: Alignment.center,
                                      child: const Text('+5', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                _buildGroupRow(
                  context,
                  title: 'Family Group',
                  time: 'Yesterday',
                  sender: 'Mom: ',
                  message: "Who's coming for dinner on Sunday? 🥘",
                  avatarWidget: Container(
                    decoration: BoxDecoration(
                      color: AppColors.tertiaryContainer,
                      shape: BoxShape.circle,
                      image: const DecorationImage(
                        image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuAJNSN1MOZCsxEEHsnYiABo3-yiooftYbTvBe41NCbjgODKuoR-LKQqODA3dx7tWxKe4gLbopHwULCNT3mdnFNj_oXjnw9xIRFxLbZsKz0l047k3lIBsTY9mlgeWlL7cA7Cn33I19kkwJCv5tS914WH4OYkbFkodz3IsSApHT3M0cXmRjIyEu-gQYIT6ERN-HU05Mc5yT5k9AIohtoOwLTOw_qpQdZB8QHMGs9p-p6OQVUAwjCGyx7jnAJbG9ZsUaL05pABqeCapp0'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                _buildGroupRow(
                  context,
                  title: 'Project Delta',
                  time: 'Yesterday',
                  sender: 'Sarah: ',
                  message: "Just uploaded the latest wireframes.",
                  avatarWidget: Container(
                    decoration: const BoxDecoration(
                      color: AppColors.surfaceContainerHighest,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: const Icon(Icons.change_history, color: AppColors.primary, size: 28),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const NewGroupScreen()),
          );
        },
        backgroundColor: AppColors.primaryContainer,
        foregroundColor: AppColors.onPrimaryContainer,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.group_add, size: 32),
      ),
    );
  }

  Widget _buildGroupRow(
    BuildContext context, {
    required String title,
    required String time,
    required String sender,
    required String message,
    int? unreadCount,
    bool isHighlight = false,
    required Widget avatarWidget,
  }) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Row(
          children: [
            SizedBox(
              width: 56,
              height: 56,
              child: avatarWidget,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        time,
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(
                              color: isHighlight ? AppColors.primary : AppColors.secondary,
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
                                  color: AppColors.onSurfaceVariant,
                                ),
                            children: [
                              TextSpan(
                                text: sender,
                                style: const TextStyle(fontWeight: FontWeight.w500, color: AppColors.onSurface),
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
          ],
        ),
      ),
    );
  }
}
