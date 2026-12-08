#!/usr/bin/env python3
"""Names the Android app tests that failed, from Gradle's XML reports.

Usage: android_test_failures.py <results-dir>

Patrol's own summary can leave out a test that ended without logging, such as
a crash. Prints test names and the first lines of each failure only, so that
logs and screen dumps stay out of CI output (SECURITY-03).
"""

import pathlib
import sys
import xml.etree.ElementTree as ET

reports = list(pathlib.Path(sys.argv[1]).rglob("*.xml"))
if not reports:
    print("No test reports found.")
for report in reports:
    for case in ET.parse(report).getroot().iter("testcase"):
        for problem in [*case.findall("failure"), *case.findall("error")]:
            print(f"FAILED {case.get('classname')}#{case.get('name')}")
            for line in (problem.text or "").strip().splitlines()[:5]:
                print(f"    {line[:200]}")
