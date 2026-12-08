// Runs each Dart test in patrol_test/ as one UI test (Unit 14).
@import XCTest;
@import patrol;
@import ObjectiveC.runtime;

PATROL_INTEGRATION_TEST_IOS_RUNNER(RunnerUITests)
#if __has_include("PatrolGeneratedTests.inc")
#include "PatrolGeneratedTests.inc"
#endif
