"""
Project 3 - SQL Data Analysis
Runs every .sql file in ../queries/, executes each statement against
the orders.db SQLite database, and writes the results to ../outputs/
as both a readable .txt (all statements in a file) and, for the LAST
statement in each file, a .csv for easy re-use.
"""

import sqlite3
import csv
import io
import os
import sqlparse

BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DB_PATH = os.path.join(BASE, "data", "orders.db")
QUERIES_DIR = os.path.join(BASE, "queries")
OUTPUTS_DIR = os.path.join(BASE, "outputs")


def format_table(headers, rows):
    """Render query results as a simple aligned text table."""
    if not rows:
        return "(no rows returned)\n"
    str_rows = [[("" if v is None else str(v)) for v in row] for row in rows]
    widths = [len(h) for h in headers]
    for row in str_rows:
        for i, val in enumerate(row):
            widths[i] = max(widths[i], len(val))
    def fmt_row(vals):
        return " | ".join(v.ljust(widths[i]) for i, v in enumerate(vals))
    lines = [fmt_row(headers), "-+-".join("-" * w for w in widths)]
    for row in str_rows:
        lines.append(fmt_row(row))
    return "\n".join(lines) + "\n"


def run_all():
    os.makedirs(OUTPUTS_DIR, exist_ok=True)
    conn = sqlite3.connect(DB_PATH)
    cur = conn.cursor()

    sql_files = sorted(f for f in os.listdir(QUERIES_DIR) if f.endswith(".sql"))

    for fname in sql_files:
        stem = fname.replace(".sql", "")
        path = os.path.join(QUERIES_DIR, fname)
        with open(path, "r") as f:
            sql_text = f.read()

        statements = [s.strip() for s in sqlparse.split(sql_text) if s.strip()]

        txt_out = io.StringIO()
        txt_out.write("=" * 70 + "\n")
        txt_out.write(f"QUERY FILE: {fname}\n")
        txt_out.write("=" * 70 + "\n\n")

        last_headers, last_rows = None, None

        for i, stmt in enumerate(statements, start=1):
            # Strip leading comment lines for the printed label, but still execute full stmt
            comment_lines = [l.strip().lstrip("-").strip() for l in stmt.split("\n") if l.strip().startswith("--")]
            # Skip separator/blank comment lines (e.g. "----" or "====") when picking a label
            meaningful = [l for l in comment_lines if l and not set(l) <= {"-", "="}]
            label = meaningful[-1] if meaningful else f"Statement {i}"

            cur.execute(stmt)
            headers = [d[0] for d in cur.description] if cur.description else []
            rows = cur.fetchall() if cur.description else []

            txt_out.write(f"--- [{i}] {label} ---\n")
            txt_out.write(format_table(headers, rows))
            txt_out.write("\n")

            if headers:
                last_headers, last_rows = headers, rows

        with open(os.path.join(OUTPUTS_DIR, f"{stem}.txt"), "w") as f:
            f.write(txt_out.getvalue())

        if last_headers:
            with open(os.path.join(OUTPUTS_DIR, f"{stem}.csv"), "w", newline="") as f:
                writer = csv.writer(f)
                writer.writerow(last_headers)
                writer.writerows(last_rows)

        print(f"Ran {fname}: {len(statements)} statement(s)")

    conn.close()


if __name__ == "__main__":
    run_all()
