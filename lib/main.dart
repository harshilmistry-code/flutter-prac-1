import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kids Learning App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      home: const LearningHomePage(),
    );
  }
}

class LearningHomePage extends StatefulWidget {
  const LearningHomePage({super.key});

  @override
  State<LearningHomePage> createState() => _LearningHomePageState();
}

class _LearningHomePageState extends State<LearningHomePage> {
  bool showAlphabets = true;
  late FlutterTts flutterTts;

  // Generate alphabet list A-Z
  final List<String> alphabets = List.generate(26, (index) => 
      String.fromCharCode(65 + index));

  // Generate numbers list 1-10
  final List<String> numbers = List.generate(10, (index) => 
      (index + 1).toString());

  @override
  void initState() {
    super.initState();
    initTts();
  }

  void initTts() {
    flutterTts = FlutterTts();
    
    // Configure TTS settings for kids
    flutterTts.setSpeechRate(0.4); // Slower speech rate for kids
    flutterTts.setVolume(0.8);
    flutterTts.setPitch(1.2); // Slightly higher pitch for friendlier sound
    flutterTts.setLanguage("en-US");
  }

  Future<void> speak(String text) async {
    await flutterTts.stop(); // Stop any current speech
    await flutterTts.speak(text);
  }

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      appBar: AppBar(
        title: const Text(
          '📚 Kids Learning',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.orange.shade200,
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Toggle buttons
          Container(
            margin: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => setState(() => showAlphabets = true),
                    icon: const Icon(Icons.text_fields),
                    label: const Text('ABC', style: TextStyle(fontSize: 18)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: showAlphabets ? Colors.orange : Colors.grey.shade300,
                      foregroundColor: showAlphabets ? Colors.white : Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => setState(() => showAlphabets = false),
                    icon: const Icon(Icons.pin),
                    label: const Text('123', style: TextStyle(fontSize: 18)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: !showAlphabets ? Colors.orange : Colors.grey.shade300,
                      foregroundColor: !showAlphabets ? Colors.white : Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Content area
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1,
                ),
                itemCount: showAlphabets ? alphabets.length : numbers.length,
                itemBuilder: (context, index) {
                  final item = showAlphabets ? alphabets[index] : numbers[index];
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          spreadRadius: 1,
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () async {
                          // Speak the letter or number
                          if (showAlphabets) {
                            await speak(item); // Speak the letter
                          } else {
                            await speak(item); // Speak the number
                          }
                          
                          // Visual feedback
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.volume_up, color: Colors.white),
                                    const SizedBox(width: 8),
                                    Text(
                                      showAlphabets 
                                          ? '🔤 $item' 
                                          : '🔢 $item',
                                      style: const TextStyle(fontSize: 16),
                                    ),
                                  ],
                                ),
                                duration: const Duration(milliseconds: 1200),
                                backgroundColor: Colors.orange,
                              ),
                            );
                          }
                        },
                        child: Center(
                          child: Text(
                            item,
                            style: TextStyle(
                              fontSize: 48,
                              fontWeight: FontWeight.bold,
                              color: Colors.orange.shade700,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
