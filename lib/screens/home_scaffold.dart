import 'package:flutter/material.dart';
import 'coaching_chat_screen.dart';

class HomeScaffold extends StatefulWidget {
  const HomeScaffold({super.key});

  @override
  State<HomeScaffold> createState() => _HomeScaffoldState();
}

class _HomeScaffoldState extends State<HomeScaffold> {
  int _currentIndex = 0;
  bool _showPastJourneys = true;

  void _togglePastJourneys(bool value) {
    setState(() => _showPastJourneys = value);
  }

  late List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _updateScreens();
  }

  void _updateScreens() {
    _screens = [
      const HomeFeedScreen(),
      LearnScreen(showPastJourneys: _showPastJourneys),
      SettingsScreen(
        showPastJourneys: _showPastJourneys,
        onTogglePastJourneys: _togglePastJourneys,
      ),
    ];
  }

  @override
  void setState(VoidCallback fn) {
    super.setState(fn);
    _updateScreens();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (idx) => setState(() => _currentIndex = idx),
          elevation: 0,
          backgroundColor: Colors.transparent,
          selectedItemColor: const Color(0xFFE6E6FA),
          unselectedItemColor: Colors.grey[400],
          showSelectedLabels: false,
          showUnselectedLabels: false,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite_rounded),
              label: "Learn",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings_rounded),
              label: "Settings",
            ),
          ],
        ),
      ),
    );
  }
}

class HomeFeedScreen extends StatefulWidget {
  const HomeFeedScreen({super.key});

  @override
  State<HomeFeedScreen> createState() => _HomeFeedScreenState();
}

class _HomeFeedScreenState extends State<HomeFeedScreen> {
  final List<Map<String, dynamic>> _anchors = [
    {
      "author": "You",
      "text": "Always here for you ❤️",
      "color": 0xFFF0FFF0,
      "imageUrl": "https://picsum.photos/400/300?random=10",
    },
    {
      "author": "Partner",
      "text": "Remember this sunset?",
      "color": 0xFFFFDAB9,
      "imageUrl": "https://picsum.photos/400/300?random=11",
    },
    {
      "author": "You",
      "text":
          "Don't forget we have that dinner with your parents tonight! Love you.",
      "color": 0xFFF0FFF0,
    },
    {
      "author": "Partner",
      "text": "Thank you for the coffee this morning. It made my day!",
      "color": 0xFFFFDAB9,
    },
  ];

