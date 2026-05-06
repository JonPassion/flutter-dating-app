import 'package:flutter/material.dart';
import 'package:dating_app/services/api_service.dart';

class BrowseScreen extends StatefulWidget {
  const BrowseScreen({super.key});

  @override
  State<BrowseScreen> createState() => _BrowseScreenState();
}

class _BrowseScreenState extends State<BrowseScreen> {
  Map<String, dynamic>? _currentUser;
  bool _isLoading = true;
  bool _isAnimating = false;

  @override
  void initState() {
    super.initState();
    _loadNextUser();
  }

  Future<void> _loadNextUser() async {
    try {
      final result = await ApiService.browseUsers();
      setState(() {
        _currentUser = result['user'];
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to load user: $e')),
        );
      }
    }
  }

  Future<void> _handleLike() async {
    if (_currentUser == null || _isAnimating) return;

    setState(() => _isAnimating = true);

    try {
      await ApiService.likeUser(_currentUser!['id']);
      _loadNextUser();
    } catch (e) {
      setState(() => _isAnimating = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to like user: $e')),
        );
      }
    }
  }

  Future<void> _handleDislike() async {
    if (_currentUser == null || _isAnimating) return;

    setState(() => _isAnimating = true);

    try {
      // You can implement dislike endpoint if needed
      _loadNextUser();
    } catch (e) {
      setState(() => _isAnimating = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to skip user: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (_currentUser == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Discover'),
          backgroundColor: Colors.pink,
        ),
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.favorite_border, size: 80, color: Colors.grey),
              const SizedBox(height: 20),
              const Text(
                'No more profiles',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                'Check back later for more people',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Discover'),
        backgroundColor: Colors.pink,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadNextUser,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              transform: Matrix4.identity()
                ..translate(0.0, _isAnimating ? -20.0 : 0.0),
              child: Card(
                margin: const EdgeInsets.all(16),
                elevation: 8,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 300,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                        image: _currentUser!['profile_picture'] != null
                            ? DecorationImage(
                                image: NetworkImage(_currentUser!['profile_picture']),
                                fit: BoxFit.cover,
                              )
                            : null,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                _currentUser!['username'] ?? 'Anonymous',
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              if (_currentUser!['age'] != null) ...[
                                const SizedBox(width: 8),
                                Text(
                                  '${_currentUser!['age']}',
                                  style: const TextStyle(fontSize: 18, color: Colors.grey),
                                ),
                              ],
                            ],
                          ),
                          if (_currentUser!['major'] != null) ...[
                            const SizedBox(height: 8),
                            Text(
                              _currentUser!['major'],
                              style: const TextStyle(fontSize: 16, color: Colors.pink),
                            ),
                          ],
                          if (_currentUser!['bio'] != null) ...[
                            const SizedBox(height: 12),
                            Text(
                              _currentUser!['bio'],
                              style: const TextStyle(fontSize: 14),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                          if (_currentUser!['interests'] != null) ...[
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 8,
                              children: (_currentUser!['interests'] as String)
                                  .split(',')
                                  .take(3)
                                  .map((interest) => Chip(
                                        label: interest.trim(),
                                        backgroundColor: Colors.pink.shade100,
                                        labelStyle: const TextStyle(color: Colors.pink),
                                      ))
                                  .toList(),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: _isAnimating ? null : _handleDislike,
                  icon: const Icon(Icons.close, color: Colors.white),
                  label: const Text('Skip'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: _isAnimating ? null : _handleLike,
                  icon: const Icon(Icons.favorite, color: Colors.white),
                  label: const Text('Like'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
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
}
