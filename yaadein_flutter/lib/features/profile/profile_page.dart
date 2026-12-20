import 'package:flutter/material.dart';

import '../../core/app_constants.dart';
import '../../core/app_strings.dart';
import '../../core/app_theme.dart';
import '../../providers/session_provider.dart';
import '../../widgets/language_switcher.dart';

/// Profile tab: shows guest nickname, EN/HI/TE language switcher,
/// server-persisted favourite tags, and Log out button.
class ProfilePage extends StatelessWidget {
  final SessionProvider sessionProvider;
  final VoidCallback? onBackPressed;

  const ProfilePage({
    super.key,
    required this.sessionProvider,
    this.onBackPressed,
  });

  Future<void> _toggleTag(BuildContext context, String tag) async {
    final ok = await sessionProvider.toggleFavouriteTag(tag);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not save favourite tags. Please try again.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ListenableBuilder(
      listenable: sessionProvider,
      builder: (context, _) {
        final profile = sessionProvider.profile;
        final lang = sessionProvider.language;
        final favTags = profile?.favouriteTags ?? const <String>[];

        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              tooltip: 'Back',
              icon: const Icon(Icons.arrow_back_rounded),
              iconSize: 24,
              style: IconButton.styleFrom(
                minimumSize: const Size(48, 48),
              ),
              onPressed: onBackPressed ?? () => Navigator.of(context).maybePop(),
            ),
            title: Text(AppStrings.navProfile(lang)),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      // Nickname identity card.
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  color: YaadeinColors.terracotta.withValues(
                                    alpha: 0.12,
                                  ),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.person_outline_rounded,
                                  color: YaadeinColors.terracotta,
                                  size: 24,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'NICKNAME',
                                      style: textTheme.labelSmall,
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      profile?.nickname ?? 'Guest',
                                      style: textTheme.titleLarge,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Language switcher card.
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'LANGUAGE',
                                      style: textTheme.labelSmall,
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      AppStrings.languageName(lang),
                                      style: textTheme.titleMedium,
                                    ),
                                  ],
                                ),
                              ),
                              LanguageSwitcher(
                                value: lang,
                                onChanged: sessionProvider.setLanguage,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Favourite tags card (saved to server profile).
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'FAVOURITE TAGS',
                                style: textTheme.labelSmall,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Saved to your profile for nearby prompts and tailored discovery.',
                                style: textTheme.bodyMedium,
                              ),
                              const SizedBox(height: 12),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: kMemoryHashtags.map((tag) {
                                  final selected = favTags.contains(tag);
                                  return FilterChip(
                                    label: Text('#$tag'),
                                    selected: selected,
                                    selectedColor: YaadeinColors.terracotta,
                                    backgroundColor: YaadeinColors.parchment,
                                    checkmarkColor: Colors.white,
                                    labelStyle: TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w600,
                                      color: selected
                                          ? Colors.white
                                          : YaadeinColors.ink,
                                    ),
                                    side: BorderSide(
                                      color: selected
                                          ? YaadeinColors.terracotta
                                          : YaadeinColors.border,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    onSelected: (_) => _toggleTag(context, tag),
                                  );
                                }).toList(),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),

                      OutlinedButton.icon(
                        onPressed: sessionProvider.signOut,
                        icon: const Icon(Icons.logout_rounded, size: 18),
                        label: Text(AppStrings.logOutLabel(lang)),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: YaadeinColors.terracottaDark,
                          side: BorderSide(
                            color: YaadeinColors.terracotta.withValues(
                              alpha: 0.45,
                            ),
                          ),
                          minimumSize: const Size(double.infinity, 48),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
