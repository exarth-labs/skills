#!/usr/bin/env bash
set -euo pipefail
cat > pubspec.yaml <<'EOF'
name: notes
environment:
  sdk: ^3.5.0
dependencies:
  flutter:
    sdk: flutter
EOF
mkdir -p lib
cat > lib/api.dart <<'EOF'
class Api {
  Future<void> saveNote(String text) async {}
}

final api = Api();
EOF
mkdir -p lib
cat > lib/note_screen.dart <<'EOF'
import 'package:flutter/material.dart';

import 'api.dart';

class NoteScreen extends StatefulWidget {
  const NoteScreen({super.key});

  @override
  State<NoteScreen> createState() => _NoteScreenState();
}

class _NoteScreenState extends State<NoteScreen> {
  final _text = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Note')),
      body: TextField(controller: _text),
    );
  }
}
EOF
