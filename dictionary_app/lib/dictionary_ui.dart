import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class DictionaryScreen extends StatefulWidget {
  @override
  _DictionaryScreenState createState() => _DictionaryScreenState();
}

class _DictionaryScreenState extends State<DictionaryScreen> {
  final TextEditingController controller = TextEditingController();

  String word = "";
  String partOfSpeech = "";
  String definition = "";
  String example = "";
  bool isLoading = false;
  String? errorMessage;

  void _searchWord() async {
    final searchWord = controller.text.trim();
    if (searchWord.isEmpty) return;

    setState(() {
      isLoading = true;
      errorMessage = null;
      word = partOfSpeech = definition = example = "";
    });

    Uri url = Uri.parse(
        "https://api.dictionaryapi.dev/api/v2/entries/en/$searchWord");
    try {
      http.Response response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        final meanings = data[0]['meanings'];
        final firstMeaning = meanings[0];
        final definitions = firstMeaning['definitions'];
        final firstDefinition = definitions[0];

        setState(() {
          isLoading = false;
          word = data[0]['word'];
          partOfSpeech = firstMeaning['partOfSpeech'];
          definition = firstDefinition['definition'];
          example = firstDefinition['example'] ?? 'No example provided.';
        });
      } else {
        setState(() {
          isLoading = false;
          errorMessage = 'Word not found. Try another one.';
        });
      }
    } catch (e) {
      setState(() {
        isLoading = false;
        errorMessage = 'Error fetching data. Check your connection.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('📖 Dictionary App')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Search Bar
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: 'Enter a word',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            // Search Button
            ElevatedButton(
              onPressed: _searchWord,
              child: const Text('Search'),
            ),
            const SizedBox(height: 20),

            // Loading
            if (isLoading) const CircularProgressIndicator(),

            // Error
            if (errorMessage != null)
              Text(
                errorMessage!,
                style: const TextStyle(color: Colors.red),
              ),

            // Result Display
            if (!isLoading && word.isNotEmpty)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Word: $word", style: const TextStyle(fontSize: 18)),
                    const SizedBox(height: 8),
                    Text("Part of Speech: $partOfSpeech"),
                    const SizedBox(height: 8),
                    Text("Definition: $definition"),
                    const SizedBox(height: 8),
                    Text("Example: $example"),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
