#!/usr/bin/env python3
"""Summarize an exported local timing report. No device or network access."""
import argparse
import json
from pathlib import Path


def summarize(report):
    if report.get('version') != 1 or report.get('enabled') is not True:
        raise ValueError('not_an_enabled_v1_report')
    events = report['events']
    if not isinstance(events, list) or len(events) > 4096:
        raise ValueError('invalid_event_count')
    allowed = {'us', 'kind', 'stage', 'trace', 'span', 'parent',
               'operation', 'succeeded', 'syncActive'}
    for event in events:
        if not isinstance(event, dict) or set(event) - allowed:
            raise ValueError('unexpected_event_fields')
        if type(event.get('us')) is not int or event['us'] < 0:
            raise ValueError('invalid_timestamp')
    starts = {e['span']: e for e in events if e['kind'] == 'begin'}
    ends = {e['span']: e for e in events if e['kind'] == 'end'}
    traces = []
    for tap in (e for e in events if e['kind'] == 'tap'):
        trace = tap['trace']
        frame = next((e for e in events if e['kind'] == 'frame' and e['trace'] == trace), None)
        cutoff = frame['us'] if frame else events[-1]['us']
        stages = []
        for span, start in starts.items():
            if start['trace'] != trace or start['us'] > cutoff:
                continue
            end = ends.get(span)
            stages.append({
                'span': span, 'parent': start['parent'], 'stage': start['stage'],
                'operation': start.get('operation'),
                'startMs': round((start['us'] - tap['us']) / 1000, 3),
                'durationMs': round((end['us'] - start['us']) / 1000, 3) if end else None,
                'endedByFrame': end is not None and end['us'] <= cutoff,
                'succeeded': end.get('succeeded') if end else None,
            })
        background = sum(
            1 for span, start in starts.items()
            if start['stage'] == 'httpAttempt' and start['trace'] != trace
            and start['us'] <= cutoff
            and ends.get(span, {'us': cutoff})['us'] >= tap['us']
        )
        traces.append({
            'trace': trace,
            'tapToTaskFlutterFrameMs': round((frame['us'] - tap['us']) / 1000, 3) if frame else None,
            'syncActiveAtTap': tap['syncActive'],
            'syncActiveAtTaskFrame': frame['syncActive'] if frame else None,
            'otherHttpAttemptsOverlappingWindow': background,
            'stages': stages,
        })
    return {
        'version': 1, 'droppedEvents': report['droppedEvents'], 'traces': traces,
        'limits': 'Nested spans overlap; do not sum their durations. open ends on dialog close. '
                  'Use taskFrame for opening latency. HTTP spans include transfer and JSON decoding, '
                  'not server CPU alone. Missing frame or dropped events is incomplete evidence.',
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('report', type=Path)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    if args.report.stat().st_size > 2 * 1024 * 1024:
        raise ValueError('report_too_large')
    result = summarize(json.loads(args.report.read_text()))
    with args.output.open('x') as handle:
        json.dump(result, handle, indent=2)
        handle.write('\n')
    print(f"Summarized {len(result['traces'])} openings; dropped={result['droppedEvents']}")


if __name__ == '__main__':
    main()
