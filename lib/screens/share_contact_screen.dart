import 'dart:io';
import 'package:flutter/material.dart';
import 'package:talkify_flutter_app/theme/app_theme.dart';

class ShareContactScreen extends StatefulWidget {
  final String imagePath;

  const ShareContactScreen({
    super.key,
    required this.imagePath,
  });

  @override
  State<ShareContactScreen> createState() => _ShareContactScreenState();
}

class _ShareContactScreenState extends State<ShareContactScreen> {
  final TextEditingController _searchController = TextEditingController();
  final Set<int> _selectedIndices = {};
  bool _isShared = false;

  // Mock contacts list — in a real app, you'd fetch from device contacts
  final List<Map<String, String>> _contacts = [
    {'name': 'Rohan Mehta', 'phone': '+91 98765 43210', 'avatar': 'R'},
    {'name': 'Anjali Sharma', 'phone': '+91 87654 32109', 'avatar': 'A'},
    {'name': 'Vikram Singh', 'phone': '+91 76543 21098', 'avatar': 'V'},
    {'name': 'Priya Das', 'phone': '+91 65432 10987', 'avatar': 'P'},
    {'name': 'Rahul Kumar', 'phone': '+91 54321 09876', 'avatar': 'R'},
    {'name': 'Sneha Patel', 'phone': '+91 43210 98765', 'avatar': 'S'},
    {'name': 'Amit Joshi', 'phone': '+91 32109 87654', 'avatar': 'A'},
    {'name': 'Divya Reddy', 'phone': '+91 21098 76543', 'avatar': 'D'},
    {'name': 'Karan Gupta', 'phone': '+91 10987 65432', 'avatar': 'K'},
    {'name': 'Neha Agarwal', 'phone': '+91 09876 54321', 'avatar': 'N'},
  ];

  List<Map<String, String>> get _filteredContacts {
    final query = _searchController.text.toLowerCase();
    if (query.isEmpty) return _contacts;
    return _contacts
        .where((c) =>
            c['name']!.toLowerCase().contains(query) ||
            c['phone']!.contains(query))
        .toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _toggleSelection(int index) {
    setState(() {
      if (_selectedIndices.contains(index)) {
        _selectedIndices.remove(index);
      } else {
        _selectedIndices.add(index);
      }
    });
  }

  void _shareToSelected() {
    if (_selectedIndices.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please select at least one contact'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    setState(() {
      _isShared = true;
    });

    final selectedNames = _selectedIndices
        .map((i) => _filteredContacts[i]['name'])
        .join(', ');

    // Show success dialog
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        icon: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.primaryContainer.withOpacity(0.15),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.check_circle,
            color: AppColors.primaryContainer,
            size: 48,
          ),
        ),
        title: const Text('Photo Shared!'),
        content: Text(
          'Your photo has been shared with:\n$selectedNames',
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              // Pop back to main screen
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isShared) {
      return const SizedBox.shrink();
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.onSurface),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Share to Contacts',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: Column(
        children: [
          // Image preview at top
          Container(
            height: 150,
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.surfaceVariant),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.file(
                    File(widget.imagePath),
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.image, color: Colors.white, size: 14),
                          SizedBox(width: 4),
                          Text(
                            'Photo',
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Search bar
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(24),
              ),
              child: TextField(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Search contacts...',
                  hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.secondary,
                      ),
                  prefixIcon:
                      const Icon(Icons.search, color: AppColors.secondary),
                  border: InputBorder.none,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
              ),
            ),
          ),

          // Selected count
          if (_selectedIndices.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  Text(
                    '${_selectedIndices.length} selected',
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: AppColors.primaryContainer,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => setState(() => _selectedIndices.clear()),
                    child: Text(
                      'Clear',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            color: AppColors.secondary,
                          ),
                    ),
                  ),
                ],
              ),
            ),

          const SizedBox(height: 8),

          // Contact list
          Expanded(
            child: _filteredContacts.isEmpty
                ? Center(
                    child: Text(
                      'No contacts found',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppColors.secondary,
                          ),
                    ),
                  )
                : ListView.builder(
                    itemCount: _filteredContacts.length,
                    itemBuilder: (context, index) {
                      final contact = _filteredContacts[index];
                      final isSelected = _selectedIndices.contains(index);

                      return InkWell(
                        onTap: () => _toggleSelection(index),
                        child: Container(
                          color:
                              isSelected ? AppColors.primaryContainer.withOpacity(0.1) : Colors.transparent,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                          child: Row(
                            children: [
                              // Avatar
                              CircleAvatar(
                                radius: 24,
                                backgroundColor: isSelected
                                    ? AppColors.primaryContainer
                                    : AppColors.surfaceContainerHigh,
                                child: Text(
                                  contact['avatar']!,
                                  style: TextStyle(
                                    color: isSelected
                                        ? AppColors.onPrimaryContainer
                                        : AppColors.onSurfaceVariant,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      contact['name']!,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      contact['phone']!,
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelMedium
                                          ?.copyWith(
                                            color: AppColors.secondary,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                              // Checkbox
                              Container(
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: isSelected
                                      ? AppColors.primaryContainer
                                      : Colors.transparent,
                                  border: Border.all(
                                    color: isSelected
                                        ? AppColors.primaryContainer
                                        : AppColors.outlineVariant,
                                    width: 2,
                                  ),
                                ),
                                child: isSelected
                                    ? const Icon(
                                        Icons.check,
                                        size: 16,
                                        color: AppColors.onPrimaryContainer,
                                      )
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
      // Floating share button
      floatingActionButton: _selectedIndices.isNotEmpty
          ? FloatingActionButton.extended(
              onPressed: _shareToSelected,
              backgroundColor: AppColors.primaryContainer,
              foregroundColor: AppColors.onPrimaryContainer,
              icon: const Icon(Icons.send),
              label: Text('Share (${_selectedIndices.length})'),
            )
          : null,
    );
  }
}