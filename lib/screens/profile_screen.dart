import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme/colors.dart';
import '../services/language_service.dart';
import '../localization/app_localizations.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final languageService = Provider.of<LanguageService>(context);
    final local = AppLocalizations.of(languageService.languageCode);
    
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 100),
          child: Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 50,
                      backgroundImage: NetworkImage(
                        'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80',
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Alex Johnson",
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    Text(
                      "alex.johnson@email.com",
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 14,
                        color: AppColors.subText,
                      ),
                    ),
                    const SizedBox(height: 24),
                    
                    // Stats Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildStatCard("12", local.translate('books')),
                        _buildStatCard("8", local.translate('reading')),
                        _buildStatCard("24", local.translate('reviews')),
                      ],
                    ),
                  ],
                ),
              ),

              // Menu Items
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    _buildMenuItem(
                      Icons.person_outline,
                      local.translate('edit_profile'),
                      () {},
                    ),
                    const Divider(height: 1),
                    _buildMenuItem(
                      Icons.notifications_outlined,
                      local.translate('notifications'),
                      () {},
                    ),
                    const Divider(height: 1),
                    _buildMenuItem(
                      Icons.download_outlined,
                      local.translate('downloaded_books'),
                      () {},
                    ),
                    const Divider(height: 1),
                    _buildMenuItem(
                      Icons.language_outlined,
                      local.translate('language'),
                      () {
                        _showLanguageDialog(context, languageService, local);
                      },
                      trailing: languageService.isVietnamese ? 'Tiếng Việt' : 'English',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Preferences
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    _buildMenuItem(
                      Icons.dark_mode_outlined,
                      local.translate('dark_mode'),
                      () {},
                      trailing: Switch(
                        value: false,
                        onChanged: (value) {},
                        activeColor: AppColors.primary,
                      ),
                    ),
                    const Divider(height: 1),
                    _buildMenuItem(
                      Icons.privacy_tip_outlined,
                      local.translate('privacy_policy'),
                      () {},
                    ),
                    const Divider(height: 1),
                    _buildMenuItem(
                      Icons.help_outline,
                      local.translate('help_support'),
                      () {},
                    ),
                    const Divider(height: 1),
                    _buildMenuItem(
                      Icons.info_outline,
                      local.translate('about'),
                      () {},
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Logout Button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: const BorderSide(color: Colors.red),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.logout, color: Colors.red),
                        const SizedBox(width: 8),
                        Text(
                          "Logout",
                          style: GoogleFonts.plusJakartaSans(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),
              Text(
                "Version 1.0.0",
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 12,
                  color: AppColors.subText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showLanguageDialog(BuildContext context, LanguageService languageService, AppLocalizations local) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(
            local.translate('language_settings'),
            style: GoogleFonts.plusJakartaSans(
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _languageOption(
                context,
                'Tiếng Việt',
                'vi',
                languageService,
              ),
              const SizedBox(height: 12),
              _languageOption(
                context,
                'English',
                'en',
                languageService,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _languageOption(
    BuildContext context,
    String title,
    String languageCode,
    LanguageService languageService,
  ) {
    final isSelected = languageService.languageCode == languageCode;
    return InkWell(
      onTap: () {
        languageService.changeLanguage(languageCode);
        Navigator.pop(context);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 16,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected ? AppColors.primary : AppColors.textDark,
                ),
              ),
            ),
            if (isSelected)
              const Icon(
                Icons.check_circle,
                color: AppColors.primary,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 14,
            color: AppColors.subText,
          ),
        ),
      ],
    );
  }

  Widget _buildMenuItem(
    IconData icon,
    String title,
    VoidCallback onTap, {
    dynamic trailing,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.textDark),
      title: Text(
        title,
        style: GoogleFonts.plusJakartaSans(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: AppColors.textDark,
        ),
      ),
      trailing: trailing is String
          ? Text(
              trailing,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 14,
                color: AppColors.subText,
              ),
            )
          : trailing ?? const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
