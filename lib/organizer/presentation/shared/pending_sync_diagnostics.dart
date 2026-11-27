import 'package:flutter/material.dart';

import '../../domain/pending_sync_diagnostic.dart';

class PendingSyncDetails extends StatefulWidget {
  const PendingSyncDetails({super.key, required this.load});

  final Future<List<PendingSyncDiagnostic>> Function() load;

  @override
  State<PendingSyncDetails> createState() => _PendingSyncDetailsState();
}

class _PendingSyncDetailsState extends State<PendingSyncDetails> {
  Future<List<PendingSyncDiagnostic>>? _snapshot;

  @override
  Widget build(BuildContext context) {
    final sl = Localizations.localeOf(context).languageCode == 'sl';
    return ExpansionTile(
      tilePadding: EdgeInsets.zero,
      expandedCrossAxisAlignment: CrossAxisAlignment.start,
      title: Text(sl ? 'Podrobnosti čakanja' : 'Pending request details'),
      onExpansionChanged: (open) => setState(() {
        _snapshot = open ? widget.load() : null;
      }),
      children: [
        if (_snapshot != null)
          FutureBuilder<List<PendingSyncDiagnostic>>(
            future: _snapshot,
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return const LinearProgressIndicator();
              }
              if (snapshot.hasError) {
                return Text(
                  sl
                      ? 'Podrobnosti trenutno niso na voljo.'
                      : 'Request details are currently unavailable.',
                );
              }
              final rows = snapshot.data!;
              if (rows.isEmpty) {
                return Text(
                  sl
                      ? 'Ob pregledu ni bilo več čakajočih zahtev.'
                      : 'No requests were pending when checked.',
                );
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    sl
                        ? 'Ob odprtju je prikazanih do 10 zahtev vsake vrste.'
                        : 'Shows up to 10 requests of each type at the time of opening.',
                  ),
                  for (final row in rows)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: SelectableText(_description(row, sl)),
                    ),
                ],
              );
            },
          ),
      ],
    );
  }

  String _description(PendingSyncDiagnostic row, bool sl) {
    if (row.operation == null) {
      if (row.waitingForSource) {
        return sl
            ? 'Povezano plačilo čaka na objavo izvornega zapisa.'
            : 'Linked payment is waiting for its source record to be published.';
      }
      return sl
          ? 'Povezano plačilo čaka na uskladitev.'
          : 'Linked payment is pending sync.';
    }
    final event = row.lastEvent;
    return [
      sl
          ? 'Čaka podpisana zahteva ${row.operation}.'
          : 'Signed request ${row.operation} is pending.',
      if (event == null)
        sl
            ? 'Dnevnik te zahteve še nima zabeleženega poskusa.'
            : 'The request log has no recorded attempt.'
      else
        sl
            ? 'Zadnji zabeleženi dogodek: $event.'
            : 'Last recorded event: $event.',
      if (row.previousReason != null)
        sl
            ? 'Takratni razlog: ${row.previousReason}.'
            : 'Reason at that time: ${row.previousReason}.',
      if (row.operation == 'crypto2.records.batch' || row.hasRecordClaims)
        sl
            ? 'Rezervirane revizije zapisov: ${row.hasRecordClaims ? "da" : "ne"}.'
            : 'Record revision claims: ${row.hasRecordClaims ? "present" : "absent"}.',
    ].join('\n');
  }
}
