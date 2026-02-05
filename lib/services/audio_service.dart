import 'package:speech_to_text/speech_to_text.dart';

class AudioService {
  final SpeechToText _speechToText = SpeechToText();
  bool _isListening = false;
  final Function(String) onResult;

  AudioService({required this.onResult});

  Future<bool> initialize() async {
    return await _speechToText.initialize(
      onError: (val) => print('onError: $val'),
      onStatus: (val) => print('onStatus: $val'),
    );
  }

  void startListening() async {
    if (_isListening) return;
    
    bool available = await _speechToText.initialize();
    if (available) {
      _isListening = true;
      _speechToText.listen(
        onResult: (result) {
          if (result.finalResult) {
            onResult(result.recognizedWords);
            // Restart listening logic would go here for continuous mode, 
            // but for battery safety we might just take one command.
            // For true continuous, we'd need to restart listen loop.
             startListening(); // Simple loop for now
          }
        },
        listenFor: const Duration(seconds: 15),
        pauseFor: const Duration(seconds: 3),
        partialResults: true,
        cancelOnError: false,
        listenMode: ListenMode.dictation,
      );
    }
  }

  void stopListening() {
    _speechToText.stop();
    _isListening = false;
  }
}
