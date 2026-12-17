import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Site Reports'**
  String get appName;

  /// No description provided for @brand.
  ///
  /// In en, this message translates to:
  /// **'NEXUSECORE'**
  String get brand;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Engineer sign-in'**
  String get loginTitle;

  /// No description provided for @loginIntro.
  ///
  /// In en, this message translates to:
  /// **'Write a site report and keep it when the connection drops.'**
  String get loginIntro;

  /// No description provided for @username.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get username;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get language;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'My reports'**
  String get homeTitle;

  /// No description provided for @homeIntro.
  ///
  /// In en, this message translates to:
  /// **'Track daily site reports from draft to approval.'**
  String get homeIntro;

  /// No description provided for @newReport.
  ///
  /// In en, this message translates to:
  /// **'New report'**
  String get newReport;

  /// No description provided for @localDrafts.
  ///
  /// In en, this message translates to:
  /// **'Drafts on this device'**
  String get localDrafts;

  /// No description provided for @serverReports.
  ///
  /// In en, this message translates to:
  /// **'Reports on the server'**
  String get serverReports;

  /// No description provided for @noReports.
  ///
  /// In en, this message translates to:
  /// **'No matching reports.'**
  String get noReports;

  /// No description provided for @localOnly.
  ///
  /// In en, this message translates to:
  /// **'On this device only'**
  String get localOnly;

  /// No description provided for @savedRemote.
  ///
  /// In en, this message translates to:
  /// **'Server draft'**
  String get savedRemote;

  /// No description provided for @queuedSave.
  ///
  /// In en, this message translates to:
  /// **'Waiting to save to server'**
  String get queuedSave;

  /// No description provided for @queuedSubmit.
  ///
  /// In en, this message translates to:
  /// **'Waiting to submit'**
  String get queuedSubmit;

  /// No description provided for @savedLocal.
  ///
  /// In en, this message translates to:
  /// **'Saved on this device.'**
  String get savedLocal;

  /// No description provided for @queuedMessage.
  ///
  /// In en, this message translates to:
  /// **'Request saved. It will sync when the app can reach the server.'**
  String get queuedMessage;

  /// No description provided for @savedMessage.
  ///
  /// In en, this message translates to:
  /// **'Draft saved to the server.'**
  String get savedMessage;

  /// No description provided for @submittedMessage.
  ///
  /// In en, this message translates to:
  /// **'Report submitted for review.'**
  String get submittedMessage;

  /// No description provided for @queueInfo.
  ///
  /// In en, this message translates to:
  /// **'This request stays on the device until sync succeeds. Open the app when you reconnect.'**
  String get queueInfo;

  /// No description provided for @cancelQueue.
  ///
  /// In en, this message translates to:
  /// **'Stop waiting and keep editing'**
  String get cancelQueue;

  /// No description provided for @retrySync.
  ///
  /// In en, this message translates to:
  /// **'Try syncing now'**
  String get retrySync;

  /// No description provided for @draftStatus.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get draftStatus;

  /// No description provided for @submittedStatus.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get submittedStatus;

  /// No description provided for @approvedStatus.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get approvedStatus;

  /// No description provided for @returnedTitle.
  ///
  /// In en, this message translates to:
  /// **'Returned for changes'**
  String get returnedTitle;

  /// No description provided for @allStatuses.
  ///
  /// In en, this message translates to:
  /// **'All statuses'**
  String get allStatuses;

  /// No description provided for @allProjects.
  ///
  /// In en, this message translates to:
  /// **'All projects'**
  String get allProjects;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @clearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get clearFilters;

  /// No description provided for @fromDate.
  ///
  /// In en, this message translates to:
  /// **'From date'**
  String get fromDate;

  /// No description provided for @toDate.
  ///
  /// In en, this message translates to:
  /// **'To date'**
  String get toDate;

  /// No description provided for @loadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get loadMore;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @requiredValue.
  ///
  /// In en, this message translates to:
  /// **'This field is required.'**
  String get requiredValue;

  /// No description provided for @draftTitle.
  ///
  /// In en, this message translates to:
  /// **'Site report draft'**
  String get draftTitle;

  /// No description provided for @reportDetails.
  ///
  /// In en, this message translates to:
  /// **'Report details'**
  String get reportDetails;

  /// No description provided for @project.
  ///
  /// In en, this message translates to:
  /// **'Project'**
  String get project;

  /// No description provided for @chooseProject.
  ///
  /// In en, this message translates to:
  /// **'Choose a project'**
  String get chooseProject;

  /// No description provided for @reportDate.
  ///
  /// In en, this message translates to:
  /// **'Report date'**
  String get reportDate;

  /// No description provided for @engineer.
  ///
  /// In en, this message translates to:
  /// **'Site engineer'**
  String get engineer;

  /// No description provided for @noProjects.
  ///
  /// In en, this message translates to:
  /// **'No projects available. Try again when connected.'**
  String get noProjects;

  /// No description provided for @identityWait.
  ///
  /// In en, this message translates to:
  /// **'Connect once to load your engineer profile.'**
  String get identityWait;

  /// No description provided for @notLinked.
  ///
  /// In en, this message translates to:
  /// **'Your account is not linked to a site engineer profile. Ask your admin to link it.'**
  String get notLinked;

  /// No description provided for @transcriptTitle.
  ///
  /// In en, this message translates to:
  /// **'Source notes'**
  String get transcriptTitle;

  /// No description provided for @transcriptIntro.
  ///
  /// In en, this message translates to:
  /// **'Type what happened or dictate on your device. Text stays here unless you ask AI for a suggestion.'**
  String get transcriptIntro;

  /// No description provided for @transcript.
  ///
  /// In en, this message translates to:
  /// **'Describe the workday'**
  String get transcript;

  /// No description provided for @record.
  ///
  /// In en, this message translates to:
  /// **'Dictate'**
  String get record;

  /// No description provided for @stopRecord.
  ///
  /// In en, this message translates to:
  /// **'Stop dictation'**
  String get stopRecord;

  /// No description provided for @speechUnavailable.
  ///
  /// In en, this message translates to:
  /// **'On-device dictation is unavailable in this language. Check permissions and the language pack, or type instead.'**
  String get speechUnavailable;

  /// No description provided for @aiDraft.
  ///
  /// In en, this message translates to:
  /// **'Suggest a draft with AI'**
  String get aiDraft;

  /// No description provided for @aiConfirm.
  ///
  /// In en, this message translates to:
  /// **'This sends your text to the AI service and may use company credits. A successful suggestion replaces the current form fields, keeping the photos, project and date.'**
  String get aiConfirm;

  /// No description provided for @aiReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Review the AI suggestion'**
  String get aiReviewTitle;

  /// No description provided for @lowConfidence.
  ///
  /// In en, this message translates to:
  /// **'Check this field'**
  String get lowConfidence;

  /// No description provided for @reviewHint.
  ///
  /// In en, this message translates to:
  /// **'Check the highlighted fields and the rest of the report before saving or submitting.'**
  String get reviewHint;

  /// No description provided for @reviewDone.
  ///
  /// In en, this message translates to:
  /// **'I reviewed the suggestion'**
  String get reviewDone;

  /// No description provided for @summaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Day summary'**
  String get summaryTitle;

  /// No description provided for @manpower.
  ///
  /// In en, this message translates to:
  /// **'Worker count'**
  String get manpower;

  /// No description provided for @weather.
  ///
  /// In en, this message translates to:
  /// **'Weather'**
  String get weather;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'General notes'**
  String get notes;

  /// No description provided for @workItems.
  ///
  /// In en, this message translates to:
  /// **'Work completed'**
  String get workItems;

  /// No description provided for @workers.
  ///
  /// In en, this message translates to:
  /// **'Workers'**
  String get workers;

  /// No description provided for @materials.
  ///
  /// In en, this message translates to:
  /// **'Materials received'**
  String get materials;

  /// No description provided for @issues.
  ///
  /// In en, this message translates to:
  /// **'Issues and blockers'**
  String get issues;

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @workerName.
  ///
  /// In en, this message translates to:
  /// **'Worker name'**
  String get workerName;

  /// No description provided for @workerTrade.
  ///
  /// In en, this message translates to:
  /// **'Trade'**
  String get workerTrade;

  /// No description provided for @workerSourceLocal.
  ///
  /// In en, this message translates to:
  /// **'Site history'**
  String get workerSourceLocal;

  /// No description provided for @workerSourceHr.
  ///
  /// In en, this message translates to:
  /// **'Human resources'**
  String get workerSourceHr;

  /// No description provided for @workerSourceManual.
  ///
  /// In en, this message translates to:
  /// **'Manual entry'**
  String get workerSourceManual;

  /// No description provided for @workerSearch.
  ///
  /// In en, this message translates to:
  /// **'Find a worker'**
  String get workerSearch;

  /// No description provided for @workerSearchIntro.
  ///
  /// In en, this message translates to:
  /// **'Search site history and HR, or add a worker manually.'**
  String get workerSearchIntro;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @noMatches.
  ///
  /// In en, this message translates to:
  /// **'No matches.'**
  String get noMatches;

  /// No description provided for @materialName.
  ///
  /// In en, this message translates to:
  /// **'Material name'**
  String get materialName;

  /// No description provided for @quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantity;

  /// No description provided for @unit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get unit;

  /// No description provided for @severity.
  ///
  /// In en, this message translates to:
  /// **'Severity'**
  String get severity;

  /// No description provided for @low.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get low;

  /// No description provided for @medium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get medium;

  /// No description provided for @high.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get high;

  /// No description provided for @critical.
  ///
  /// In en, this message translates to:
  /// **'Critical'**
  String get critical;

  /// No description provided for @issueStatus.
  ///
  /// In en, this message translates to:
  /// **'Issue status'**
  String get issueStatus;

  /// No description provided for @issueOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get issueOpen;

  /// No description provided for @issueResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get issueResolved;

  /// No description provided for @photos.
  ///
  /// In en, this message translates to:
  /// **'Site photos'**
  String get photos;

  /// No description provided for @photoHint.
  ///
  /// In en, this message translates to:
  /// **'Up to 10 queued photos per draft, up to 10 MB each.'**
  String get photoHint;

  /// No description provided for @photoInvalid.
  ///
  /// In en, this message translates to:
  /// **'This image format or size is not supported.'**
  String get photoInvalid;

  /// No description provided for @camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Choose image'**
  String get gallery;

  /// No description provided for @attachment.
  ///
  /// In en, this message translates to:
  /// **'Attachment'**
  String get attachment;

  /// No description provided for @attachmentPreviewUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Only images can be previewed here.'**
  String get attachmentPreviewUnavailable;

  /// No description provided for @removePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove local photo'**
  String get removePhoto;

  /// No description provided for @saveDraft.
  ///
  /// In en, this message translates to:
  /// **'Save draft'**
  String get saveDraft;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit for review'**
  String get submit;

  /// No description provided for @submitConfirm.
  ///
  /// In en, this message translates to:
  /// **'After submission you can edit only if the report is returned. If offline, it will be sent when sync resumes.'**
  String get submitConfirm;

  /// No description provided for @invalidDraft.
  ///
  /// In en, this message translates to:
  /// **'Choose a project, enter a valid worker count and complete required fields before saving to the server or submitting.'**
  String get invalidDraft;

  /// No description provided for @discardLocal.
  ///
  /// In en, this message translates to:
  /// **'Delete local copy'**
  String get discardLocal;

  /// No description provided for @discardConfirm.
  ///
  /// In en, this message translates to:
  /// **'This device copy and its pending photos will be deleted. Nothing is deleted from the server.'**
  String get discardConfirm;

  /// No description provided for @userSignedOut.
  ///
  /// In en, this message translates to:
  /// **'Signed out on this device.'**
  String get userSignedOut;

  /// No description provided for @networkError.
  ///
  /// In en, this message translates to:
  /// **'Could not reach the server. Your saved draft stays on this device.'**
  String get networkError;

  /// No description provided for @authError.
  ///
  /// In en, this message translates to:
  /// **'Sign-in failed or your session expired. Check your account details and try again.'**
  String get authError;

  /// No description provided for @forbiddenError.
  ///
  /// In en, this message translates to:
  /// **'This account does not have the required permission.'**
  String get forbiddenError;

  /// No description provided for @missingError.
  ///
  /// In en, this message translates to:
  /// **'This item is unavailable.'**
  String get missingError;

  /// No description provided for @conflictError.
  ///
  /// In en, this message translates to:
  /// **'The server version changed. Review it before trying again. Your local copy was not replaced.'**
  String get conflictError;

  /// No description provided for @idempotencyConflictError.
  ///
  /// In en, this message translates to:
  /// **'Sync stopped because the server found different data for the same request key. Check the server before repeating this operation.'**
  String get idempotencyConflictError;

  /// No description provided for @invalidError.
  ///
  /// In en, this message translates to:
  /// **'The server did not accept these values. Check the fields and try again.'**
  String get invalidError;

  /// No description provided for @creditsError.
  ///
  /// In en, this message translates to:
  /// **'Not enough AI credits. You can complete the report manually.'**
  String get creditsError;

  /// No description provided for @serviceError.
  ///
  /// In en, this message translates to:
  /// **'The service is unavailable. Try again later.'**
  String get serviceError;

  /// No description provided for @storageError.
  ///
  /// In en, this message translates to:
  /// **'Device storage could not be read or saved. Try again before closing the app.'**
  String get storageError;

  /// No description provided for @uncertainWrite.
  ///
  /// In en, this message translates to:
  /// **'The server did not confirm the result. Sync stopped to prevent duplicates. Check server reports or attachments before deleting this local copy or repeating the operation.'**
  String get uncertainWrite;

  /// No description provided for @demoError.
  ///
  /// In en, this message translates to:
  /// **'Demo accounts that require email verification are not supported in this app.'**
  String get demoError;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @enableNotifications.
  ///
  /// In en, this message translates to:
  /// **'Enable report notifications'**
  String get enableNotifications;

  /// No description provided for @notificationsReady.
  ///
  /// In en, this message translates to:
  /// **'Report notifications enabled.'**
  String get notificationsReady;

  /// No description provided for @notificationsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Notifications could not be enabled. Check permission and server setup.'**
  String get notificationsUnavailable;

  /// No description provided for @reportChanged.
  ///
  /// In en, this message translates to:
  /// **'A report status changed.'**
  String get reportChanged;

  /// No description provided for @openReport.
  ///
  /// In en, this message translates to:
  /// **'View report'**
  String get openReport;

  /// No description provided for @unsavedWarning.
  ///
  /// In en, this message translates to:
  /// **'Some changes could not be stored on this device.'**
  String get unsavedWarning;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
