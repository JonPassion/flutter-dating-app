import 'package:flutter/material.dart';
import 'package:dating_app/services/api_service.dart';

class MatchesScreen extends StatefulWidget {
  const MatchesScreen({super.key});

  @override
  State<MatchesScreen> createState() => _MatchesScreenState();
}

class _MatchesScreenState extends State<MatchesScreen> {
  List<dynamic> _matches = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadMatches();
  }

  Future<void> _loadMatches() async {
    try {
      final matches = await ApiService.getMatches();
      setState(() {
        _matches = matches;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to load matches: $e')),
        );
      }
    }
  }

  void _openChat(dynamic match) {
    Navigator.pushNamed(context, '/chat', arguments: {
      'matchId': match['id'],
      'name': match['other_user']['username'],
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Matches'),
        backgroundColor: Colors.pink,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _matches.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.favorite_border, size: 80, color: Colors.grey),
                      const SizedBox(height: 20),
                      const Text(
                        'No matches yet',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Keep browsing to find your perfect match!',
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  itemCount: _matches.length,
                  itemBuilder: (context, index) {
                    final match = _matches[index];
                    final otherUser = match['user1']['id'] == match['current_user_id']
                        ? match['user2']
                        : match['user1'];
                    
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(16),
                        leading: CircleAvatar(
                          radius: 30,
                          backgroundImage: otherUser['profile']?['profile_picture'] != null
                              ? NetworkImage(otherUser['profile']?['profile_picture'])
                              : null,
                          child: otherUser['profile']?['anonymous_mode'] == true
                              ? Text(otherUser['profile']?['anonymous_id'] ?? '?')
                              : Text(otherUser['username']?[0] ?? '?'),
                        ),
                        title: Text(
                          otherUser['profile']?['anonymous_mode'] == true
                              ? otherUser['profile']?['anonymous_id'] ?? 'Anonymous'
                              : otherUser['username'] ?? 'Unknown',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          'Matched ${DateTime.parse(match['created_at']).difference(DateTime.now()).inDays > 0 ? DateTime.parse(match['created_at']).difference(DateTime.now()).inDays : 0} days ago',
                          style: const TextStyle(color: Colors.grey),
                        ),
                        trailing: const Icon(Icons.chat, color: Colors.pink),
                        onTap: () => _openChat(match),
                      ),
                    );
                  },
                ),
    );
  }
}
