import 'package:flutter/material.dart';
import 'package:html/parser.dart' as html_parser;
import 'package:html/dom.dart' as dom;

class HtmlTextView extends StatelessWidget {
  final String htmlString;

  const HtmlTextView({
    super.key,
    required this.htmlString,
  });

  @override
  Widget build(BuildContext context) {
    final document = html_parser.parse(htmlString);

    List<dom.Element> rows =
    document.getElementsByTagName("tr");

    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border.all(
          color: Colors.grey.shade400,
        ),
        borderRadius: BorderRadius.circular(12),
      ),

      child: Column(
        children: rows.map((row) {
          List<dom.Element> cols =
          row.getElementsByTagName("td");

          if (cols.length < 2) {
            return const SizedBox();
          }

          String title = cols[0].text.trim();
          String value = cols[1].text.trim();

          return Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 8,
            ),
            child: Row(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [

                /// TITLE
                Expanded(
                  flex: 4,
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                /// VALUE
                Expanded(
                  flex: 6,
                  child: Text(
                    value,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );

    // return RichText(
    //   text: TextSpan(
    //     children: _parseHtml(htmlString),
    //     style: const TextStyle(
    //       fontSize: 14,
    //       color: Colors.black,
    //       height: 1.5,
    //     ),
    //   ),
    // );
  }

  List<TextSpan> _parseHtml(String html) {
    final document = html_parser.parse(html);

    List<TextSpan> spans = [];

    void parseNode(dom.Node node, {bool isBold = false}) {
      if (node is dom.Text) {
        spans.add(
          TextSpan(
            text: node.text,
            style: TextStyle(
              fontWeight:
              isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        );
      }

      if (node is dom.Element) {
        bool bold = node.localName == "b" || node.localName == "strong" || isBold;

        if (node.localName == "tr") {
          spans.add(const TextSpan(text: "\n"));
        }

        if (node.localName == "td") {
          spans.add(const TextSpan(text: "   "));
        }

        if (node.localName == "li") {
          spans.add(const TextSpan(text: "\n• "));
        }

        for (var child in node.nodes) {
          parseNode(child, isBold: bold);
        }
      }
    }

    for (var node in document.body!.nodes) {
      parseNode(node);
    }

    return spans;
  }
}