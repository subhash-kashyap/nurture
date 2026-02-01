import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/questionnaire.dart';
import 'partner_invite_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  Questionnaire? _questionnaire;
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _loadQuestions();
  }

  Future<void> _loadQuestions() async {
    final String response = await rootBundle.loadString(
      'assets/data/questions.json',
    );
    final data = await json.decode(response);
    setState(() {
      _questionnaire = Questionnaire.fromJson(data);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_questionnaire == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final allQuestions = _questionnaire!.sections
        .expand((s) => s.questions)
        .toList();
    final totalPages = (allQuestions.length / 2).ceil();

    return Scaffold(
      backgroundColor: const Color(0xFFFBFDFF),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: (_currentPage + 1) / totalPages,
                  backgroundColor: const Color(0xFFF0F0F0),
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    Color(0xFFE6E6FA),
                  ),
                  minHeight: 8,
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (idx) => setState(() => _currentPage = idx),
                itemCount: totalPages,
                itemBuilder: (context, pageIdx) {
                  final start = pageIdx * 2;
                  final end = (start + 2 < allQuestions.length)
                      ? start + 2
                      : allQuestions.length;
                  final displayQuestions = allQuestions.sublist(start, end);

                  return SingleChildScrollView(
                    padding: const EdgeInsets.all(32.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 24),
                        ...displayQuestions
                            .map(
                              (q) => Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    q.text,
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  if (q.type == 'choice')
                                    Wrap(
                                      spacing: 10,
                                      runSpacing: 10,
                                      children: q.options!
                                          .map(
                                            (opt) => ChoiceChip(
                                              label: Text(opt),
                                              selected: false,
                                              onSelected: (val) {},
                                              backgroundColor: Colors.white,
                                              selectedColor: const Color(
                                                0xFFE6E6FA,
                                              ),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                              ),
                                            ),
                                          )
                                          .toList(),
                                    )
                                  else
                                    TextField(
                                      decoration: InputDecoration(
                                        hintText: "Type here...",
                                        filled: true,
                                        fillColor: Colors.white,
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                          borderSide: const BorderSide(
                                            color: Color(0xFFF0F0F0),
                                          ),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                          borderSide: const BorderSide(
                                            color: Color(0xFFF0F0F0),
                                          ),
                                        ),
                                      ),
                                    ),
                                  const SizedBox(height: 48),
                                ],
                              ),
                            )
                            .toList(),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(32.0),
              child: ElevatedButton(
                onPressed: () {
                  if (_currentPage < totalPages - 1) {
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeInOutCubic,
                    );
                  } else {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (_) => const PartnerInviteScreen(),
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF0FFF0), // Mint
                  foregroundColor: Colors.black87,
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  _currentPage < totalPages - 1 ? "Next" : "Finish",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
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
