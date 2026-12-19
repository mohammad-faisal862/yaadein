import 'package:flutter/material.dart';
import 'package:yaadein_client/yaadein_client.dart';

import '../../core/app_strings.dart';
import '../../core/app_theme.dart';
import '../../providers/session_provider.dart';
import '../../widgets/demo_image_banner.dart';

/// Anonymous nickname-only onboarding — no email or password required.
class JoinPage extends StatefulWidget {
  final SessionProvider sessionProvider;

  const JoinPage({super.key, required this.sessionProvider});

  @override
  State<JoinPage> createState() => _JoinPageState();
}

class _JoinPageState extends State<JoinPage> {
  final _nicknameController = TextEditingController();
  AppLanguage _selectedLanguage = AppLanguage.en;

  @override
  void dispose() {
    _nicknameController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    await widget.sessionProvider.joinWithNickname(
      _nicknameController.text,
      _selectedLanguage,
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: ListenableBuilder(
        listenable: widget.sessionProvider,
        builder: (context, _) {
          final busy = widget.sessionProvider.isSubmitting;
          final error = widget.sessionProvider.errorMessage;

          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 460),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          const DemoImageBanner(
                            primaryTag: 'historical',
                            yearLabel: 'HYDERABAD ATLAS',
                            height: 190,
                            showDemoBadge: true,
                            borderRadius: BorderRadius.all(Radius.circular(24)),
                          ),
                          Positioned(
                            left: 18,
                            right: 18,
                            bottom: 18,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Yaadein',
                                  style: textTheme.displayLarge?.copyWith(
                                    color: Colors.white,
                                    fontSize: 40,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Hidden in Plain Sight · Sourced stories in your language',
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: Colors.white.withValues(alpha: 0.92),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 26),
                      Text(
                        'Join as an explorer',
                        style: textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'No email or password needed. Pick a nickname and preferred language to explore sourced stories around you.',
                        style: textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'NICKNAME',
                        style: textTheme.labelSmall,
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _nicknameController,
                        textInputAction: TextInputAction.done,
                        maxLength: 24,
                        enabled: !busy,
                        onChanged: (_) => widget.sessionProvider.clearError(),
                        onSubmitted: (_) => _submit(),
                        decoration: const InputDecoration(
                          hintText: 'e.g., Ananya, Kabir, Aarav',
                          prefixIcon: Icon(
                            Icons.person_outline_rounded,
                            color: YaadeinColors.terracotta,
                          ),
                          counterText: '',
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'PREFERRED LANGUAGE',
                        style: textTheme.labelSmall,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: AppLanguage.values.map((lang) {
                          final selected = lang == _selectedLanguage;
                          return Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(
                                right: lang == AppLanguage.te ? 0 : 8,
                              ),
                              child: InkWell(
                                onTap: busy
                                    ? null
                                    : () => setState(
                                        () => _selectedLanguage = lang,
                                      ),
                                borderRadius: BorderRadius.circular(12),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 180),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                  ),
                                  decoration: BoxDecoration(
                                    color: selected
                                        ? YaadeinColors.ink
                                        : YaadeinColors.card,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: selected
                                          ? YaadeinColors.ink
                                          : YaadeinColors.border,
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      Text(
                                        AppStrings.languageShort(lang),
                                        style: TextStyle(
                                          fontWeight: FontWeight.w800,
                                          fontSize: 14,
                                          color: selected
                                              ? Colors.white
                                              : YaadeinColors.ink,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        switch (lang) {
                                          AppLanguage.en => 'English',
                                          AppLanguage.hi => 'हिन्दी',
                                          AppLanguage.te => 'తెలుగు',
                                        },
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: selected
                                              ? Colors.white.withValues(
                                                  alpha: 0.8,
                                                )
                                              : YaadeinColors.inkMuted,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      if (error != null) ...[
                        const SizedBox(height: 14),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: YaadeinColors.terracotta.withValues(
                              alpha: 0.1,
                            ),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: YaadeinColors.terracotta.withValues(
                                alpha: 0.35,
                              ),
                            ),
                          ),
                          child: Text(
                            error,
                            style: const TextStyle(
                              color: YaadeinColors.terracottaDark,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: 22),
                      ElevatedButton(
                        onPressed: busy ? null : _submit,
                        child: busy
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.2,
                                  color: Colors.white,
                                ),
                              )
                            : const Text('Enter Yaadein'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