  void _addAnchor(String type) {
    setState(() {
      if (type == "text") {
        _anchors.insert(0, {
          "author": "You",
          "text": "New note: Just thinking about you!",
          "color": 0xFFF0FFF0,
        });
      } else {
        _anchors.insert(0, {
          "author": "You",
          "text": "A new memory shared",
          "color": 0xFFF0FFF0,
          "imageUrl": "https://picsum.photos/400/300?random=${_anchors.length}",
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Section 1: Hero Image & Message
          Container(
            decoration: const BoxDecoration(
              color: Color(0xFFE6E6FA), // Lavender
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AspectRatio(
                  aspectRatio: 1.2,
                  child: Container(
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(40),
                        bottomRight: Radius.circular(40),
                      ),
                      image: DecorationImage(
                        image: NetworkImage(
                          "https://picsum.photos/800/600?random=2",
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Note from Partner",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.black54,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Left some of your fav fruits on the table :p",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.black.withOpacity(0.8),
                          fontStyle: FontStyle.italic,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Section 2: Anchors
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Relationship Anchors",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.add_circle_outline_rounded,
                        size: 28,
                      ),
                      onPressed: () => _showAddAnchorSheet(context),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ..._anchors.map(
                  (anchor) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _AnchorCard(
                      author: anchor["author"]!,
                      text: anchor["text"]!,
                      color: Color(anchor["color"] as int),
                      imageUrl: anchor["imageUrl"],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showAddAnchorSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(32),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Add an Anchor",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "Save a moment or a note for your partner",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                _SheetOption(
                  icon: Icons.text_fields_rounded,
                  label: "Text Note",
                  onTap: () {
                    Navigator.pop(context);
                    _addAnchor("text");
                  },
                  color: const Color(0xFFE6E6FA),
                ),
                const SizedBox(width: 20),
                _SheetOption(
                  icon: Icons.image_rounded,
                  label: "Photo",
                  onTap: () {
                    Navigator.pop(context);
                    _addAnchor("image");
                  },
                  color: const Color(0xFFF0FFF0),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class LearnScreen extends StatelessWidget {
  final bool showPastJourneys;
  const LearnScreen({super.key, required this.showPastJourneys});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBFDFF),
      body: CustomScrollView(
        slivers: [
          const SliverAppBar(
            expandedHeight: 120.0,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                "Learn",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              centerTitle: false,
              titlePadding: EdgeInsetsDirectional.only(start: 24, bottom: 16),
            ),
            backgroundColor: Colors.white,
            elevation: 0,
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "This week's focus",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 16),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CoachingChatScreen(),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(30),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFE6E6FA), Color(0xFFD8BFD8)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFE6E6FA).withOpacity(0.5),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: const Icon(
                              Icons.auto_awesome_rounded,
                              color: Colors.white,
                              size: 32,
                            ),
                          ),
                          const SizedBox(height: 24),
                          const Text(
                            "Start your journey",
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Chat with your personal relational coach to navigate this week's theme.",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white.withOpacity(0.9),
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 24),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              "Chat Now",
                              style: TextStyle(
                                color: Color(0xFFD8BFD8),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (showPastJourneys) ...[
                    const SizedBox(height: 40),
                    const Text(
                      "Past Journeys",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const _LearningItem(
                      title: "Active Listening",
                      subtitle: "Completed last Tuesday",
                      icon: Icons.headphones_rounded,
                    ),
                    const SizedBox(height: 12),
                    const _LearningItem(
                      title: "Conflict Resolution",
                      subtitle: "Completed 2 weeks ago",
                      icon: Icons.forum_rounded,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SheetOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;

  const _SheetOption({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 24),
          decoration: BoxDecoration(
            color: color.withOpacity(0.3),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: color),
          ),
          child: Column(
            children: [
              Icon(icon, size: 32, color: Colors.black87),
              const SizedBox(height: 12),
              Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AnchorCard extends StatelessWidget {
  final String author;
  final String text;
  final Color color;
  final String? imageUrl;

  const _AnchorCard({
    required this.author,
    required this.text,
    required this.color,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (imageUrl != null)
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
              child: Image.network(imageUrl!, height: 200, fit: BoxFit.cover),
            ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  author.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  text,
                  style: const TextStyle(
                    fontSize: 15,
                    height: 1.4,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LearningItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const _LearningItem({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF0F0F0)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFFBFDFF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: const Color(0xFFE6E6FA)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded, color: Colors.grey),
        ],
      ),
    );
  }
}

class SettingsScreen extends StatelessWidget {
  final bool showPastJourneys;
  final Function(bool) onTogglePastJourneys;

  const SettingsScreen({
    super.key,
    required this.showPastJourneys,
    required this.onTogglePastJourneys,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const ListTile(
            leading: Icon(Icons.person_outline),
            title: Text("Profile"),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.history_rounded),
            title: const Text("Show Past Journeys"),
            subtitle: const Text("Toggle to simulate Day 0 experience"),
            value: showPastJourneys,
            onChanged: onTogglePastJourneys,
            activeColor: const Color(0xFFE6E6FA),
          ),
          const ListTile(
            leading: Icon(Icons.favorite_outline),
            title: Text("Our Story"),
          ),
          const ListTile(
            leading: Icon(Icons.notifications_none),
            title: Text("Notifications"),
          ),
          const ListTile(
            leading: Icon(Icons.logout),
            title: Text("Logout"),
            iconColor: Colors.redAccent,
            textColor: Colors.redAccent,
          ),
        ],
      ),
    );
  }
}
