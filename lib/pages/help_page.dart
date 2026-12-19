import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

import '../core/app_theme.dart';

class FaqItem {
  final String question;
  final String answer;

  const FaqItem({required this.question, required this.answer});
}

class HelpCategory {
  final String title;
  final IconData icon;
  final List<FaqItem> questions;

  const HelpCategory({
    required this.title,
    required this.icon,
    required this.questions,
  });
}

class FaqSearchResult {
  final String category;
  final FaqItem faq;

  const FaqSearchResult({required this.category, required this.faq});
}

class HelpPage extends StatefulWidget {
  const HelpPage({super.key});

  @override
  State<HelpPage> createState() => _HelpPageState();
}

class _HelpPageState extends State<HelpPage> {
  final TextEditingController _searchController = TextEditingController();

  String _searchQuery = '';

  static const List<String> _popularQuestionTitles = [
    'How do I submit an observation?',
    'How do I earn badges?',
    'What should I do if I forget my password?',
  ];

  final List<HelpCategory> categories = const [
    HelpCategory(
      title: 'Getting Started',
      icon: Icons.rocket_launch_outlined,
      questions: [
        FaqItem(
          question: 'What is WildSpot?',
          answer:
              'WildSpot is a mobile application that helps you explore, observe, '
              'and document wildlife around you. You can discover wildlife-related '
              'information, submit observations, participate in missions, and '
              'connect with other users who share an interest in nature. '
              'The application encourages users to become more aware of wildlife '
              'and contribute to documenting biodiversity.',
        ),
        FaqItem(
          question: 'How do I get started?',
          answer:
              'First, create an account or sign in to your existing account. '
              'Complete your profile so your account information is up to date. '
              'After that, explore the available menus and read the instructions '
              'for each feature. You can start by browsing wildlife observations, '
              'joining available missions, or exploring the Community section.',
        ),
        FaqItem(
          question: 'How do I use the app?',
          answer:
              'Use the navigation menu to access the features available in '
              'WildSpot. You can browse wildlife observations, submit your own '
              'observations, join available missions, check your badges, and '
              'visit the Community section. Each feature has its own purpose, '
              'so open the relevant menu and follow the instructions displayed '
              'on the screen.',
        ),
      ],
    ),
    HelpCategory(
      title: 'Missions & Badges',
      icon: Icons.workspace_premium_outlined,
      questions: [
        FaqItem(
          question: 'What are missions?',
          answer:
              'Missions are activities designed to encourage users to explore '
              'nature and contribute wildlife observations. Each mission has '
              'its own description, objectives, and requirements. Some missions '
              'may involve observing wildlife, documenting findings, or completing '
              'specific activities. Read the mission details carefully before '
              'starting so you understand what needs to be completed.',
        ),
        FaqItem(
          question: 'How can I join a mission?',
          answer:
              'Open the Missions section and browse the available missions. '
              'Select a mission to view its description, objectives, and '
              'requirements. If the mission provides a join or start option, '
              'select it to participate. Make sure you understand the mission '
              'instructions before beginning the required activities.',
        ),
        FaqItem(
          question: 'How can I complete a mission?',
          answer:
              'Open the Missions section and select an available mission. Read '
              'the mission description, requirements, and instructions shown on '
              'its detail page. Complete the required activity and follow the '
              'in-app submission process, if one is provided. Make sure your '
              'submission meets the stated requirements. Check the mission status '
              'afterward to see whether your progress has been recorded.',
        ),
        FaqItem(
          question: 'How do I earn badges?',
          answer:
              'Badges are rewards associated with completing missions or '
              'achieving specific activities in the application. Each badge may '
              'have different requirements, depending on the achievement. Open '
              'the Missions or Badges section to review the available achievements '
              'and their conditions. Once the required activity is completed, '
              'the corresponding badge can be awarded according to the app\'s '
              'achievement rules.',
        ),
        FaqItem(
          question: 'Where can I check my mission progress?',
          answer:
              'Open the Missions section and select the mission you want to '
              'check. Review the status or progress information displayed on '
              'the mission page. If the application provides a completed, ongoing, '
              'or pending status, use it to understand your current progress. '
              'If your activity has not been recorded, check whether all mission '
              'requirements have been fulfilled and whether your submission '
              'was successful.',
        ),
      ],
    ),
    HelpCategory(
      title: 'Observations',
      icon: Icons.camera_alt_outlined,
      questions: [
        FaqItem(
          question: 'How do I submit an observation?',
          answer:
              'Open the observation feature and choose the option to create a '
              'new observation. Take a photo or select one from your device, '
              'then complete the information requested in the form. Check that '
              'the photo and details are correct before submitting. If location '
              'access is requested, allow it when appropriate so the observation '
              'can include its location. Make sure your internet connection is '
              'stable while submitting the observation.',
        ),
        FaqItem(
          question: 'What information should I include in an observation?',
          answer:
              'Provide a clear photo of the wildlife you observed and include '
              'the species name if you know it. Add the observation location '
              'and any other details requested by the form, such as the date, '
              'time, or notes about the animal\'s behavior. If you are unsure '
              'about the species, avoid guessing and provide only the information '
              'you can confirm. Accurate information helps make observations '
              'more useful for documentation.',
        ),
        FaqItem(
          question: 'What types of wildlife can I observe?',
          answer:
              'You can document wildlife that you encounter in your surroundings, '
              'depending on the observation categories supported by WildSpot. '
              'This may include animals such as birds, insects, mammals, reptiles, '
              'and other wildlife. Always observe animals responsibly. Avoid '
              'disturbing, touching, feeding, or approaching wild animals too '
              'closely just to take a photograph. Your safety and the animals\' '
              'well-being should always come first.',
        ),
        FaqItem(
          question: 'Can I edit or delete my observation?',
          answer:
              'Open your observation history and select the observation you '
              'want to manage. If an edit option is available, use it to update '
              'the information and save your changes. If a delete option is '
              'available, review the observation carefully before confirming '
              'its removal. If you cannot find these options, contact the support '
              'team and provide the details of the observation you want to change.',
        ),
        FaqItem(
          question: 'Why is my observation not appearing after submission?',
          answer:
              'Your observation may take some time to appear if the application '
              'is still processing the submission or if the observation requires '
              'review. First, check your internet connection and revisit your '
              'observation history. Make sure the submission process was completed '
              'successfully. If the observation is still missing, try reopening '
              'the application. If the issue continues, contact support and provide '
              'the approximate submission time and observation details.',
        ),
      ],
    ),
    HelpCategory(
      title: 'Community',
      icon: Icons.people_outline,
      questions: [
        FaqItem(
          question: 'What is the Community feature?',
          answer:
              'The Community feature allows users to connect, share experiences, '
              'and learn from other wildlife enthusiasts. You can explore content '
              'shared by other members and take part in interactions supported '
              'by the application. This feature provides an opportunity to exchange '
              'knowledge about wildlife and nature. Keep your contributions '
              'informative, relevant, and respectful of other users.',
        ),
        FaqItem(
          question: 'How can I interact with other users?',
          answer:
              'Open the Community section and browse the content available there. '
              'Use the interaction options shown on a post or profile, such as '
              'commenting or other available actions. When sharing opinions or '
              'information, communicate politely and stay on topic. Avoid sharing '
              'another person\'s private information without permission and '
              'respect different perspectives within the community.',
        ),
        FaqItem(
          question: 'How can I report inappropriate content?',
          answer:
              'If you find content that appears inappropriate or contains '
              'misleading wildlife information, record enough details to help '
              'the support team identify it. Use an in-app report option if one '
              'is available. Otherwise, contact the support team and explain '
              'why the content should be reviewed. When sharing corrections, '
              'use reliable information and communicate respectfully.',
        ),
        FaqItem(
          question: 'How can I keep my Community interactions safe?',
          answer:
              'Be careful when interacting with people you do not know. Avoid '
              'sharing sensitive personal information, passwords, private contact '
              'details, or your exact location publicly. Do not open suspicious '
              'links or respond to messages that seem unusual. If another user '
              'makes you uncomfortable or behaves inappropriately, use the '
              'available reporting options or contact the support team.',
        ),
      ],
    ),
    HelpCategory(
      title: 'Account & Profile',
      icon: Icons.person_outline,
      questions: [
        FaqItem(
          question: 'How do I update my profile?',
          answer:
              'Open your profile page and select the option to edit your profile. '
              'You can update the information available for editing, such as '
              'your name or other profile details. Review your changes and save '
              'them. If the updated information does not appear immediately, '
              'reopen your profile and check again.',
        ),
        FaqItem(
          question: 'How do I change my profile picture?',
          answer:
              'Open your profile page and select your current profile picture '
              'or the available photo option. Choose a new image from your device '
              'and adjust it if the application provides editing options. '
              'Confirm your selection and save the changes. Reopen your profile '
              'to check whether the new picture has been updated successfully.',
        ),
        FaqItem(
          question: 'What should I do if I forget my password?',
          answer:
              'If you cannot remember your password, open the sign-in page and '
              'look for a password recovery or reset option, if available. Follow '
              'the instructions provided to recover access to your account. '
              'Make sure you use the email address associated with your WildSpot '
              'account. If there is no recovery option or you cannot complete '
              'the process, contact the support team for further assistance.',
        ),
        FaqItem(
          question: 'How do I keep my account secure?',
          answer:
              'Use a strong password that is difficult for others to guess and '
              'avoid reusing the same password across multiple services. Never '
              'share your password or account credentials with anyone. Be careful '
              'when accessing your account on shared devices, and sign out when '
              'you have finished. Do not open suspicious links or provide account '
              'information through untrusted sources.',
        ),
      ],
    ),
    HelpCategory(
      title: 'Troubleshooting',
      icon: Icons.build_outlined,
      questions: [
        FaqItem(
          question: 'Why is the app not responding?',
          answer:
              'First, wait briefly to see whether the application responds. If '
              'it remains unresponsive, close and reopen the app. Check that your '
              'device has a stable internet connection and that you are using '
              'the latest available app version. You can also restart your '
              'device if the problem continues. If the issue happens repeatedly, '
              'note what you were doing when it occurred and contact the support team.',
        ),
        FaqItem(
          question: 'Why can I not upload an observation?',
          answer:
              'Check your internet connection and make sure the application has '
              'permission to access your camera and photos. Confirm that the '
              'selected image can be opened on your device and try uploading it '
              'again. If the upload still fails, try another internet connection '
              'and check whether the image meets any requirements shown by the '
              'application. Record any error message before contacting support.',
        ),
        FaqItem(
          question: 'Why is my badge not appearing after completing a mission?',
          answer:
              'A badge may not appear immediately after completing a mission '
              'because the activity or submission may still need to be processed '
              'or reviewed. First, check the mission status and confirm that all '
              'requirements have been fulfilled. You can also close and reopen '
              'the application to refresh the displayed information. If the badge '
              'is still missing, contact the support team and provide the mission '
              'name and relevant completion details.',
        ),
        FaqItem(
          question: 'What should I do if I encounter a bug?',
          answer:
              'Try closing and reopening the application, then repeat the action '
              'that caused the problem. If the issue continues, record what '
              'happened, which feature you were using, and any error message '
              'displayed. If possible, note the steps that caused the issue so '
              'the support team can understand how to reproduce it. Contact '
              'support and provide those details to help investigate the problem.',
        ),
        FaqItem(
          question: 'Why is the application running slowly?',
          answer:
              'The application may run slowly because of an unstable internet '
              'connection, limited device storage, or too many applications '
              'running in the background. Check your connection, close unused '
              'applications, and make sure your device has enough available '
              'storage. You can also restart the application and check whether '
              'an update is available. If the performance does not improve, '
              'contact the support team.',
        ),
      ],
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<({HelpCategory category, FaqItem faq})> get popularQuestions {
    final results = <({HelpCategory category, FaqItem faq})>[];

    for (final title in _popularQuestionTitles) {
      for (final category in categories) {
        for (final faq in category.questions) {
          if (faq.question == title) {
            results.add((category: category, faq: faq));
          }
        }
      }
    }

    return results;
  }

  List<FaqSearchResult> get searchResults {
    final query = _searchQuery.trim().toLowerCase();

    if (query.isEmpty) return [];

    final results = <FaqSearchResult>[];

    for (final category in categories) {
      for (final question in category.questions) {
        if (question.question.toLowerCase().contains(query) ||
            question.answer.toLowerCase().contains(query) ||
            category.title.toLowerCase().contains(query)) {
          results.add(FaqSearchResult(category: category.title, faq: question));
        }
      }
    }

    return results;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final forest = context.wsBrand.forest;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Back',
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Help Center'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  _searchQuery = value.trim().toLowerCase();
                });
              },
              style: const TextStyle(fontSize: 16),
              decoration: InputDecoration(
                hintText: 'Search Help Center...',
                hintStyle: const TextStyle(fontSize: 16),
                prefixIcon: const Icon(Icons.search, size: 24),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close),
                        tooltip: 'Clear search',
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _searchQuery = '';
                          });
                        },
                      )
                    : null,
                filled: true,
                fillColor: colorScheme.surfaceContainerHighest.withAlpha(120),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: forest, width: 1.5),
                ),
              ),
            ),
            const SizedBox(height: 24),

            if (_searchQuery.isNotEmpty) ...[
              Text(
                'Search Results',
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(fontSize: 20, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              if (searchResults.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 32),
                  child: Column(
                    children: [
                      Icon(
                        Icons.search_off,
                        size: 44,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'No FAQ found',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Try searching with different keywords.',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                )
              else
                ...searchResults.map(
                  (result) =>
                      _buildSearchResult(context, result, colorScheme, forest),
                ),
            ] else ...[
              Text(
                'Popular Questions',
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(fontSize: 20, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              ...popularQuestions.map(
                (item) => _buildPopularQuestion(
                  context,
                  item.category,
                  item.faq,
                  colorScheme,
                  forest,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'Help Categories',
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(fontSize: 20, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              ...categories.map(
                (category) =>
                    _buildCategory(context, category, colorScheme, forest),
              ),
            ],

            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFFB5EDC0),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.support_agent, size: 28, color: forest),
                  const SizedBox(height: 10),
                  Text(
                    'Still need help?',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: 20,
                      color: const Color(0xFF245D37),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "Can't find the answer you're looking for? "
                    'Get in touch with our support team.',
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.5,
                      color: Color(0xFF365C42),
                    ),
                  ),
                  const SizedBox(height: 14),
                  FilledButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ContactSupportPage(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.mail_outline, size: 18),
                    label: const Text('Contact Us'),
                    style: FilledButton.styleFrom(
                      backgroundColor: forest,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPopularQuestion(
    BuildContext context,
    HelpCategory category,
    FaqItem faq,
    ColorScheme colorScheme,
    Color forest,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withAlpha(150),
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: Icon(
          Icons.local_fire_department_outlined,
          color: forest,
          size: 24,
        ),
        title: Text(
          faq.question,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        trailing: const Icon(Icons.chevron_right),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => FaqDetailPage(category: category, faq: faq),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSearchResult(
    BuildContext context,
    FaqSearchResult result,
    ColorScheme colorScheme,
    Color forest,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withAlpha(150),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          collapsedShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
          title: Text(
            result.faq.question,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              result.category,
              style: TextStyle(
                fontSize: 14,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          iconColor: forest,
          collapsedIconColor: colorScheme.onSurfaceVariant,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                result.faq.answer,
                style: TextStyle(
                  fontSize: 15,
                  height: 1.6,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategory(
    BuildContext context,
    HelpCategory category,
    ColorScheme colorScheme,
    Color forest,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withAlpha(150),
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: Icon(category.icon, color: forest, size: 24),
        title: Text(
          category.title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        trailing: const Icon(Icons.chevron_right),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CategoryFaqPage(category: category),
            ),
          );
        },
      ),
    );
  }
}

class CategoryFaqPage extends StatelessWidget {
  final HelpCategory category;

  const CategoryFaqPage({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(category.title)),
      body: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: category.questions.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final question = category.questions[index];

            return Container(
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest.withAlpha(120),
                borderRadius: BorderRadius.circular(8),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                title: Text(
                  question.question,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                trailing: const Icon(Icons.chevron_right),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          FaqDetailPage(category: category, faq: question),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

class FaqDetailPage extends StatefulWidget {
  final HelpCategory category;
  final FaqItem faq;

  const FaqDetailPage({super.key, required this.category, required this.faq});

  @override
  State<FaqDetailPage> createState() => _FaqDetailPageState();
}

class _FaqDetailPageState extends State<FaqDetailPage> {
  /// null = belum memilih, true = Yes, false = No.
  bool? _isHelpful;

  List<FaqItem> get _relatedQuestions => widget.category.questions
      .where((item) => item.question != widget.faq.question)
      .take(3)
      .toList();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final forest = context.wsBrand.forest;
    final related = _relatedQuestions;

    return Scaffold(
      appBar: AppBar(title: Text(widget.category.title)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            Text(
              widget.faq.question,
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(fontSize: 20, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            Text(
              widget.faq.answer,
              style: TextStyle(
                fontSize: 15,
                height: 1.6,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 24),
            const Divider(height: 1),
            const SizedBox(height: 20),

            Text(
              'Was this answer helpful?',
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontSize: 17, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              children: [
                ChoiceChip(
                  avatar: const Icon(Icons.thumb_up_outlined, size: 18),
                  label: const Text('Yes'),
                  selected: _isHelpful == true,
                  showCheckmark: false,
                  selectedColor: forest.withAlpha(40),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  onSelected: (_) => setState(() => _isHelpful = true),
                ),
                ChoiceChip(
                  avatar: const Icon(Icons.thumb_down_outlined, size: 18),
                  label: const Text('No'),
                  selected: _isHelpful == false,
                  showCheckmark: false,
                  selectedColor: forest.withAlpha(40),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  onSelected: (_) => setState(() => _isHelpful = false),
                ),
              ],
            ),

            if (_isHelpful == true) ...[
              const SizedBox(height: 12),
              Text(
                'Thanks for your feedback.',
                style: TextStyle(
                  fontSize: 15,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],

            if (_isHelpful == false) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest.withAlpha(120),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Sorry this didn't help. Tell us what is missing and "
                      'our support team will assist you.',
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.5,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ContactSupportPage(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.mail_outline, size: 18),
                      label: const Text('Contact Us'),
                      style: FilledButton.styleFrom(
                        backgroundColor: forest,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],

            if (related.isNotEmpty) ...[
              const SizedBox(height: 28),
              Text(
                'Related Questions',
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(fontSize: 20, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              ...related.map(
                (item) => Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerHighest.withAlpha(120),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    title: Text(
                      item.question,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => FaqDetailPage(
                            category: widget.category,
                            faq: item,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Data satu lampiran yang dipilih user.
class _AttachmentItem {
  final PlatformFile file;
  final Uint8List? bytes; // hanya untuk gambar (preview)
  final int? size;

  const _AttachmentItem({required this.file, this.bytes, this.size});
}

class ContactSupportPage extends StatefulWidget {
  const ContactSupportPage({super.key});

  @override
  State<ContactSupportPage> createState() => _ContactSupportPageState();
}

class _ContactSupportPageState extends State<ContactSupportPage> {
  static const int _maxAttachments = 5;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  // Daftar lampiran (maksimal 5 file: gambar maupun PDF).
  final List<_AttachmentItem> _attachments = [];

  // Error hanya ditampilkan saat tombol Send ditekan.
  String? _nameError;
  String? _emailError;
  String? _messageError;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  String? _validateName(String? value) {
    if ((value ?? '').trim().isEmpty) return 'Name is required';
    return null;
  }

  String? _validateEmail(String? value) {
    final email = (value ?? '').trim();

    if (email.isEmpty) return 'Email is required';

    final isValid = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email);
    if (!isValid) return 'Invalid email format';

    return null;
  }

  String? _validateMessage(String? value) {
    final message = (value ?? '').trim();

    if (message.isEmpty) return 'Description is required';
    if (message.length < 10) {
      return 'Description must be at least 10 characters';
    }

    return null;
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  // Memilih file PDF, JPG, JPEG, atau PNG (maksimal 5 file).
  Future<void> _pickAttachments() async {
    final remaining = _maxAttachments - _attachments.length;

    if (remaining <= 0) {
      _showMessage('You can attach up to $_maxAttachments files.');
      return;
    }

    try {
      final files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
      );

      if (files.isEmpty) return; // user membatalkan

      // Pilihan yang melebihi sisa slot ditolak seluruhnya.
      if (files.length > remaining) {
        _showMessage(
          'You can only add $remaining more file(s). '
          'Maximum $_maxAttachments attachments.',
        );
        return;
      }

      final newItems = <_AttachmentItem>[];

      for (final file in files) {
        final extension = file.extension?.toLowerCase();
        final isImage = ['jpg', 'jpeg', 'png'].contains(extension);

        // Bytes hanya dibaca untuk gambar yang perlu ditampilkan sebagai preview.
        final Uint8List? bytes = isImage ? await file.readAsBytes() : null;

        // Pada file_picker v13, ukuran file dibaca melalui length().
        final int? size = file.lengthSync() ?? await file.length();

        newItems.add(_AttachmentItem(file: file, bytes: bytes, size: size));
      }

      if (!mounted) return;

      setState(() => _attachments.addAll(newItems));
    } catch (_) {
      if (!mounted) return;
      _showMessage('Could not select files. Please try again.');
    }
  }

  // Menghapus satu lampiran berdasarkan posisinya.
  void _removeAttachment(int index) {
    setState(() => _attachments.removeAt(index));
  }

  // Validasi dijalankan hanya saat Send ditekan, bukan saat user mengetik.
  void _submitMessage() {
    FocusScope.of(context).unfocus();

    final nameError = _validateName(_nameController.text);
    final emailError = _validateEmail(_emailController.text);
    final messageError = _validateMessage(_messageController.text);

    setState(() {
      _nameError = nameError;
      _emailError = emailError;
      _messageError = messageError;
    });

    if (nameError != null || emailError != null || messageError != null) {
      return;
    }

    _showMessage(
      'Thank you! Your message has been sent. We will reply to your email.',
    );

    _resetForm();
  }

  // Mengembalikan form ke kondisi awal setelah pesan terkirim.
  void _resetForm() {
    setState(() {
      _nameController.clear();
      _emailController.clear();
      _messageController.clear();
      _attachments.clear();
      _nameError = null;
      _emailError = null;
      _messageError = null;
    });

    // Kembali ke bagian atas halaman.
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  InputDecoration _decoration(
    BuildContext context, {
    required String label,
    required String hint,
    String? helper,
    String? errorText,
    Widget? prefixIcon,
    bool alignLabelWithHint = false,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final forest = context.wsBrand.forest;

    OutlineInputBorder border(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: color, width: width),
        );

    return InputDecoration(
      labelText: label,
      hintText: hint,
      helperText: helper,
      errorText: errorText,
      helperMaxLines: 2,
      errorMaxLines: 2,
      prefixIcon: prefixIcon,
      alignLabelWithHint: alignLabelWithHint,
      floatingLabelStyle: WidgetStateTextStyle.resolveWith((states) {
        if (states.contains(WidgetState.error)) {
          return TextStyle(color: colorScheme.error);
        }
        return TextStyle(color: forest);
      }),
      contentPadding: const EdgeInsets.all(16),
      helperStyle: TextStyle(fontSize: 14, color: colorScheme.onSurfaceVariant),
      errorStyle: TextStyle(fontSize: 14, color: colorScheme.error),
      counterStyle: TextStyle(
        fontSize: 14,
        color: colorScheme.onSurfaceVariant,
      ),
      border: border(colorScheme.outline),
      enabledBorder: border(colorScheme.outline),
      focusedBorder: border(forest, 2),
      errorBorder: border(colorScheme.error),
      focusedErrorBorder: border(colorScheme.error, 2),
    );
  }

  // Satu baris lampiran: preview gambar atau ikon PDF, nama, ukuran, tombol hapus.
  Widget _buildAttachmentTile(BuildContext context, int index) {
    final colorScheme = Theme.of(context).colorScheme;
    final forest = context.wsBrand.forest;

    final item = _attachments[index];
    final extension = item.file.extension?.toLowerCase();
    final isImage = ['jpg', 'jpeg', 'png'].contains(extension);
    final isPdf = extension == 'pdf';

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: colorScheme.outline),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          // Preview gambar.
          if (isImage && item.bytes != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.memory(
                item.bytes!,
                width: 56,
                height: 56,
                fit: BoxFit.cover,
              ),
            )
          else
            // Ikon PDF atau dokumen.
            Container(
              width: 56,
              height: 56,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                isPdf
                    ? Icons.picture_as_pdf_outlined
                    : Icons.insert_drive_file_outlined,
                size: 32,
                color: isPdf ? Colors.red : forest,
              ),
            ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.file.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.size != null
                      ? '${(item.size! / 1024).toStringAsFixed(1)} KB'
                      : 'File size unavailable',
                  style: TextStyle(
                    fontSize: 14,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),

          IconButton(
            tooltip: 'Remove attachment',
            onPressed: () => _removeAttachment(index),
            icon: const Icon(Icons.close),
          ),
        ],
      ),
    );
  }

  Widget _buildAttachmentSection(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final forest = context.wsBrand.forest;
    final isFull = _attachments.length >= _maxAttachments;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Attachments (optional)',
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            Text(
              '${_attachments.length}/$_maxAttachments',
              style: TextStyle(
                fontSize: 14,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),

        for (var i = 0; i < _attachments.length; i++) ...[
          _buildAttachmentTile(context, i),
          const SizedBox(height: 8),
        ],

        SizedBox(
          width: double.infinity,
          height: 56,
          child: OutlinedButton.icon(
            onPressed: isFull ? null : _pickAttachments,
            icon: const Icon(Icons.attach_file),
            label: Text(
              isFull
                  ? 'Maximum $_maxAttachments files reached'
                  : 'Add attachment',
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: forest,
              side: BorderSide(color: colorScheme.outline),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),

        Text(
          'Up to $_maxAttachments files: JPG, JPEG, PNG, or PDF',
          style: TextStyle(fontSize: 14, color: colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final forest = context.wsBrand.forest;

    return Scaffold(
      appBar: AppBar(title: const Text('Contact Us')),
      body: SafeArea(
        child: ListView(
          controller: _scrollController,
          padding: const EdgeInsets.all(24),
          children: [
            Text(
              'How can we help you?',
              style: Theme.of(context).textTheme.headlineSmall
                  ?.copyWith(fontSize: 24, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 16),

            Text(
              "Tell us about the issue you're experiencing. "
              'Our support team will assist you.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontSize: 16,
                color: colorScheme.onSurfaceVariant,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 32),

            TextFormField(
              controller: _nameController,
              textInputAction: TextInputAction.next,
              textCapitalization: TextCapitalization.words,
              style: const TextStyle(fontSize: 16),
              onChanged: (_) {
                if (_nameError != null) setState(() => _nameError = null);
              },
              decoration: _decoration(
                context,
                label: 'Name',
                hint: 'Enter name',
                errorText: _nameError,
                prefixIcon: const Icon(Icons.person_outline),
              ),
            ),
            const SizedBox(height: 24),

            TextFormField(
              controller: _emailController,
              textInputAction: TextInputAction.next,
              keyboardType: TextInputType.emailAddress,
              style: const TextStyle(fontSize: 16),
              onChanged: (_) {
                if (_emailError != null) setState(() => _emailError = null);
              },
              decoration: _decoration(
                context,
                label: 'Email',
                hint: 'Enter email address',
                errorText: _emailError,
                prefixIcon: const Icon(Icons.mail_outline),
              ),
            ),
            const SizedBox(height: 24),

            SizedBox(
              height: 224,
              child: TextFormField(
                controller: _messageController,
                minLines: null,
                maxLines: null,
                expands: true,
                maxLength: 500,
                textAlignVertical: TextAlignVertical.top,
                textCapitalization: TextCapitalization.sentences,
                style: const TextStyle(fontSize: 16),
                onChanged: (_) {
                  if (_messageError != null) {
                    setState(() => _messageError = null);
                  }
                },
                decoration: _decoration(
                  context,
                  label: 'Describe issue',
                  hint: 'Describe the issue',
                  errorText: _messageError,
                  alignLabelWithHint: true,
                ),
              ),
            ),
            const SizedBox(height: 24),

            _buildAttachmentSection(context),
            const SizedBox(height: 32),

            SizedBox(
              width: double.infinity,
              height: 56,
              child: FilledButton(
                onPressed: _submitMessage,
                style: FilledButton.styleFrom(
                  backgroundColor: forest,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Send',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
