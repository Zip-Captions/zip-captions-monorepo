// Runs each Dart test in patrol_test/ as one UI test (Unit 14).
@import XCTest;
@import patrol;
@import ObjectiveC.runtime;

// Only the patrol CLI builds Patrol's test code (PATROL_ENABLED=1). Without
// it this target is empty, so Xcode's ordinary Test action still builds.
// PATROL_RUN comes from the target's build settings.
#if PATROL_RUN
PATROL_INTEGRATION_TEST_IOS_RUNNER(RunnerUITests)
#if __has_include("PatrolGeneratedTests.inc")
#include "PatrolGeneratedTests.inc"
#endif
#endif
