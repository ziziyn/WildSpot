import 'package:flutter/material.dart';

class HelpPage extends StatefulWidget {
  const HelpPage({super.key});

  @override
  State<HelpPage> createState() => _HelpPageState();
}

class _HelpPageState extends State<HelpPage> {
  final TextEditingController _searchController = TextEditingController();

  String searchQuery = '';

  final Color primaryGreen = const Color(0xFF286341);
  final Color backgroundColor = const Color(0xFFF5FAF4);

  final List<HelpCategory> categories = [
    HelpCategory(
      title: 'Getting Started',
      icon: Icons.rocket_launch_outlined,
      questions: [
        HelpQuestion(
          question: 'What is WildSpot?',
          answer: 'WildSpot is an application that helps you explore, observe, and learn about biodiversity around you.',
        ),
        HelpQuestion(
          question: 'How do I get started?',
          answer: 'Start by exploring the Home page, discovering missions, and recording your observations.',
        ),
      ],
    ),
    HelpCategory(
      title: 'Missions & Badges',
      icon: Icons.workspace_premium_outlined,
      questions: [
        HelpQuestion(
          question: 'How do I complete a mission?',
          answer: 'Open the Missions page, select an available mission, and follow the instructions until you complete it.',
        ),
        HelpQuestion(
          question: 'How do I earn badges?',
          answer: 'Badges are earned by completing specific activities and achievements in WildSpot.',
        ),
      ],
    ),
    HelpCategory(
      title: 'Observations',
      icon: Icons.camera_alt_outlined,
      questions: [
        HelpQuestion(
          question: 'How do I submit an observation?',
          answer: 'Open the observation feature, take or upload a photo, complete the required information, and submit it.',
        ),
        HelpQuestion(
          question: 'Can I edit my observation?',
          answer: 'You can manage your submitted observations from your observation history, where editing is available.',
        ),
      ],
    ),
    HelpCategory(
      title: 'Community',
      icon: Icons.people_outline,
      questions: [
        HelpQuestion(
          question: 'How do I interact with other users?',
          answer: 'Visit the Community page to explore posts and interact with other users.',
        ),
        HelpQuestion(
          question: 'How do I create a post?',
          answer: 'Use the post creation feature in the Community page to share your biodiversity observations.',
        ),
      ],
    ),
    HelpCategory(
      title: 'Account & Profile',
      icon: Icons.person_outline,
      questions: [
        HelpQuestion(
          question: 'How do I update my profile?',
          answer: 'Open your Profile page to view and update your personal information.',
        ),
        HelpQuestion(
          question: 'How do I change my settings?',
          answer: 'Open Settings from the top app bar to manage your application preferences.',
        ),
      ],
    ),
    HelpCategory(
      title: 'Troubleshooting',
      icon: Icons.build_outlined,
      questions: [
        HelpQuestion(
          question: 'What should I do if the app is not responding?',
          answer: 'Try closing and reopening the application. If the issue continues, contact our support team.',
        ),
        HelpQuestion(
          question: 'What if I find a technical issue?',
          answer:
              'Please contact support and describe the issue you encountered.',
        ),
      ],
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // SEARCH FUNCTION
  List<Map<String, dynamic>> get searchResults {
    final query = searchQuery.toLowerCase();

    if (query.isEmpty) return [];

    List<Map<String, dynamic>> results = [];

    for (var category in categories) {
      for (var question in category.questions) {
        if (question.question.toLowerCase().contains(query) ||
            question.answer.toLowerCase().contains(query) ||
            category.title.toLowerCase().contains(query)) {
          results.add({'category': category, 'question': question});
        }
      }
    }

    return results;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text(
          'Help Center',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: primaryGreen,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'How can we help you?',
            style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 8),

          Text(
            'Find answers and learn more about using WildSpot.',
            style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
          ),

          const SizedBox(height: 20),

          // SEARCH BAR
          TextField(
            controller: _searchController,
            onChanged: (value) {
              setState(() {
                searchQuery = value;
              });
            },
            decoration: InputDecoration(
              hintText: 'Search for help...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        _searchController.clear();
                        setState(() {
                          searchQuery = '';
                        });
                      },
                    )
                  : null,
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          const SizedBox(height: 25),

          // DYNAMIC SEARCH RESULTS
          if (searchQuery.isNotEmpty) ...[
            const Text(
              'Search Results',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            if (searchResults.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 25),
                child: Center(
                  child: Column(
                    children: [
                      Icon(Icons.search_off, size: 45, color: Colors.grey),
                      SizedBox(height: 10),
                      Text('No results found.'),
                    ],
                  ),
                ),
              )
            else
              ...searchResults.map((result) {
                final question = result['question'] as HelpQuestion;
                final category = result['category'] as HelpCategory;

                return Card(
                  color: Colors.white,
                  elevation: 0,
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: Icon(Icons.help_outline, color: primaryGreen),
                    title: Text(
                      question.question,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(category.title),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 15),
                    onTap: () {
                      openQuestion(category, question);
                    },
                  ),
                );
              }),
          ] else ...[
            // HELP CATEGORIES
            const Text(
              'Help Categories',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            ...categories.map((category) {
              return Card(
                color: const Color(0xFFEEF3EC),
                elevation: 0,
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 5,
                  ),
                  leading: Icon(category.icon, color: primaryGreen),
                  title: Text(
                    category.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 15),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HelpCategoryPage(
                          category: category,
                          primaryGreen: primaryGreen,
                          backgroundColor: backgroundColor,
                          onQuestionTap: (question) {
                            openQuestion(category, question);
                          },
                        ),
                      ),
                    );
                  },
                ),
              );
            }),

            const SizedBox(height: 18),

            // CONTACT SUPPORT
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFB5EFC1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.support_agent, size: 32, color: primaryGreen),

                  const SizedBox(height: 12),

                  const Text(
                    'Still need help?',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF245438),
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Can’t find the answer you’re looking for? '
                    'Get in touch with our support team.',
                    style: TextStyle(fontSize: 13, color: Color(0xFF315C40)),
                  ),

                  const SizedBox(height: 16),

                  ElevatedButton.icon(
                    onPressed: contactSupport,
                    icon: const Icon(Icons.mail_outline, size: 18),
                    label: const Text('Contact Support'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryGreen,
                      foregroundColor: Colors.white,
                      elevation: 0,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  // OPEN FAQ DETAIL
  void openQuestion(HelpCategory category, HelpQuestion question) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HelpDetailPage(
          category: category,
          question: question,
          primaryGreen: primaryGreen,
          backgroundColor: backgroundColor,
        ),
      ),
    );
  }

  // CONTACT SUPPORT
  void contactSupport() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Contact Support'),
          content: const Text(
            'For assistance, please contact the WildSpot support team.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }
}

