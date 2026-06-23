import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/theme_provider.dart';
import '../../../creators/presentation/screens/creator_list_screen.dart';
import 'ongoing_projects_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(
      BuildContext context,
      WidgetRef ref,
      ) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Creator Hub",
        ),

        actions: [
          IconButton(
            icon: Icon(
              ref.watch(themeProvider) ==
                  ThemeMode.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            onPressed: () {
              ref
                  .read(
                themeProvider.notifier,
              )
                  .toggleTheme();
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            /// HEADER CARD
            Container(
              padding:
              const EdgeInsets.all(20),

              decoration: BoxDecoration(
                gradient:
                const LinearGradient(
                  colors: [
                    Color(0xFF6C63FF),
                    Color(0xFF8B5CF6),
                  ],
                ),
                borderRadius:
                BorderRadius.circular(
                    20),
              ),

              child: const Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  Text(
                    "Welcome Back 👋",
                    style: TextStyle(
                      color:
                      Colors.white,
                      fontSize: 16,
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    "Manage creators and track projects effortlessly.",
                    style: TextStyle(
                      color:
                      Colors.white,
                      fontSize: 20,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// STATS
            Row(
              children: [

                Expanded(
                  child: _statCard(
                    context,
                    "12",
                    "Projects",
                    Icons.work,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: _statCard(
                    context,
                    "2",
                    "Active",
                    Icons.pending_actions,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: _statCard(
                    context,
                    "10",
                    "Completed",
                    Icons.check_circle,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            /// BROWSE CREATORS BUTTON
            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton.icon(
                icon: const Icon(
                  Icons.groups,
                ),

                style:
                ElevatedButton.styleFrom(
                  backgroundColor:
                  Colors.deepPurple,
                  foregroundColor:
                  Colors.white,
                ),

                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                      const CreatorListScreen(),
                    ),
                  );
                },

                label: const Text(
                  "Browse Creators",
                ),
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Recent Projects",
              style: TextStyle(
                fontSize: 20,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Container(
              decoration: BoxDecoration(
                color: Theme.of(context)
                    .cardColor,

                borderRadius:
                BorderRadius.circular(
                    16),

                border: Border.all(
                  color:
                  Colors.deepPurple
                      .shade100,
                ),
              ),

              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor:
                  Colors.deepPurple
                      .shade50,
                  child: const Icon(
                    Icons.campaign,
                    color:
                    Colors.deepPurple,
                  ),
                ),

                title: const Text(
                  "Summer Campaign",
                ),

                subtitle: const Text(
                  "Script Approved",
                ),

                trailing: const Icon(
                  Icons.chevron_right,
                ),

                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                      const OngoingProjectsScreen(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard(
      BuildContext context,
      String value,
      String title,
      IconData icon,
      ) {
    return Container(
      padding:
      const EdgeInsets.symmetric(
        vertical: 18,
      ),

      decoration: BoxDecoration(
        color:
        Theme.of(context).cardColor,

        borderRadius:
        BorderRadius.circular(20),

        border: Border.all(
          color:
          Colors.deepPurple.shade100,
        ),
      ),

      child: Column(
        children: [

          Icon(
            icon,
            color: Colors.deepPurple,
          ),

          const SizedBox(height: 8),

          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            title,
            style: TextStyle(
              color:
              Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}