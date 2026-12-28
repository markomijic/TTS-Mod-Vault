"""Regression checks for the recorded desktop matrix and its validator."""
import io
import json
import unittest
from contextlib import redirect_stdout
from pathlib import Path

from desktop_summary import stats, summarize


class DesktopSummaryTest(unittest.TestCase):
    def setUp(self):
        path = Path(__file__).with_name("desktop.jsonl")
        self.rows = [json.loads(line) for line in path.read_text().splitlines()]

    def check_matrix(self):
        with redirect_stdout(io.StringIO()):
            summarize(iter(self.rows))

    def test_complete_run(self):
        self.check_matrix()
        self.assertEqual(stats([1000, 2000, 3000, 4000]), "2.500/4.000")

    def test_grid_costs(self):
        path = Path(__file__).with_name("grid-costs.jsonl")
        self.rows = [json.loads(line) for line in path.read_text().splitlines()]
        self.check_matrix()
        headers = [row for row in self.rows if "scenario" in row]
        self.assertEqual(len(headers), 6)
        headers[1]["width"] += 1
        with self.assertRaisesRegex(ValueError, "Display changed"):
            self.check_matrix()
        headers[1]["width"] -= 1
        headers[-1]["scenario"][-1] = "noCheck"
        with self.assertRaises(ValueError):
            self.check_matrix()

    def test_wrong_result_count(self):
        next(row for row in self.rows if row.get("query"))["count"] = 0
        with self.assertRaises(ValueError):
            self.check_matrix()

    def test_missing_scroll_frames(self):
        next(row for row in self.rows if "frames" in row)["frames"] = []
        with self.assertRaises(ValueError):
            self.check_matrix()


if __name__ == "__main__":
    unittest.main()
