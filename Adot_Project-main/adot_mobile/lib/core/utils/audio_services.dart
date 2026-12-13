// import 'package:record/record.dart';
// import 'package:just_audio/just_audio.dart';

// class AudioService {
//   final record = AudioRecorder();

//   final _audioPlayer = AudioPlayer();
//   String? _filePath;
//   bool _isRecording = false;
//   bool _isPlaying = false;

//   Future<void> startRecording() async {
//     if (await record.hasPermission()) {
//       // Start recording to file
//       await record.start(const RecordConfig(), path: 'aFullPath/myFile.m4a');
//       // ... or to stream
//       final _filePath = await record
//           .startStream(const RecordConfig(encoder: AudioEncoder.pcm16bits));
//     }
//     _isRecording = true;
//   }

//   Future<void> stopRecording() async {
//     if (_isRecording) {
//       _filePath = await record.stop();
//       _isRecording = false;
//     }
//   }

//   bool get isRecording => _isRecording;

//   bool get isPlaying => _isPlaying;

//   String get currentFilePath => _filePath!;

//   Future<void> dispose() async {
//     await _audioPlayer.dispose();
//   }
// }
