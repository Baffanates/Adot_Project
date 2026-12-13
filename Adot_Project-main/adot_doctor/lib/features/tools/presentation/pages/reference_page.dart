import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class ReferencePage extends StatefulWidget {
  ReferencePage({super.key, required this.url});

  String url;

  @override
  State<ReferencePage> createState() => _ReferencePageState();
}

class _ReferencePageState extends State<ReferencePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Padding(
      padding: const EdgeInsets.only(top: 30.0),
      child: SfPdfViewer.network(
        widget.url,
      ),
    ));
  }
}