// ==========================================
// HELP CATEGORY MODEL
// ==========================================

class HelpCategory {
  final String title;
  final IconData icon;
  final List<HelpQuestion> questions;

  HelpCategory({
    required this.title,
    required this.icon,
    required this.questions,
  });
}

// ==========================================
// HELP QUESTION MODEL
// ==========================================

class HelpQuestion {
  final String question;
  final String answer;

  HelpQuestion({required this.question, required this.answer});
}

// ==========================================
// CATEGORY PAGE
// ==========================================

class HelpCategoryPage extends StatelessWidget {
  final HelpCategory category;
  final Color primaryGreen;
  final Color backgroundColor;
  final Function(HelpQuestion) onQuestionTap;

  const HelpCategoryPage({
    super.key,
    required this.category,
    required this.primaryGreen,
    required this.backgroundColor,
    required this.onQuestionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text(category.title),
        backgroundColor: primaryGreen,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Frequently Asked Questions',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 8),

          Text(
            'Browse questions related to ${category.title}.',
            style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
          ),

          const SizedBox(height: 20),

          ...category.questions.map((question) {
            return Card(
              color: Colors.white,
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(12),
                leading: Icon(Icons.help_outline, color: primaryGreen),
                title: Text(
                  question.question,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                trailing: const Icon(Icons.arrow_forward_ios, size: 15),
                onTap: () {
                  onQuestionTap(question);
                },
              ),
            );
          }),
        ],
      ),
    );
  }
}

// ==========================================
// FAQ DETAIL PAGE
// ==========================================

class HelpDetailPage extends StatelessWidget {
  final HelpCategory category;
  final HelpQuestion question;
  final Color primaryGreen;
  final Color backgroundColor;

  const HelpDetailPage({
    super.key,
    required this.category,
    required this.question,
    required this.primaryGreen,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text('Help Center'),
        backgroundColor: primaryGreen,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              Icon(category.icon, color: primaryGreen, size: 20),
              const SizedBox(width: 8),
              Text(
                category.title,
                style: TextStyle(
                  color: primaryGreen,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          Text(
            question.question,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Answer',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: primaryGreen,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  question.answer,
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.7,
                    color: Colors.grey.shade800,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          OutlinedButton.icon(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.arrow_back),
            label: const Text('Back to Questions'),
            style: OutlinedButton.styleFrom(
              foregroundColor: primaryGreen,
              side: BorderSide(color: primaryGreen),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ],
      ),
    );
  }
}
