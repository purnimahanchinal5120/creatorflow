import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/creator_notifier.dart';
import '../widgets/creator_card.dart';

class CreatorListScreen
    extends ConsumerStatefulWidget {
  const CreatorListScreen({
    super.key,
  });

  @override
  ConsumerState<CreatorListScreen>
  createState() =>
      _CreatorListScreenState();
}

class _CreatorListScreenState
    extends ConsumerState<CreatorListScreen> {
  String selectedCategory = "All";
  late ScrollController controller;

  @override
  void initState() {
    super.initState();

    controller = ScrollController();

    controller.addListener(() {

      if (controller.position.pixels >=
          controller.position.maxScrollExtent -
              200) {

        ref
            .read(
          creatorProvider.notifier,
        )
            .loadMoreCreators();
      }
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final state =
    ref.watch(creatorProvider);

    final filteredCreators = selectedCategory == "All"
        ? state.creators
        : state.creators
        .where(
          (e) => e.category == selectedCategory,
    )
        .toList();

    final notifier =
    ref.read(
      creatorProvider.notifier,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Creators',
        ),
      ),

      body: Column(
        children: [

          Padding(
            padding:
            const EdgeInsets.all(16),

            child: TextField(
              decoration:
              const InputDecoration(
                hintText:
                'Search creators',
                prefixIcon:
                Icon(Icons.search),
                border:
                OutlineInputBorder(),
              ),

              onChanged:
              notifier.searchCreators,
            ),
          ),

          SizedBox(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding:
              const EdgeInsets.symmetric(
                horizontal: 16,
              ),
              children: [

                _buildFilterChip("All"),

                _buildFilterChip("Tech"),

                _buildFilterChip("Fashion"),

                _buildFilterChip("Gaming"),

                _buildFilterChip("Fitness"),

                _buildFilterChip("Travel"),
              ],
            ),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: RefreshIndicator(

              onRefresh: () async {
                await notifier
                    .loadCreators();
              },

              child: Builder(
                builder: (_) {

                  if (state.isLoading &&
                      state.creators
                          .isEmpty) {

                    return const Center(
                      child:
                      CircularProgressIndicator(),
                    );
                  }

                  if (state.hasError) {

                    return const Center(
                      child: Text(
                        'Something went wrong',
                      ),
                    );
                  }

                  if (state.creators.isEmpty) {

                    return const Center(
                      child:
                      Text('No creators found'),
                    );
                  }

                  return ListView.builder(
                    controller:
                    controller,

                    itemCount:
                    filteredCreators.length +
                        (state.isLoadingMore
                            ? 1
                            : 0),

                    itemBuilder:
                        (_, index) {

                      if (index ==
                          state.creators.length) {

                        return const Padding(
                          padding:
                          EdgeInsets.all(
                              16),
                          child: Center(
                            child:
                            CircularProgressIndicator(),
                          ),
                        );
                      }

                      return CreatorCard(
                        creator:
                        filteredCreators[index],
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildFilterChip(
      String category,
      ) {
    return Padding(
      padding:
      const EdgeInsets.only(
        right: 8,
      ),
      child: ChoiceChip(
        label: Text(category),

        selected:
        selectedCategory ==
            category,

        selectedColor:
        Colors.deepPurple,

        labelStyle: TextStyle(
          color:
          selectedCategory ==
              category
              ? Colors.white
              : Colors.black,
        ),

        onSelected: (_) {
          setState(() {
            selectedCategory =
                category;
          });
        },
      ),
    );
  }
}