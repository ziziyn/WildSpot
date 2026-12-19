import 'package:flutter/material.dart';

import 'help_page.dart';

class TermsOfServicePage extends StatefulWidget {
  const TermsOfServicePage({super.key});

  @override
  State<TermsOfServicePage> createState() => _TermsOfServicePageState();
}

class _TermsOfServicePageState extends State<TermsOfServicePage> {
  final GlobalKey _accountKey = GlobalKey();
  final GlobalKey _observationsKey = GlobalKey();
  final GlobalKey _wildlifeKey = GlobalKey();
  final GlobalKey _communityKey = GlobalKey();
  final GlobalKey _changesKey = GlobalKey();

  void _scrollToSection(GlobalKey key) {
    final targetContext = key.currentContext;

    if (targetContext == null) return;

    Scrollable.ensureVisible(
      targetContext,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      alignment: 0.05,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Terms of Service'),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        elevation: 0,
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(12, 16, 12, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Using WildSpot',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onSurface,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                'Last updated: December 2026',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontStyle: FontStyle.italic,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                'By using WildSpot, you agree to the following terms. '
                'These terms explain the rules and responsibilities '
                'that you need to follow when using the application, '
                'including your account, wildlife observations, '
                'and interactions with other users.',
                textAlign: TextAlign.justify,
                style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
              ),

              const SizedBox(height: 16),

              // Table of Contents
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
                color: colorScheme.surfaceContainerHighest,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildContentsItem(
                      'Your account',
                      _accountKey,
                      colorScheme,
                    ),
                    _buildContentsItem(
                      'Your observations',
                      _observationsKey,
                      colorScheme,
                    ),
                    _buildContentsItem(
                      'Responsible wildlife observation',
                      _wildlifeKey,
                      colorScheme,
                    ),
                    _buildContentsItem(
                      'Community conduct',
                      _communityKey,
                      colorScheme,
                    ),
                    _buildContentsItem(
                      'Changes to these terms',
                      _changesKey,
                      colorScheme,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 1. Your account
              _buildSection(
                context,
                key: _accountKey,
                title: '1. Your account',
                paragraphs: [
                  'Keep your login details secure. You are responsible '
                      'for activity under your account.',

                  'Make sure the information you provide when creating '
                      'your account is accurate and up to date. You are '
                      'responsible for maintaining the security of your '
                      'login details and should not share your password '
                      'with other people.',

                  'If you notice any unusual activity or believe '
                      'someone else has accessed your account without '
                      'permission, take the necessary steps to secure '
                      'your account and contact our support team '
                      'if you need assistance.',
                ],
              ),

              // 2. Your observations
              _buildSection(
                context,
                key: _observationsKey,
                title: '2. Your observations',
                paragraphs: [
                  'Submit accurate information and only photos you '
                      'have the right to share.',

                  'When submitting wildlife observations, make sure '
                      'the information you provide, including photos, '
                      'species names, locations, and notes, reflects '
                      'your findings as accurately as possible.',

                  'Do not upload photos or other content that belongs '
                      'to someone else without permission. You are '
                      'responsible for the content you submit and share '
                      'through WildSpot.',
                ],
              ),

              // 3. Responsible wildlife observation
              _buildSection(
                context,
                key: _wildlifeKey,
                title: '3. Responsible wildlife observation',
                paragraphs: [
                  'Do not disturb, touch, or feed wild animals, '
                      'and put your safety first.',

                  'Always respect wildlife and its natural habitat '
                      'when making observations. Avoid actions that '
                      'may cause stress, injury, or harm to animals '
                      'or damage their environment.',

                  'Users are expected to observe wildlife responsibly, '
                      'follow local rules, and prioritize personal safety '
                      'when visiting observation areas. WildSpot encourages '
                      'users to document wildlife without interfering '
                      'with its natural behavior.',
                ],
              ),

              // 4. Community conduct
              _buildSection(
                context,
                key: _communityKey,
                title: '4. Community conduct',
                paragraphs: [
                  'Be respectful. Misleading, harmful, or inappropriate '
                      'content may be removed.',

                  'When interacting with other users, communicate '
                      'politely and respect different opinions. Do not '
                      'post offensive content, harass other users, '
                      'spread false information, or misuse Community '
                      'features.',

                  'Users are expected to help maintain a positive '
                      'environment where everyone can share observations '
                      'and exchange information comfortably. Content '
                      'that violates these expectations may be reviewed '
                      'and removed when necessary.',
                ],
              ),

              // 5. Changes to these terms
              _buildSection(
                context,
                key: _changesKey,
                title: '5. Changes to these terms',
                paragraphs: [
                  'We may update these terms and will show the latest '
                      'date above.',

                  'Changes may be made when there are updates to '
                      'WildSpot features, services, or applicable rules. '
                      'These updates help ensure that the terms remain '
                      'relevant to how the application is used.',

                  'We encourage users to review this page occasionally '
                      'to stay informed about any changes. The latest '
                      'revision date will be displayed at the top of '
                      'this page.',
                ],
              ),

              const SizedBox(height: 4),

              // Contact Support
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                color: colorScheme.primaryContainer,
                child: Text(
                  'Need help understanding these terms? '
                  'Reach our team through Help Center.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onPrimaryContainer,
                    height: 1.5,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (_) => const ContactSupportPage(),
                      ),
                    );
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: colorScheme.primary,
                    foregroundColor: colorScheme.onPrimary,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  child: const Text('Contact Us'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Table of Contents Item
  Widget _buildContentsItem(
    String title,
    GlobalKey targetKey,
    ColorScheme colorScheme,
  ) {
    return InkWell(
      onTap: () => _scrollToSection(targetKey),
      borderRadius: BorderRadius.circular(4),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 8),
        child: Text(
          title,
          style: TextStyle(
            color: colorScheme.primary,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  // Terms Section
  Widget _buildSection(
    BuildContext context, {
    required GlobalKey key,
    required String title,
    required List<String> paragraphs,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Padding(
      key: key,
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: colorScheme.onSurface,
            ),
          ),

          const SizedBox(height: 4),

          for (final paragraph in paragraphs) ...[
            Text(
              paragraph,
              textAlign: TextAlign.justify,
              style: theme.textTheme.bodyMedium?.copyWith(
                height: 1.5,
                color: colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }
}
