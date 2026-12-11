// Single entry point for the desktop suite (Unit 14, Tier A): one build and
// one app process per run. Files under flows/ are not run on their own.
//
//   flutter test integration_test/app_test.dart -d macos
import 'package:integration_test/integration_test.dart';

import 'flows/browser_source.dart';
import 'flows/captioning.dart';
import 'flows/go_live.dart';
import 'flows/local_engine.dart';
import 'flows/navigation.dart';
import 'flows/obs.dart';
import 'flows/settings.dart';
import 'flows/windows.dart';
import 'support/frame_keeper.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  keepFramesComing();

  navigationFlows();
  captioningFlows();
  goLiveFlows();
  localEngineFlows();
  settingsFlows();
  browserSourceFlows();
  obsFlows();
  windowFlows();
}
