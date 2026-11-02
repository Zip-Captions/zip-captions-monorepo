# NFR Requirements Clarification Questions: Unit 11, Internal Alpha Distribution

**Raised**: 2026-10-31, after the answers to `internal-alpha-distribution-nfr-requirements-plan.md`. Three answers leave a choice open. Everything else is recorded as answered.

## What the answers settled, and what follows from them

- **Q1 A:** new listings for `app.zipcaptions.captions`. Whether V2 replaces the V1 PWA listings goes to the Backlog for the public release.
- **Q2, none exist:** the bundle ID, the App Store Connect record, the Play Console app and the upload keystore are all still to be created. The release lane can be designed and built now. The first upload waits for them. Infrastructure Design will include a setup checklist of the steps you do yourself, which never needs a key or password in the repository or a prompt.
- **Q5 B:** both uploads by hand. This would publish a signed `.ipa` as a public workflow artifact, which Apple's Developer Program License Agreement doesn't allow (Clarification 1). The iOS half is reopened there.
- **Q10 A:** the policy is https://www.zipsolutions.org/privacy and the terms are https://zipcaptions.app/terms. I read the policy on 2026-10-31. It names Zip Captions and its mobile app and mentions microphone access, so it serves the store fields for Alpha 1. Some statements describe V1 rather than V2. These go to the release privacy gate, not Alpha 1:
  - "Live transcripts ... live exclusively in your local browser storage" (V2 keeps them in the app's local storage);
  - mobile device access "for troubleshooting, and for our internal analytics" (V2 has no analytics);
  - third parties using tracking technologies "for analytics and advertising", which contradicts the page's own "Zero Behavioral Trackers or Ad Tech";
  - social logins through Facebook or X;
  - nothing on speech recognition by Apple or Google, which is what V2 uses on the phone.
- **Q11 A, plus your directive** "we must ensure that our build process follows the requirements of each target platform": recorded as a binding NFR. Every step of the release lane is checked against that platform's current documentation (Apple, Google Play, Flutter, GitHub) at Infrastructure Design and at Code Generation, and the source is cited in the design.
- **Q15 A:** no obfuscation, because the source is public anyway (FOSS). R8 stays on, so the gate session runs on the store-installed build.

---

Please fill in the letter after each `[Answer]:` tag. My recommendation is marked on each question.

## Clarification 1 (Q5 B: the signed builds as workflow artifacts on a public repository)
With manual uploads, CI hands you the signed `.ipa` and `.aab` as workflow artifacts. You asked whether that is a security problem or a breach of the store terms. Checked 2026-10-31:

**Who can download them.** "People who are signed into GitHub and have read access to a repository can download workflow artifacts" (docs.github.com, "Downloading workflow artifacts"). On a public repository, that is anyone with a GitHub account. The default retention is 90 days. `actions/upload-artifact` (already used by CI) takes `retention-days` from 1 to 90, and only users with write access can delete an artifact.

**Apple: a breach of the Developer Program License Agreement.** Section 7 allows iOS apps to be distributed through the App Store, Ad Hoc distribution to Registered Devices, TestFlight, and Custom App Distribution. Section 7.6, "No Other Distribution Authorized", says: "In the absence of a separate agreement with Apple, You agree not to distribute Your Application for iOS, iPadOS, tvOS, visionOS, or watchOS to third parties via other distribution methods or to enable or permit others to do so." A signed `.ipa` that anyone can download, for any length of time, is a distribution method outside those channels, so publishing it breaches the agreement. Short retention doesn't cure that. **The `.ipa` must not be a public artifact.**

**Google Play: no breach found.** The Developer Distribution Agreement (effective 2025-09-15) has no clause against making your own app available outside Play. Section 4.5 only bars using Play to distribute an app store. Section 4.3 requires you to keep developer credentials confidential; the `.aab` carries the upload certificate and signature, not the upload key.

**Security: no key exposure in either file**, provided the lane uploads only the build output.
- An `.ipa` carries its embedded provisioning profile: team ID, bundle ID and the certificate's public part.
- An `.aab` carries the upload certificate.
- None of this is secret. The private keys, passwords, `key.properties`, the `.p12` and the keystore stay in `$RUNNER_TEMP` and the temporary keychain, and never go into an artifact. A lane check should enforce that the artifact holds only the one build file.
- The remaining Android concern is policy rather than security: for the retention period, anyone can download signed alpha builds, outside "internal testers only".

A) **iOS:** CI uploads the `.ipa` to App Store Connect itself, so no `.ipa` artifact is ever created (Q5 A, for iOS only). It uses `xcrun altool` with an App Store Connect team API key (App Manager role); the `.p8`, the key ID and the issuer ID are `alpha` Environment secrets. That brings back prerequisite (e): the Account Holder requests API access, and Apple approves it case by case. **Android:** the `.aab` stays a manual upload. Its artifact has `retention-days: 1`, you delete it after uploading, and a lane check fails the run if the artifact contains anything but the `.aab`. (Recommended)
B) **iOS:** you build, sign and upload from your Mac with Xcode, and CI does no iOS signing for Alpha 1 (this reverses Q4 A). **Android:** as in A.
C) Both builds upload from CI. Android would need a Play upload step, which means a new dependency (Q5 C) and a Play Developer API service account.
D) Other (please describe after [Answer]: tag below)

