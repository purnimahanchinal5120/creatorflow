import 'package:flutter/material.dart';
import 'package:webworks/features/creators/presentation/screens/project_summary_screen.dart';

import '../../domain/entities/creator_entity.dart';
import '../../../project/presentation/screens/project_summary_screen.dart';

class BookCreatorScreen extends StatefulWidget {
  final CreatorEntity creator;

  const BookCreatorScreen({
    super.key,
    required this.creator,
  });

  @override
  State<BookCreatorScreen> createState() =>
      _BookCreatorScreenState();
}

class _BookCreatorScreenState
    extends State<BookCreatorScreen> {

  final campaignController =
  TextEditingController();

  final brandController =
  TextEditingController();

  final budgetController =
  TextEditingController();

  String selectedService =
      "Instagram Reel";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Book Creator"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.deepPurple.shade100,
                ),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundImage:
                    NetworkImage(widget.creator.imageUrl),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.creator.name,
                          style: const TextStyle(
                            fontWeight:
                            FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          widget.creator.category,
                          style: TextStyle(
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              "Campaign Information",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: campaignController,
              decoration: InputDecoration(
                prefixIcon:
                const Icon(Icons.campaign),
                labelText: "Campaign Name",
                border: OutlineInputBorder(
                  borderRadius:
                  BorderRadius.circular(14),
                ),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: brandController,
              decoration: InputDecoration(
                prefixIcon:
                const Icon(Icons.business),
                labelText: "Brand Name",
                border: OutlineInputBorder(
                  borderRadius:
                  BorderRadius.circular(14),
                ),
              ),
            ),

            const SizedBox(height: 16),

            DropdownButtonFormField(
              value: selectedService,
              decoration: InputDecoration(
                prefixIcon:
                const Icon(Icons.video_call),
                labelText: "Service Type",
                border: OutlineInputBorder(
                  borderRadius:
                  BorderRadius.circular(14),
                ),
              ),
              items: const [
                DropdownMenuItem(
                  value: "Instagram Reel",
                  child: Text("Instagram Reel"),
                ),
                DropdownMenuItem(
                  value: "YouTube Integration",
                  child: Text("YouTube Integration"),
                ),
                DropdownMenuItem(
                  value: "Story Promotion",
                  child: Text("Story Promotion"),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  selectedService = value!;
                });
              },
            ),

            const SizedBox(height: 16),

            TextField(
              controller: budgetController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                prefixIcon:
                const Icon(Icons.currency_rupee),
                labelText: "Budget",
                border: OutlineInputBorder(
                  borderRadius:
                  BorderRadius.circular(14),
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                  Colors.deepPurple,
                  foregroundColor: Colors.white,
                  shape:
                  RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(16),
                  ),
                ),
                onPressed: () {

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          ProjectSummaryScreen(
                            creator:
                            widget.creator,
                            campaignName:
                            campaignController
                                .text,
                            brandName:
                            brandController
                                .text,
                            service:
                            selectedService,
                            budget:
                            budgetController
                                .text,
                          ),
                    ),
                  );},
                child: const Text(
                  "Continue",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}