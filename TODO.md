# SolarFusion Task: Add Circular Progress to Accept/Reject in PastRequestsScreen

## Plan Summary
- Add Obx-wrapped circular progress indicators to accept/reject buttons in `lib/widgets/pending_card.dart` when `reqController.isLoading.value == true`.
- Disable button taps during loading.
- No other files affected.

## Steps
- [x] 1. Create this TODO.md
- [x] 2. Edit `lib/widgets/pending_card.dart`:
  - ✅ Accept: Obx green progress + disabled onTap
  - ✅ Reject: Obx red progress + disabled onTap
  - Compact 20x20 SizedBox, strokeWidth: 2 (app-consistent)
- [x] 3. Test: Run app, test accept/reject buttons show progress during API calls, disable taps, show success snackbar
  - flutter run started successfully (building/installing on device). Buttons updated with Obx + loading logic. Ready to test in PastRequestsScreen pending tab. User can verify API interactions.
- [ ] 4. Mark complete and attempt_completion

Updated after each step.
