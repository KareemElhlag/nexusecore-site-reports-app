// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Site Reports';

  @override
  String get brand => 'NEXUSECORE';

  @override
  String get loginTitle => 'Engineer sign-in';

  @override
  String get loginIntro =>
      'Write a site report and keep it when the connection drops.';

  @override
  String get username => 'Username';

  @override
  String get password => 'Password';

  @override
  String get signIn => 'Sign in';

  @override
  String get signOut => 'Sign out';

  @override
  String get language => 'العربية';

  @override
  String get homeTitle => 'My reports';

  @override
  String get homeIntro => 'Track daily site reports from draft to approval.';

  @override
  String get newReport => 'New report';

  @override
  String get localDrafts => 'Drafts on this device';

  @override
  String get serverReports => 'Reports on the server';

  @override
  String get noReports => 'No matching reports.';

  @override
  String get localOnly => 'On this device only';

  @override
  String get savedRemote => 'Server draft';

  @override
  String get queuedSave => 'Waiting to save to server';

  @override
  String get queuedSubmit => 'Waiting to submit';

  @override
  String get savedLocal => 'Saved on this device.';

  @override
  String get queuedMessage =>
      'Request saved. It will sync when the app can reach the server.';

  @override
  String get savedMessage => 'Draft saved to the server.';

  @override
  String get submittedMessage => 'Report submitted for review.';

  @override
  String get queueInfo =>
      'This request stays on the device until sync succeeds. Open the app when you reconnect.';

  @override
  String get cancelQueue => 'Stop waiting and keep editing';

  @override
  String get retrySync => 'Try syncing now';

  @override
  String get draftStatus => 'Draft';

  @override
  String get submittedStatus => 'Submitted';

  @override
  String get approvedStatus => 'Approved';

  @override
  String get returnedTitle => 'Returned for changes';

  @override
  String get allStatuses => 'All statuses';

  @override
  String get allProjects => 'All projects';

  @override
  String get filter => 'Filter';

  @override
  String get clearFilters => 'Clear filters';

  @override
  String get fromDate => 'From date';

  @override
  String get toDate => 'To date';

  @override
  String get loadMore => 'Load more';

  @override
  String get refresh => 'Refresh';

  @override
  String get retry => 'Try again';

  @override
  String get close => 'Close';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get add => 'Add';

  @override
  String get apply => 'Apply';

  @override
  String get requiredValue => 'This field is required.';

  @override
  String get draftTitle => 'Site report draft';

  @override
  String get reportDetails => 'Report details';

  @override
  String get project => 'Project';

  @override
  String get chooseProject => 'Choose a project';

  @override
  String get reportDate => 'Report date';

  @override
  String get engineer => 'Site engineer';

  @override
  String get noProjects => 'No projects available. Try again when connected.';

  @override
  String get identityWait => 'Connect once to load your engineer profile.';

  @override
  String get notLinked =>
      'Your account is not linked to a site engineer profile. Ask your admin to link it.';

  @override
  String get transcriptTitle => 'Source notes';

  @override
  String get transcriptIntro =>
      'Type what happened or dictate on your device. Text stays here unless you ask AI for a suggestion.';

  @override
  String get transcript => 'Describe the workday';

  @override
  String get record => 'Dictate';

  @override
  String get stopRecord => 'Stop dictation';

  @override
  String get speechUnavailable =>
      'On-device dictation is unavailable in this language. Check permissions and the language pack, or type instead.';

  @override
  String get aiDraft => 'Suggest a draft with AI';

  @override
  String get aiConfirm =>
      'This sends your text to the AI service and may use company credits. A successful suggestion replaces the current form fields, keeping the photos, project and date.';

  @override
  String get aiReviewTitle => 'Review the AI suggestion';

  @override
  String get lowConfidence => 'Check this field';

  @override
  String get reviewHint =>
      'Check the highlighted fields and the rest of the report before saving or submitting.';

  @override
  String get reviewDone => 'I reviewed the suggestion';

  @override
  String get summaryTitle => 'Day summary';

  @override
  String get manpower => 'Worker count';

  @override
  String get weather => 'Weather';

  @override
  String get notes => 'General notes';

  @override
  String get workItems => 'Work completed';

  @override
  String get workers => 'Workers';

  @override
  String get materials => 'Materials received';

  @override
  String get issues => 'Issues and blockers';

  @override
  String get title => 'Title';

  @override
  String get details => 'Details';

  @override
  String get workerName => 'Worker name';

  @override
  String get workerTrade => 'Trade';

  @override
  String get workerSourceLocal => 'Site history';

  @override
  String get workerSourceHr => 'Human resources';

  @override
  String get workerSourceManual => 'Manual entry';

  @override
  String get workerSearch => 'Find a worker';

  @override
  String get workerSearchIntro =>
      'Search site history and HR, or add a worker manually.';

  @override
  String get search => 'Search';

  @override
  String get noMatches => 'No matches.';

  @override
  String get materialName => 'Material name';

  @override
  String get quantity => 'Quantity';

  @override
  String get unit => 'Unit';

  @override
  String get severity => 'Severity';

  @override
  String get low => 'Low';

  @override
  String get medium => 'Medium';

  @override
  String get high => 'High';

  @override
  String get critical => 'Critical';

  @override
  String get issueStatus => 'Issue status';

  @override
  String get issueOpen => 'Open';

  @override
  String get issueResolved => 'Resolved';

  @override
  String get photos => 'Site photos';

  @override
  String get photoHint => 'Up to 10 queued photos per draft, up to 10 MB each.';

  @override
  String get photoInvalid => 'This image format or size is not supported.';

  @override
  String get camera => 'Camera';

  @override
  String get gallery => 'Choose image';

  @override
  String get attachment => 'Attachment';

  @override
  String get attachmentPreviewUnavailable =>
      'Only images can be previewed here.';

  @override
  String get removePhoto => 'Remove local photo';

  @override
  String get saveDraft => 'Save draft';

  @override
  String get submit => 'Submit for review';

  @override
  String get submitConfirm =>
      'After submission you can edit only if the report is returned. If offline, it will be sent when sync resumes.';

  @override
  String get invalidDraft =>
      'Choose a project, enter a valid worker count and complete required fields before saving to the server or submitting.';

  @override
  String get discardLocal => 'Delete local copy';

  @override
  String get discardConfirm =>
      'This device copy and its pending photos will be deleted. Nothing is deleted from the server.';

  @override
  String get userSignedOut => 'Signed out on this device.';

  @override
  String get networkError =>
      'Could not reach the server. Your saved draft stays on this device.';

  @override
  String get authError =>
      'Sign-in failed or your session expired. Check your account details and try again.';

  @override
  String get forbiddenError =>
      'This account does not have the required permission.';

  @override
  String get missingError => 'This item is unavailable.';

  @override
  String get conflictError =>
      'The server version changed. Review it before trying again. Your local copy was not replaced.';

  @override
  String get idempotencyConflictError =>
      'Sync stopped because the server found different data for the same request key. Check the server before repeating this operation.';

  @override
  String get invalidError =>
      'The server did not accept these values. Check the fields and try again.';

  @override
  String get creditsError =>
      'Not enough AI credits. You can complete the report manually.';

  @override
  String get serviceError => 'The service is unavailable. Try again later.';

  @override
  String get storageError =>
      'Device storage could not be read or saved. Try again before closing the app.';

  @override
  String get uncertainWrite =>
      'The server did not confirm the result. Sync stopped to prevent duplicates. Check server reports or attachments before deleting this local copy or repeating the operation.';

  @override
  String get demoError =>
      'Demo accounts that require email verification are not supported in this app.';

  @override
  String get notifications => 'Notifications';

  @override
  String get enableNotifications => 'Enable report notifications';

  @override
  String get notificationsReady => 'Report notifications enabled.';

  @override
  String get notificationsUnavailable =>
      'Notifications could not be enabled. Check permission and server setup.';

  @override
  String get reportChanged => 'A report status changed.';

  @override
  String get openReport => 'View report';

  @override
  String get unsavedWarning =>
      'Some changes could not be stored on this device.';
}