[Answer]: D. James Petersen, 2026-10-31: "I want the signed artifact handling to be consistent, so let's treat the android package as private as well, and use the ci upload approach for both, if possible."
- **Feasibility, checked 2026-10-31:**
  - iOS: `xcrun altool --upload-app` with an App Store Connect API key (docs.flutter.dev/deployment/ios). Uploading builds needs the **Developer** role or higher ("Upload builds").
  - Android: the Play Developer API's `edits.bundles.upload` (developers.google.com/android-publisher) is plain REST, so `curl` is enough and no new dependency is needed. Authentication is a service account invited in Play Console.
  - **The one constraint:** "You can only use this API to make changes to an _existing_ app (that has at least one APK uploaded); thus, you will have to upload at least one APK through the Play Console before you can use this API" (Edits overview). The first Android bundle is therefore uploaded by hand, once, without becoming an artifact (see `nfr-requirements.md`, NFR-U11-REL-03).

## Clarification 2 (Q10 A: the in-app links)
You gave both the privacy policy and the terms URL. Q10 A adds only a "Privacy policy" link in `zip_captions` Settings.

A) Add both links in Settings, "Privacy policy" and "Terms of use", each an `app_en.arb` string with a `ZcStrings` getter, opening in the system browser. (Recommended)
B) The privacy policy link only. The terms go in the store listing text where a store asks.
C) Other (please describe after [Answer]: tag below)

[Answer]: B. James Petersen, 2026-10-31: "If we do not need a terms URL, let's keep just the privacy policy there." Neither store requires one. Apple: "If you don't provide a custom EULA, the standard EULA is applied to your app" ("Provide a custom license agreement"). Play: the App content declarations ask for a privacy policy but not terms ("Prepare your app for review").

## Clarification 3 (Q14 A without an iPhone yet: when Unit 11 closes)
The Alpha 1 gate needs a TestFlight install and a completed session on an iPhone, and the device isn't available yet.

A) Unit 11 builds the release lane, uploads to both tracks once the prerequisites exist, and passes the Android gate on the Pixel 6 from Play Internal Testing. Its PR then merges with the iOS gate session recorded as **pending**, not passed. Alpha 1 is declared only when the iOS session passes on the TestFlight build. G1 stays open until then, and the iOS run is tracked in `aidlc-state.md`, not as an open branch. (Recommended)
B) Unit 11 stays open, with no merge, until the iOS session has passed.
C) Other (please describe after [Answer]: tag below)

Also: will you be the iPhone tester yourself once you have the device?

[Answer]: A, with the iOS work last. James Petersen, 2026-10-31: "proceed with the unit 11 android work, and let's defer the ios work for the end of the unit. if i haven't obtained a device by then, we can record the ios session as pending. I intend to be a tester on an iphone, yes."
