// ─── STEP 4 : UI ─────────────────────────────────────────────────────────────
// ConsumerWidget watches postStreamProvider and renders a Card per user.
// Each Card shows: avatar (initials), name, username, email, phone,
// website, company and city — all real data from /users.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/post_model.dart';
import '../provider/post_provider.dart';

class PostScreen extends ConsumerWidget {
  const PostScreen({super.key});

  // ── Colours used across the card ──────────────────────────────────────────
  static const _purple = Colors.deepPurple;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the StreamProvider → AsyncValue<List<UserModel>>
    final asyncUsers = ref.watch(postStreamProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F8),
      appBar: AppBar(
        backgroundColor: _purple,
        foregroundColor: Colors.white,
        title: const Text('Users — StreamProvider'),
        centerTitle: true,
        elevation: 4,
      ),
      body: asyncUsers.when(
        // ── LOADING ──────────────────────────────────────────────────────
        loading: () => const Center(
          child: CircularProgressIndicator(color: _purple),
        ),

        // ── ERROR ────────────────────────────────────────────────────────
        error: (err, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.wifi_off_rounded, color: Colors.red, size: 56),
                const SizedBox(height: 16),
                Text(
                  'Failed to load users.\n$err',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 14, color: Colors.red),
                ),
              ],
            ),
          ),
        ),

        // ── DATA ─────────────────────────────────────────────────────────
        data: (users) => ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          itemCount: users.length,
          itemBuilder: (context, index) => _UserCard(user: users[index]),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Private widget: one Card per user
// ─────────────────────────────────────────────────────────────────────────────
class _UserCard extends StatelessWidget {
  final UserModel user;
  const _UserCard({required this.user});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header: real avatar photo + name + username ────────────
            Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.deepPurple.shade100,
                  // Real photo from dummyjson; shows initial while loading
                  backgroundImage: NetworkImage(user.imageUrl),
                  onBackgroundImageError: (_, __) {},
                  child: null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '@${user.username}  •  ${user.jobTitle}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                // ID badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.deepPurple.shade50,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '#${user.id}',
                    style: const TextStyle(
                      color: Colors.deepPurple,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),

            const Divider(height: 24),

            // ── Info rows ───────────────────────────────────────────────
            _InfoRow(icon: Icons.email_outlined,       label: user.email),
            _InfoRow(icon: Icons.phone_outlined,       label: user.phone),
            _InfoRow(icon: Icons.business_outlined,    label: user.company),
            _InfoRow(icon: Icons.location_on_outlined, label: user.city),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Tiny helper: icon + label in one row
// ─────────────────────────────────────────────────────────────────────────────
class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  const _InfoRow({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.deepPurple),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 13),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
