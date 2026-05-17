import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/user_model.dart';
import '../theme/app_theme.dart';
import '../widgets/profile_header.dart';
import '../widgets/stats_card.dart';
import '../widgets/menu_item.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = true;

  @override
  Widget build(BuildContext context) {
    const user = UserModel.mock;

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          _buildAppBar(context),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 16),

                // Profile Header Card
                ProfileHeader(user: user),

                const SizedBox(height: 16),

                // Stats Card
                StatsCard(
                  followers: user.followers,
                  following: user.following,
                  projects: user.projects,
                  likes: user.likes,
                ),

                // Account section
                const MenuSectionHeader(title: 'Account'),
                MenuCard(
                  children: [
                    ProfileMenuItem(
                      icon: Icons.person_outline_rounded,
                      title: 'Edit Profile',
                      subtitle: 'Update your personal info',
                      iconColor: AppTheme.accent,
                    ),
                    ProfileMenuItem(
                      icon: Icons.palette_outlined,
                      title: 'Portfolio',
                      subtitle: '${user.projects} published works',
                      iconColor: const Color(0xFFB06AB3),
                    ),
                    ProfileMenuItem(
                      icon: Icons.bookmark_border_rounded,
                      title: 'Saved Collections',
                      subtitle: '24 items saved',
                      iconColor: AppTheme.warning,
                      showDivider: false,
                    ),
                  ],
                ),

                // Preferences section
                const MenuSectionHeader(title: 'Preferences'),
                MenuCard(
                  children: [
                    ProfileMenuItem(
                      icon: Icons.notifications_outlined,
                      title: 'Notifications',
                      subtitle: 'Manage push alerts',
                      iconColor: AppTheme.success,
                      trailing: Switch(
                        value: _notificationsEnabled,
                        onChanged: (val) {
                          setState(() => _notificationsEnabled = val);
                          HapticFeedback.lightImpact();
                        },
                        activeColor: AppTheme.accent,
                        activeTrackColor: AppTheme.accentGlow,
                      ),
                    ),
                    ProfileMenuItem(
                      icon: Icons.dark_mode_outlined,
                      title: 'Dark Mode',
                      subtitle: 'Current: Enabled',
                      iconColor: const Color(0xFF6C63FF),
                      trailing: Switch(
                        value: _darkModeEnabled,
                        onChanged: (val) {
                          setState(() => _darkModeEnabled = val);
                          HapticFeedback.lightImpact();
                        },
                        activeColor: AppTheme.accent,
                        activeTrackColor: AppTheme.accentGlow,
                      ),
                    ),
                    ProfileMenuItem(
                      icon: Icons.language_rounded,
                      title: 'Language',
                      subtitle: 'English (US)',
                      iconColor: AppTheme.warning,
                      showDivider: false,
                    ),
                  ],
                ),

                // Privacy & Security section
                const MenuSectionHeader(title: 'Privacy & Security'),
                MenuCard(
                  children: [
                    ProfileMenuItem(
                      icon: Icons.lock_outline_rounded,
                      title: 'Privacy Settings',
                      subtitle: 'Control your visibility',
                      iconColor: AppTheme.success,
                    ),
                    ProfileMenuItem(
                      icon: Icons.security_rounded,
                      title: 'Security',
                      subtitle: '2FA enabled',
                      iconColor: AppTheme.accent,
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: AppTheme.success.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text(
                              'Active',
                              style: TextStyle(
                                color: AppTheme.success,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(Icons.chevron_right_rounded,
                              color: AppTheme.textMuted, size: 20),
                        ],
                      ),
                    ),
                    ProfileMenuItem(
                      icon: Icons.devices_outlined,
                      title: 'Active Sessions',
                      subtitle: '2 devices connected',
                      iconColor: const Color(0xFFB06AB3),
                      showDivider: false,
                    ),
                  ],
                ),

                // Support section
                const MenuSectionHeader(title: 'Support'),
                MenuCard(
                  children: [
                    ProfileMenuItem(
                      icon: Icons.help_outline_rounded,
                      title: 'Help Center',
                      iconColor: AppTheme.textSecondary,
                    ),
                    ProfileMenuItem(
                      icon: Icons.info_outline_rounded,
                      title: 'About',
                      subtitle: 'Version 1.0.0',
                      iconColor: AppTheme.textMuted,
                      showDivider: false,
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Logout button
                _buildLogoutButton(),

                const SizedBox(height: 32),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  SliverAppBar _buildAppBar(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      expandedHeight: 0,
      backgroundColor: AppTheme.background,
      elevation: 0,
      title: const Text(
        'Profile',
        style: TextStyle(
          color: AppTheme.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
      ),
      centerTitle: true,
      actions: [
        IconButton(
          icon: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppTheme.divider),
            ),
            child: const Icon(
              Icons.settings_outlined,
              color: AppTheme.textSecondary,
              size: 18,
            ),
          ),
          onPressed: () {},
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildLogoutButton() {
    return Container(
      width: double.infinity,
      height: 52,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.error.withOpacity(0.4)),
        color: AppTheme.error.withOpacity(0.06),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {},
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.logout_rounded, color: AppTheme.error, size: 20),
              SizedBox(width: 10),
              Text(
                'Log Out',
                style: TextStyle(
                  color: AppTheme.error,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
