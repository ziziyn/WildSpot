import 'package:flutter/material.dart';

import 'help_page.dart';

class PrivacyPolicyPage extends StatefulWidget {
  const PrivacyPolicyPage({super.key});

  @override
  State<PrivacyPolicyPage> createState() => _PrivacyPolicyPageState();
}

class _PrivacyPolicyPageState extends State<PrivacyPolicyPage> {
  final GlobalKey _informationKey = GlobalKey();
  final GlobalKey _usageKey = GlobalKey();
  final GlobalKey _sharingKey = GlobalKey();
  final GlobalKey _locationKey = GlobalKey();
  final GlobalKey _rightsKey = GlobalKey();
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
        title: const Text('Privacy Policy'),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        elevation: 0,
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Privacy Policy',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onSurface,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                'Last updated: December 19, 2026',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontStyle: FontStyle.italic,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                'Welcome to WildSpot. This Privacy Policy explains '
                'how we collect, use, store, and share information '
                'when you use our application. As you explore wildlife '
                'observations, participate in missions, and interact '
                'with other members of the Community, certain '
                'information may be provided or collected to support '
                'these activities and improve your experience.',
                textAlign: TextAlign.justify,
                style: theme.textTheme.bodyMedium?.copyWith(height: 1.6),
              ),

              const SizedBox(height: 12),

              Text(
                'By using WildSpot, you acknowledge this Privacy '
                'Policy and understand how your information may be '
                'handled as described below. We encourage you to '
                'read this policy carefully so you can make informed '
                'decisions about the information you share through '
                'the application.',
                textAlign: TextAlign.justify,
                style: theme.textTheme.bodyMedium?.copyWith(height: 1.6),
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
                      'What information we collect',
                      _informationKey,
                      colorScheme,
                    ),
                    _buildContentsItem(
                      'How we use your information',
                      _usageKey,
                      colorScheme,
                    ),
                    _buildContentsItem(
                      'How we share your information',
                      _sharingKey,
                      colorScheme,
                    ),
                    _buildContentsItem(
                      'Location data',
                      _locationKey,
                      colorScheme,
                    ),
                    _buildContentsItem(
                      'Your rights and choices',
                      _rightsKey,
                      colorScheme,
                    ),
                    _buildContentsItem(
                      'Changes to this Privacy Policy',
                      _changesKey,
                      colorScheme,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              _buildSection(
                context,
                key: _informationKey,
                title: 'What information we collect',
                paragraphs: [
                  'When you use WildSpot, we may collect different '
                      'types of information depending on the features '
                      'you access and the activities you participate in. '
                      'This information helps us provide the application '
                      'services and maintain your account.',

                  'Information you provide includes your account '
                      'details, such as your name, email address, and '
                      'password when registering or managing your '
                      'account. You may also provide additional profile '
                      'information to help other users recognize you '
                      'within the application.',

                  'When submitting wildlife observations, you may '
                      'provide photos, species names, observation notes, '
                      'and other details related to your findings. These '
                      'submissions help document wildlife information '
                      'and allow you to participate in observation-related '
                      'activities available in WildSpot.',

                  'If you contact our support team, we may also '
                      'receive the information you include in your '
                      'message, such as your reported issue and any '
                      'attachments you choose to submit. This information '
                      'is used to understand your request and provide '
                      'appropriate assistance.',
                ],
              ),

              _buildSection(
                context,
                key: _usageKey,
                title: 'How we use your information',
                paragraphs: [
                  'The information collected through WildSpot is '
                      'used to support the features and services available '
                      'in the application. Account information helps us '
                      'manage your profile, maintain account access, '
                      'and provide a more organized user experience.',

                  'Observation information, including submitted '
                      'photos, species names, and notes, is used to '
                      'document wildlife findings and support activities '
                      'related to wildlife observations. It also allows '
                      'users to keep track of the observations they have '
                      'submitted through the application.',

                  'We may use relevant activity information to '
                      'support missions and badges, display progress, '
                      'and maintain features that encourage users to '
                      'participate in wildlife documentation activities.',

                  'Information may also be used to maintain and '
                      'improve application performance, identify technical '
                      'problems, and respond to questions or issues '
                      'reported through the Help Center. Our aim is to '
                      'ensure that WildSpot continues to provide useful '
                      'and reliable features for its users.',
                ],
              ),

              _buildSection(
                context,
                key: _sharingKey,
                title: 'How we share your information',
                paragraphs: [
                  'Some information you submit through WildSpot '
                      'may be visible to other users, depending on the '
                      'features you use and the privacy settings available '
                      'in the application. For example, wildlife '
                      'observations, photos, and community posts may '
                      'be displayed to other members when you choose '
                      'to share them.',

                  'Information shared through Community features '
                      'can help users exchange knowledge, discuss '
                      'wildlife observations, and learn from one another. '
                      'Before submitting content, we encourage you to '
                      'consider the information included in your posts '
                      'and review the available privacy settings.',

                  'We do not intend to make private account details '
                      'publicly available without a valid reason. However, '
                      'certain information may need to be shared with '
                      'service providers when necessary to support '
                      'application operations, maintain services, or '
                      'resolve technical issues.',

                  'Information may also be disclosed when required '
                      'by applicable laws or legal processes. We aim to '
                      'limit such disclosures to information that is '
                      'necessary for the relevant purpose.',
                ],
              ),

              _buildSection(
                context,
                key: _locationKey,
                title: 'Location data',
                paragraphs: [
                  'WildSpot may use location information to help '
                      'record where wildlife observations are made. '
                      'Location details provide additional context '
                      'for submitted observations and can help users '
                      'understand where certain wildlife findings '
                      'have been documented.',

                  'Location access depends on the permission '
                      'you grant through your device. When you allow '
                      'location access, the application may use the '
                      'available location information to support '
                      'features that require it, such as recording '
                      'the location of an observation.',

                  'You can allow or deny location access and '
                      'change your permission at any time through '
                      'your device settings or the Location Permissions '
                      'section in WildSpot, where available.',

                  'Please note that disabling location access may '
                      'affect features that depend on location '
                      'information. You can still use other available '
                      'features that do not require location access.',
                ],
              ),

              _buildSection(
                context,
                key: _rightsKey,
                title: 'Your rights and choices',
                paragraphs: [
                  'Your personal information belongs to you, and '
                      'we want you to have control over the information '
                      'you provide through WildSpot. You can review '
                      'and update certain account details through '
                      'the available settings in the application.',

                  'You can edit your name and profile information '
                      'through Account Details. You can also manage '
                      'available privacy settings to control who can '
                      'see your observations and other content you '
                      'share through the application.',

                  'You have the option to manage location access '
                      'through Location Permissions. This allows you '
                      'to decide whether WildSpot can access your '
                      'device location for features that require it.',

                  'If you want to request the deletion of your '
                      'personal information or need assistance with '
                      'a data-related concern, you can contact our '
                      'support team through the Help Center. Our team '
                      'will review your request and provide further '
                      'assistance according to applicable privacy '
                      'requirements and available procedures.',

                  'We encourage you to review your account and '
                      'privacy settings regularly to make sure your '
                      'information is managed according to your '
                      'preferences.',
                ],
              ),

              _buildSection(
                context,
                key: _changesKey,
                title: 'Changes to this Privacy Policy',
                paragraphs: [
                  'We may update this Privacy Policy from time '
                      'to time to reflect changes in WildSpot features, '
                      'the way information is handled, or applicable '
                      'regulations. These updates help ensure that '
                      'the policy remains relevant to the services '
                      'provided through the application.',

                  'When changes are made, the updated policy '
                      'will be displayed on this page together with '
                      'the latest revision date. We encourage users '
                      'to review this page occasionally so they can '
                      'stay informed about how their information '
                      'is collected and used.',

                  'By continuing to use WildSpot after an updated '
                      'Privacy Policy is made available, you acknowledge '
                      'the revised policy and its contents.',
                ],
              ),

              const SizedBox(height: 8),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                color: colorScheme.primaryContainer,
                child: Text(
                  'Questions about your data? Reach our team '
                  'through the Help Center.',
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
      padding: const EdgeInsets.only(bottom: 20),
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

          const SizedBox(height: 7),

          for (final paragraph in paragraphs) ...[
            Text(
              paragraph,
              textAlign: TextAlign.justify,
              style: theme.textTheme.bodyMedium?.copyWith(
                height: 1.6,
                color: colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}
