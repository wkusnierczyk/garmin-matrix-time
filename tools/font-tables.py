#!/usr/bin/env python3
"""Write, or check, the font size tables in docs/fonts.md from garmin-font-scaler.

  python3 tools/font-tables.py           # write the four tables
  python3 tools/font-tables.py --check   # report a table that differs, change nothing

The tables are generated output of garmin-font-scaler, which writes its tables only as a
whole file of its own (`--table FILE`). docs/fonts.md is a page with prose around the
tables, so this runs the scaler once per edition -- `garmin-font-scaler` for Lite and
`garmin-font-scaler --project-dir premium` for Premium, the ordinary runs, which also
regenerate the bitmaps -- with `--table` into a temporary file, and takes both tables
from it: "# Font sizes by element", which goes in place of the table under the edition's
"sizes by element" heading in docs/fonts.md, and "# Font sizes by resolution", which goes
in place of the table starting "| Resolution |" under its "sizes" heading. Nothing else on
the page changes. Run it from the repository root.

`--check` changes nothing at all: it runs the scaler on a temporary copy of the edition's
font configuration (<project>/resources/fonts, symlinks followed), so the bitmaps and
generated fonts.xml files in the tree are left alone, and only compares the tables.

`make check-fonts` checks the same tables without the scaler: it rebuilds them from the
configuration as the scaler writes them (tools/check-font-config.py).
"""
import os
import shutil
import subprocess
import sys
import tempfile

PAGE = 'docs/fonts.md'
# Per edition: the scaler's arguments, and for each of its sections, the heading in PAGE
# that holds that table and the first cell of the table's header.
EDITIONS = [
    ([], [("## Lite's sizes by element", '# Font sizes by element', 'Element'),
          ("## Lite's sizes", '# Font sizes by resolution', 'Resolution')]),
    (['--project-dir', 'premium'],
     [("## Premium's sizes by element", '# Font sizes by element', 'Element'),
      ("## Premium's sizes", '# Font sizes by resolution', 'Resolution')]),
]


def first_cell(line):
    return line.strip().strip('|').split('|')[0].strip()


def run_scaler(args, isolated):
    """The scaler's whole table file for one edition. `isolated` runs it on a temporary
    copy of the edition's font configuration, so nothing in the tree is written."""
    with tempfile.TemporaryDirectory() as tmp:
        out = os.path.join(tmp, 'fonts.md')
        if isolated:
            project = args[1] if args[:1] == ['--project-dir'] else '.'
            copy = os.path.join(tmp, 'project')
            shutil.copytree(os.path.join(project, 'resources', 'fonts'),
                            os.path.join(copy, 'resources', 'fonts'), symlinks=False)
            args = ['--project-dir', copy]
        subprocess.run(['garmin-font-scaler', *args, '--table', out], check=True,
                       stdout=sys.stderr)
        return open(out, encoding='utf-8').read()


def scaler_section(text, section):
    """The table under `section` ("# Font sizes by ...") in the scaler's file, as lines."""
    lines = text.split('\n')
    if section not in lines:
        sys.exit(f'font-tables: the scaler wrote no "{section}" section')
    head = lines.index(section)
    end_of_section = next((i for i in range(head + 1, len(lines)) if lines[i].startswith('# ')),
                          len(lines))
    start = next((i for i in range(head + 1, end_of_section) if lines[i].startswith('|')), None)
    if start is None:
        sys.exit(f'font-tables: the scaler\'s "{section}" section holds no table')
    end = start
    while end < end_of_section and lines[end].startswith('|'):
        end += 1
    return lines[start:end]


def table_span(lines, heading, header):
    """Where the generated table under `heading` is: (first line, one past the last)."""
    if lines.count(heading) != 1:
        sys.exit(f'font-tables: {PAGE} needs exactly one "{heading}" line')
    head = lines.index(heading)
    end_of_section = next((i for i in range(head + 1, len(lines)) if lines[i].startswith('## ')),
                          len(lines))
    starts = [i for i in range(head + 1, end_of_section)
              if lines[i].startswith('|') and not lines[i - 1].startswith('|')
              and first_cell(lines[i]) == header]
    if len(starts) != 1:
        sys.exit(f'font-tables: under "{heading}" in {PAGE}, expected one table whose header '
                 f'starts "{header}", found {len(starts)}')
    end = starts[0]
    while end < end_of_section and lines[end].startswith('|'):
        end += 1
    return starts[0], end


def main():
    check = sys.argv[1:] == ['--check']
    if sys.argv[1:] not in ([], ['--check']):
        sys.exit(__doc__)
    lines = open(PAGE, encoding='utf-8').read().split('\n')
    differs = []
    for args, tables in EDITIONS:
        text = run_scaler(args, isolated=check)
        for heading, section, header in tables:
            new = scaler_section(text, section)
            start, end = table_span(lines, heading, header)
            if lines[start:end] != new:
                differs.append(heading)
                lines[start:end] = new
    if check:
        for heading in differs:
            print(f'  FAIL  the table under "{heading}" in {PAGE} is not the scaler\'s')
        print('ALL CONSISTENT' if not differs else f'{len(differs)} PROBLEM(S)')
        sys.exit(1 if differs else 0)
    open(PAGE, 'w', encoding='utf-8').write('\n'.join(lines))
    print(f'{PAGE}: ' + ('rewrote ' + ', '.join(differs) if differs else 'all four tables unchanged'))


if __name__ == '__main__':
    main()
