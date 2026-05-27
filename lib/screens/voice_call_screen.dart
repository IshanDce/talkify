import 'package:flutter/material.dart';
import 'package:talkify_flutter_app/theme/app_theme.dart';
import 'dart:math' as math;

class VoiceCallScreen extends StatefulWidget {
  final String name;
  final String avatarUrl;

  const VoiceCallScreen({
    super.key,
    required this.name,
    required this.avatarUrl,
  });

  @override
  State<VoiceCallScreen> createState() => _VoiceCallScreenState();
}

class _VoiceCallScreenState extends State<VoiceCallScreen> with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Top App Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.lock, color: AppColors.onSurfaceVariant, size: 20),
                      const SizedBox(width: 4),
                      Text(
                        'End-to-end encrypted',
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(
                              color: AppColors.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                  const Icon(Icons.person_add, color: AppColors.onSurfaceVariant),
                ],
              ),
            ),
            
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Profile & Status Section
                  Column(
                    children: [
                      const SizedBox(height: 40),
                      SizedBox(
                        height: 220,
                        width: 220,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // Pulsing Rings
                            AnimatedBuilder(
                              animation: _pulseController,
                              builder: (context, child) {
                                return Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    _buildPulseRing(
                                      scale: 0.95 + (_pulseController.value * 0.25),
                                      opacity: math.max(0.0, 0.8 - (_pulseController.value * 0.8)),
                                    ),
                                    _buildPulseRing(
                                      scale: 0.95 + (((_pulseController.value + 0.5) % 1.0) * 0.25),
                                      opacity: math.max(0.0, 0.8 - (((_pulseController.value + 0.5) % 1.0) * 0.8)),
                                    ),
                                  ],
                                );
                              },
                            ),
                            // Profile Image
                            Container(
                              width: 160,
                              height: 160,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.surface, width: 4),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 10,
                                    spreadRadius: 2,
                                  ),
                                ],
                                image: DecorationImage(
                                  image: NetworkImage(widget.avatarUrl),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),
                      Text(
                        widget.name,
                        style: Theme.of(context).textTheme.displayLarge,
                      ),
                      const SizedBox(height: 8),
                      AnimatedBuilder(
                        animation: _pulseController,
                        builder: (context, child) {
                          return Opacity(
                            opacity: 0.5 + (math.sin(_pulseController.value * 2 * math.pi) + 1) * 0.25,
                            child: Text(
                              'Ringing...',
                              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                    color: AppColors.primary,
                                  ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  
                  // Bottom Actions
                  Column(
                    children: [
                      // Ambient Decoration / UI Pattern
                      Container(
                        width: 280,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerLow.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.white.withOpacity(0.2)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Opacity(
                              opacity: 0.6,
                              child: Column(
                                children: [
                                  const Icon(Icons.mic_off, color: AppColors.onSurfaceVariant),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Mute',
                                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                          color: AppColors.onSurfaceVariant,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            Container(width: 1, height: 32, color: AppColors.outlineVariant.withOpacity(0.3)),
                            Opacity(
                              opacity: 0.6,
                              child: Column(
                                children: [
                                  const Icon(Icons.volume_up, color: AppColors.onSurfaceVariant),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Speaker',
                                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                          color: AppColors.onSurfaceVariant,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 40),
                      // Call Actions
                      Padding(
                        padding: const EdgeInsets.only(bottom: 48.0, left: 40, right: 40),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Decline Button
                            Column(
                              children: [
                                GestureDetector(
                                  onTap: () => Navigator.of(context).pop(),
                                  child: Container(
                                    width: 80,
                                    height: 80,
                                    decoration: BoxDecoration(
                                      color: AppColors.error,
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: AppColors.error.withOpacity(0.2),
                                          blurRadius: 16,
                                          offset: const Offset(0, 8),
                                        ),
                                      ],
                                    ),
                                    child: const Icon(Icons.call_end, color: AppColors.onError, size: 32),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  'Decline',
                                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                        color: AppColors.secondary,
                                      ),
                                ),
                              ],
                            ),
                            // Accept Button
                            Column(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    // Handle Accept
                                  },
                                  child: Container(
                                    width: 80,
                                    height: 80,
                                    decoration: BoxDecoration(
                                      color: AppColors.primaryContainer,
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: AppColors.primaryContainer.withOpacity(0.3),
                                          blurRadius: 16,
                                          offset: const Offset(0, 8),
                                        ),
                                      ],
                                    ),
                                    child: const Icon(Icons.call, color: AppColors.onPrimaryContainer, size: 32),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  'Accept',
                                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                        color: AppColors.primary,
                                      ),
                                ),
                              ],
                            ),
                          ],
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

  Widget _buildPulseRing({required double scale, required double opacity}) {
    return Transform.scale(
      scale: scale,
      child: Opacity(
        opacity: opacity,
        child: Container(
          width: 200,
          height: 200,
          decoration: BoxDecoration(
            color: AppColors.primaryContainer.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}
