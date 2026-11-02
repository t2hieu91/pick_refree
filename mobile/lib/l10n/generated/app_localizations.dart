import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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
    Locale('vi'),
    Locale('en'),
  ];

  /// Application brand title
  ///
  /// In vi, this message translates to:
  /// **'Pickle Referee'**
  String get appTitle;

  /// Application description
  ///
  /// In vi, this message translates to:
  /// **'Điều hành giải pickleball'**
  String get appDescription;

  /// Label for native language selector
  ///
  /// In vi, this message translates to:
  /// **'Ngôn ngữ'**
  String get languageLabel;

  /// Vietnamese option endonym
  ///
  /// In vi, this message translates to:
  /// **'Tiếng Việt'**
  String get languageVietnamese;

  /// English option endonym
  ///
  /// In vi, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// Preference storage failure; no domain data affected
  ///
  /// In vi, this message translates to:
  /// **'Chưa lưu được lựa chọn ngôn ngữ. Lựa chọn vẫn dùng được trong phiên này.'**
  String get languageNotSaved;

  /// Generic safe error for future presentation consumers
  ///
  /// In vi, this message translates to:
  /// **'Không thể hoàn thành yêu cầu. Vui lòng thử lại.'**
  String get errorUnknown;

  /// Safe correlation identifier, never a password/token
  ///
  /// In vi, this message translates to:
  /// **'Mã tham chiếu: {id}'**
  String errorReference(String id);

  /// T28 preparation: prepTitle
  ///
  /// In vi, this message translates to:
  /// **'Chuẩn bị trận'**
  String get prepTitle;

  /// T28 preparation: prepServer
  ///
  /// In vi, this message translates to:
  /// **'Địa chỉ Backend'**
  String get prepServer;

  /// T28 preparation: prepUsername
  ///
  /// In vi, this message translates to:
  /// **'Tên đăng nhập'**
  String get prepUsername;

  /// T28 preparation: prepPassword
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu'**
  String get prepPassword;

  /// T28 preparation: prepLogin
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập'**
  String get prepLogin;

  /// T28 preparation: prepLogout
  ///
  /// In vi, this message translates to:
  /// **'Đăng xuất'**
  String get prepLogout;

  /// T28 preparation: prepReload
  ///
  /// In vi, this message translates to:
  /// **'Tải nhiệm vụ'**
  String get prepReload;

  /// T28 preparation: prepReloaded
  ///
  /// In vi, this message translates to:
  /// **'Đã tải danh sách nhiệm vụ từ server.'**
  String get prepReloaded;

  /// T28 preparation: prepSessionNote
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu trên máy thuộc tài khoản và thiết bị này. Phiên API và quyền offline là hai điều kiện riêng.'**
  String get prepSessionNote;

  /// T28 preparation: prepLogoutWarning
  ///
  /// In vi, this message translates to:
  /// **'Đăng xuất và giữ nguyên dữ liệu chưa gửi trên máy? Đăng nhập mới tạo device binding mới; dữ liệu cũ cần được đối soát trước khi tiếp tục.'**
  String get prepLogoutWarning;

  /// T28 preparation: prepForget
  ///
  /// In vi, this message translates to:
  /// **'Xóa thông tin đăng nhập cục bộ'**
  String get prepForget;

  /// T28 preparation: prepForgetWarning
  ///
  /// In vi, this message translates to:
  /// **'Chỉ xóa thông tin đăng nhập trên máy khi không thể đăng xuất qua server? Phiên server chưa bị thu hồi. Dữ liệu chấm được giữ nguyên; đăng nhập mới không tự chuyển quyền từ thiết bị cũ.'**
  String get prepForgetWarning;

  /// T28 preparation: prepCancel
  ///
  /// In vi, this message translates to:
  /// **'Hủy'**
  String get prepCancel;

  /// T28 preparation: prepConfirm
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận'**
  String get prepConfirm;

  /// T28 preparation: prepEmpty
  ///
  /// In vi, this message translates to:
  /// **'Chưa có nhiệm vụ đã tải. Kết nối và tải nhiệm vụ.'**
  String get prepEmpty;

  /// T28 preparation: prepDownloaded
  ///
  /// In vi, this message translates to:
  /// **'Có gói trên máy'**
  String get prepDownloaded;

  /// T28 preparation: prepNotDownloaded
  ///
  /// In vi, this message translates to:
  /// **'Chưa đủ dữ liệu offline — cần tải gói trận.'**
  String get prepNotDownloaded;

  /// T28 preparation: prepBack
  ///
  /// In vi, this message translates to:
  /// **'Danh sách nhiệm vụ'**
  String get prepBack;

  /// T28 preparation: prepMatch
  ///
  /// In vi, this message translates to:
  /// **'Mã trận'**
  String get prepMatch;

  /// T28 preparation: prepCourt
  ///
  /// In vi, this message translates to:
  /// **'Sân'**
  String get prepCourt;

  /// T28 preparation: prepRound
  ///
  /// In vi, this message translates to:
  /// **'Vòng'**
  String get prepRound;

  /// T28 preparation: prepPlanned
  ///
  /// In vi, this message translates to:
  /// **'Giờ dự kiến'**
  String get prepPlanned;

  /// T28 preparation: prepRules
  ///
  /// In vi, this message translates to:
  /// **'Cấu hình luật'**
  String get prepRules;

  /// T28 preparation: prepState
  ///
  /// In vi, this message translates to:
  /// **'Trạng thái'**
  String get prepState;

  /// T28 preparation: prepUnspecified
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác định'**
  String get prepUnspecified;

  /// T28 preparation: prepTeamA
  ///
  /// In vi, this message translates to:
  /// **'Đội A'**
  String get prepTeamA;

  /// T28 preparation: prepTeamB
  ///
  /// In vi, this message translates to:
  /// **'Đội B'**
  String get prepTeamB;

  /// T28 preparation: prepAccept
  ///
  /// In vi, this message translates to:
  /// **'Nhận nhiệm vụ'**
  String get prepAccept;

  /// T28 preparation: prepDownload
  ///
  /// In vi, this message translates to:
  /// **'Tải gói offline'**
  String get prepDownload;

  /// T28 preparation: prepCheckPackage
  ///
  /// In vi, this message translates to:
  /// **'Kiểm tra gói với server'**
  String get prepCheckPackage;

  /// T28 preparation: prepPermission
  ///
  /// In vi, this message translates to:
  /// **'Quyền'**
  String get prepPermission;

  /// T28 preparation: prepExpires
  ///
  /// In vi, this message translates to:
  /// **'Hết hạn UTC'**
  String get prepExpires;

  /// T28 preparation: prepOfflineNote
  ///
  /// In vi, this message translates to:
  /// **'SETUP_ONLY chỉ cho chuẩn bị; cần EXECUTE_MATCH để bắt đầu. Có cache không đồng nghĩa quyền còn hiệu lực. Điểm chưa gửi không phải kết quả chính thức.'**
  String get prepOfflineNote;

  /// T28 preparation: prepSavedPending
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu setup trên máy; chưa xác nhận server đã nhận. Kết nối rồi đồng bộ trước khi xin quyền chấm.'**
  String get prepSavedPending;

  /// T28 preparation: prepSetupAccepted
  ///
  /// In vi, this message translates to:
  /// **'Đã có setup được server chấp nhận. Kiểm tra trạng thái trên máy trước khi tiếp tục.'**
  String get prepSetupAccepted;

  /// T28 preparation: prepSync
  ///
  /// In vi, this message translates to:
  /// **'Đồng bộ'**
  String get prepSync;

  /// T28 preparation: prepPending
  ///
  /// In vi, this message translates to:
  /// **'Còn thao tác chờ hoặc chưa rõ kết quả. Thử lại đúng thao tác cũ; không đổi dữ liệu.'**
  String get prepPending;

  /// T28 preparation: prepInspectLocal
  ///
  /// In vi, this message translates to:
  /// **'Kiểm tra dữ liệu trên máy'**
  String get prepInspectLocal;

  /// T28 preparation: prepLocalState
  ///
  /// In vi, this message translates to:
  /// **'Trạng thái local'**
  String get prepLocalState;

  /// T28 preparation: prepAcquire
  ///
  /// In vi, this message translates to:
  /// **'Xin quyền chấm trên sân'**
  String get prepAcquire;

  /// T28 preparation: prepAcquireConfirm
  ///
  /// In vi, this message translates to:
  /// **'Đã kiểm tra đúng sân, đủ bốn VĐV và setup đúng thực tế? Yêu cầu online này sẽ giữ sân và tài nguyên theo quyền server.'**
  String get prepAcquireConfirm;

  /// T28 preparation: prepStart
  ///
  /// In vi, this message translates to:
  /// **'Bắt đầu trận'**
  String get prepStart;

  /// T28 preparation: prepStartConfirm
  ///
  /// In vi, this message translates to:
  /// **'Bắt đầu trận với setup đã xác nhận và câu hô 0–0–2? Chỉ báo đã lưu sau khi transaction thành công.'**
  String get prepStartConfirm;

  /// T28 preparation: prepStarted
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu sự kiện bắt đầu trên máy, điểm 0–0–2. Có thể mở màn chấm trận.'**
  String get prepStarted;

  /// T28 preparation: prepConfirmMatch
  ///
  /// In vi, this message translates to:
  /// **'Đã kiểm tra đúng trận, sân và điều lệ'**
  String get prepConfirmMatch;

  /// T28 preparation: prepPresent
  ///
  /// In vi, this message translates to:
  /// **'Có mặt'**
  String get prepPresent;

  /// T28 preparation: prepTossWinner
  ///
  /// In vi, this message translates to:
  /// **'Đội thắng tung xu / phương thức công bằng'**
  String get prepTossWinner;

  /// T28 preparation: prepTossChoice
  ///
  /// In vi, this message translates to:
  /// **'Quyền đội thắng chọn'**
  String get prepTossChoice;

  /// T28 preparation: prepServe
  ///
  /// In vi, this message translates to:
  /// **'Giao trước'**
  String get prepServe;

  /// T28 preparation: prepReceive
  ///
  /// In vi, this message translates to:
  /// **'Đỡ trước'**
  String get prepReceive;

  /// T28 preparation: prepEndA
  ///
  /// In vi, this message translates to:
  /// **'Nửa sân END_A'**
  String get prepEndA;

  /// T28 preparation: prepEndB
  ///
  /// In vi, this message translates to:
  /// **'Nửa sân END_B'**
  String get prepEndB;

  /// T28 preparation: prepDefer
  ///
  /// In vi, this message translates to:
  /// **'Nhường quyền chọn'**
  String get prepDefer;

  /// T28 preparation: prepStartingA
  ///
  /// In vi, this message translates to:
  /// **'VĐV starting server đội A'**
  String get prepStartingA;

  /// T28 preparation: prepStartingB
  ///
  /// In vi, this message translates to:
  /// **'VĐV starting server đội B'**
  String get prepStartingB;

  /// T28 preparation: prepFirstServe
  ///
  /// In vi, this message translates to:
  /// **'Đội thực tế giao trước'**
  String get prepFirstServe;

  /// T28 preparation: prepTeamAEnd
  ///
  /// In vi, this message translates to:
  /// **'Nửa sân thực tế của đội A'**
  String get prepTeamAEnd;

  /// T28 preparation: prepPreview
  ///
  /// In vi, this message translates to:
  /// **'Preview sân'**
  String get prepPreview;

  /// T28 preparation: prepFlip
  ///
  /// In vi, this message translates to:
  /// **'Xoay góc nhìn'**
  String get prepFlip;

  /// T28 preparation: prepLeft
  ///
  /// In vi, this message translates to:
  /// **'Ô trái'**
  String get prepLeft;

  /// T28 preparation: prepRight
  ///
  /// In vi, this message translates to:
  /// **'Ô phải'**
  String get prepRight;

  /// T28 preparation: prepServerPlayer
  ///
  /// In vi, this message translates to:
  /// **'PHÁT'**
  String get prepServerPlayer;

  /// T28 preparation: prepReceiverPlayer
  ///
  /// In vi, this message translates to:
  /// **'ĐỠ'**
  String get prepReceiverPlayer;

  /// T28 preparation: prepPositionNote
  ///
  /// In vi, this message translates to:
  /// **'Trái/phải theo hướng từng đội nhìn về lưới. Hai thẻ biểu diễn hai nửa sân; xoay góc nhìn không thay quyền giao hoặc dữ liệu setup.'**
  String get prepPositionNote;

  /// T28 preparation: prepConfirmPreview
  ///
  /// In vi, this message translates to:
  /// **'Đã đối chiếu đủ bốn VĐV, người phát/đỡ và hai nửa sân thực tế'**
  String get prepConfirmPreview;

  /// T28 preparation: prepSaveSetup
  ///
  /// In vi, this message translates to:
  /// **'Lưu setup trên máy'**
  String get prepSaveSetup;

  /// T28 preparation: prepAuthRequired
  ///
  /// In vi, this message translates to:
  /// **'Phiên API cần đăng nhập lại; dữ liệu chấm trên máy vẫn được giữ.'**
  String get prepAuthRequired;

  /// T28 preparation: prepGrantInvalid
  ///
  /// In vi, this message translates to:
  /// **'Quyền không còn hợp lệ, hết hạn hoặc sai binding. Không tự cấp lại quyền.'**
  String get prepGrantInvalid;

  /// T28 preparation: prepIncomplete
  ///
  /// In vi, this message translates to:
  /// **'Chưa đủ dữ liệu trận, bốn VĐV, luật hoặc sân để tiếp tục.'**
  String get prepIncomplete;

  /// T28 preparation: prepRevisionConflict
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu server đã đổi. Cần đối soát thao tác đang chờ trước khi làm lại.'**
  String get prepRevisionConflict;

  /// T28 preparation: prepForbidden
  ///
  /// In vi, this message translates to:
  /// **'Tài khoản hoặc thiết bị không có quyền với trận này.'**
  String get prepForbidden;

  /// T28 preparation: prepInvalidSetup
  ///
  /// In vi, this message translates to:
  /// **'Cần xác nhận trận, đủ bốn VĐV, chọn quyền/tung xu và preview nhất quán.'**
  String get prepInvalidSetup;

  /// T28 preparation: prepStorageError
  ///
  /// In vi, this message translates to:
  /// **'Không lưu được thông tin đăng nhập an toàn. Dừng thao tác và đăng nhập lại.'**
  String get prepStorageError;

  /// T28 preparation: prepFailure
  ///
  /// In vi, this message translates to:
  /// **'Không thể hoàn thành. Kiểm tra kết nối hoặc bộ nhớ; dữ liệu chưa gửi được giữ nguyên.'**
  String get prepFailure;

  /// T28 count of local events pending upload
  ///
  /// In vi, this message translates to:
  /// **'Sự kiện chờ gửi'**
  String get prepPendingCount;

  /// T29 court: scoreTitle
  ///
  /// In vi, this message translates to:
  /// **'Chấm trận'**
  String get scoreTitle;

  /// T29 court: scoreOpen
  ///
  /// In vi, this message translates to:
  /// **'Mở màn chấm trận'**
  String get scoreOpen;

  /// T29 court: scoreCall
  ///
  /// In vi, this message translates to:
  /// **'Câu hô điểm'**
  String get scoreCall;

  /// T29 court: scoreRallyA
  ///
  /// In vi, this message translates to:
  /// **'Đội A thắng pha'**
  String get scoreRallyA;

  /// T29 court: scoreRallyB
  ///
  /// In vi, this message translates to:
  /// **'Đội B thắng pha'**
  String get scoreRallyB;

  /// T29 court: scoreSaving
  ///
  /// In vi, this message translates to:
  /// **'Đang lưu trên máy…'**
  String get scoreSaving;

  /// T29 court: scoreNotSaved
  ///
  /// In vi, this message translates to:
  /// **'Chưa lưu — dừng thao tác và thử lại'**
  String get scoreNotSaved;

  /// T29 court: scoreReconcile
  ///
  /// In vi, this message translates to:
  /// **'Cần đối soát — giữ nguyên dữ liệu'**
  String get scoreReconcile;

  /// T29 court: scorePending
  ///
  /// In vi, this message translates to:
  /// **'Sự kiện chờ đồng bộ'**
  String get scorePending;

  /// T29 court: scoreSynced
  ///
  /// In vi, this message translates to:
  /// **'Đã đồng bộ'**
  String get scoreSynced;

  /// T29 court: scoreRetry
  ///
  /// In vi, this message translates to:
  /// **'Thử lại'**
  String get scoreRetry;

  /// T29 court: scoreLoadFailed
  ///
  /// In vi, this message translates to:
  /// **'Không khôi phục được trận; dữ liệu được giữ nguyên'**
  String get scoreLoadFailed;

  /// T29 court: scoreFinished
  ///
  /// In vi, this message translates to:
  /// **'Kết thúc trên máy'**
  String get scoreFinished;

  /// T29 court: scorePlaying
  ///
  /// In vi, this message translates to:
  /// **'Đang chấm'**
  String get scorePlaying;

  /// T29 court: scoreChangePending
  ///
  /// In vi, this message translates to:
  /// **'Chờ xác nhận đổi sân'**
  String get scoreChangePending;

  /// T29 court: scoreTimeout
  ///
  /// In vi, this message translates to:
  /// **'Time-out'**
  String get scoreTimeout;

  /// T29 court: scorePaused
  ///
  /// In vi, this message translates to:
  /// **'Tạm dừng'**
  String get scorePaused;

  /// T29 court: scoreWinner
  ///
  /// In vi, this message translates to:
  /// **'Đội thắng'**
  String get scoreWinner;

  /// T29 court: scoreLocalOnly
  ///
  /// In vi, this message translates to:
  /// **'Chưa là kết quả chính thức'**
  String get scoreLocalOnly;

  /// T29 court: courtLegalPositions
  ///
  /// In vi, this message translates to:
  /// **'Ô hợp lệ để phát / đỡ'**
  String get courtLegalPositions;

  /// T29 court: scoreCourtHelp
  ///
  /// In vi, this message translates to:
  /// **'Tên và ô hiển thị là vị trí hợp lệ để phát/đỡ, không theo dõi di chuyển thực tế hoặc tự suy vị trí stacking. Mũi tên chỉ tuyến phát chéo tới người đỡ. Xoay góc nhìn không đổi sân vật lý, điểm hoặc quyền giao. Chỉ hai nút thắng pha ghi điểm qua engine; trạng thái mới xuất hiện sau khi lưu bền vững.'**
  String get scoreCourtHelp;

  /// T29 known network-unavailable status with event count
  ///
  /// In vi, this message translates to:
  /// **'Offline — sự kiện chờ'**
  String get scoreOffline;

  /// T30 controls: controlTimeoutA
  ///
  /// In vi, this message translates to:
  /// **'Time-out A'**
  String get controlTimeoutA;

  /// T30 controls: controlTimeoutB
  ///
  /// In vi, this message translates to:
  /// **'Time-out B'**
  String get controlTimeoutB;

  /// T30 controls: controlTimeoutConfirmA
  ///
  /// In vi, this message translates to:
  /// **'Đội A yêu cầu time-out tiêu chuẩn? Chỉ trừ lượt sau khi lưu thành công.'**
  String get controlTimeoutConfirmA;

  /// T30 controls: controlTimeoutConfirmB
  ///
  /// In vi, this message translates to:
  /// **'Đội B yêu cầu time-out tiêu chuẩn? Chỉ trừ lượt sau khi lưu thành công.'**
  String get controlTimeoutConfirmB;

  /// T30 controls: controlPause
  ///
  /// In vi, this message translates to:
  /// **'Tạm dừng'**
  String get controlPause;

  /// T30 controls: controlReason
  ///
  /// In vi, this message translates to:
  /// **'Lý do (ít nhất 3 ký tự)'**
  String get controlReason;

  /// T30 controls: controlResume
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận tiếp tục'**
  String get controlResume;

  /// T30 controls: controlResumeConfirm
  ///
  /// In vi, this message translates to:
  /// **'Đã đối chiếu thời gian và tình trạng thực tế để tiếp tục? Khi đồng hồ chưa xác thực sau khởi động lại, cần đối chiếu thời gian bên ngoài. Hết giờ không tự tiếp tục trận.'**
  String get controlResumeConfirm;

  /// T30 controls: controlConfirmEnds
  ///
  /// In vi, this message translates to:
  /// **'Đã đổi sân thực tế'**
  String get controlConfirmEnds;

  /// T30 controls: controlEndsConfirm
  ///
  /// In vi, this message translates to:
  /// **'Cả hai đội đã thực sự đổi đầu sân? Chỉ đổi vị trí hai nửa sân sau khi lưu xác nhận; điểm, người phát và quyền giao giữ nguyên.'**
  String get controlEndsConfirm;

  /// T30 controls: controlClockUnknown
  ///
  /// In vi, this message translates to:
  /// **'Chưa xác thực đồng hồ — đối chiếu thời gian trước khi tiếp tục'**
  String get controlClockUnknown;

  /// T30 controls: controlPauseNoQuota
  ///
  /// In vi, this message translates to:
  /// **'Tạm dừng riêng — không trừ time-out tiêu chuẩn'**
  String get controlPauseNoQuota;

  /// T30 controls: controlExpired
  ///
  /// In vi, this message translates to:
  /// **'Hết giờ — cần xác nhận'**
  String get controlExpired;

  /// T30 controls: controlLast15
  ///
  /// In vi, this message translates to:
  /// **'15 giây cuối — trọng tài chủ động tiếp tục'**
  String get controlLast15;

  /// T30 controls: controlQuotaNote
  ///
  /// In vi, this message translates to:
  /// **'Lượt còn lại theo ván; tạm dừng/đổi sân không trừ lượt'**
  String get controlQuotaNote;

  /// T30 controls: controlSingleGameDone
  ///
  /// In vi, this message translates to:
  /// **'Profile một ván đã hoàn tất; không có ván tiếp theo. Chưa xác nhận kết quả chính thức.'**
  String get controlSingleGameDone;

  /// T44 owner-confirmed court relocation: courtMoveTitle
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận chuyển sân'**
  String get courtMoveTitle;

  /// T44 owner-confirmed court relocation: courtMoveRetry
  ///
  /// In vi, this message translates to:
  /// **'Thử lại xác nhận chuyển sân'**
  String get courtMoveRetry;

  /// T44 owner-confirmed court relocation: courtMoveNone
  ///
  /// In vi, this message translates to:
  /// **'Chưa có yêu cầu chuyển sân hợp lệ.'**
  String get courtMoveNone;

  /// T44 owner-confirmed court relocation: courtMovePending
  ///
  /// In vi, this message translates to:
  /// **'Cần hoàn tất xác nhận chuyển sân; đang khóa thao tác chấm.'**
  String get courtMovePending;

  /// T44 owner-confirmed court relocation: courtMoveHelp
  ///
  /// In vi, this message translates to:
  /// **'Chỉ xác nhận khi đã đến đúng sân đích. Ứng dụng phải có mạng và gửi hết dữ liệu; điểm, đội và lịch sử được giữ nguyên. Sân đích vẫn được kiểm tra lại lúc xác nhận.'**
  String get courtMoveHelp;

  /// T44 owner-confirmed court relocation: courtMovePhysical
  ///
  /// In vi, this message translates to:
  /// **'Tôi đã kiểm tra đúng sân đích và xác nhận tình trạng sân thực tế.'**
  String get courtMovePhysical;

  /// T44 owner-confirmed court relocation: courtMoveDone
  ///
  /// In vi, this message translates to:
  /// **'Đã chuyển sân và nhận quyền chấm mới'**
  String get courtMoveDone;

  /// Normal voluntary handover: handoverTitle
  ///
  /// In vi, this message translates to:
  /// **'Bàn giao bình thường'**
  String get handoverTitle;

  /// Normal voluntary handover: handoverIncoming
  ///
  /// In vi, this message translates to:
  /// **'Yêu cầu nhận bàn giao'**
  String get handoverIncoming;

  /// Normal voluntary handover: handoverNone
  ///
  /// In vi, this message translates to:
  /// **'Chưa có yêu cầu bàn giao phù hợp.'**
  String get handoverNone;

  /// Normal voluntary handover: handoverHelp
  ///
  /// In vi, this message translates to:
  /// **'Máy cũ dừng tạo sự kiện và đồng bộ hết trước khi xác nhận. Sau đó tiếp tục khóa chấm cho đến khi bên nhận chấp nhận hoặc Admin hủy yêu cầu. Không xóa dữ liệu hay tự mở khóa khi mất mạng.'**
  String get handoverHelp;

  /// Normal voluntary handover: handoverRequested
  ///
  /// In vi, this message translates to:
  /// **'Chờ máy cũ xác nhận'**
  String get handoverRequested;

  /// Normal voluntary handover: handoverPrepared
  ///
  /// In vi, this message translates to:
  /// **'Máy cũ đã khóa và đồng bộ; chờ bên nhận'**
  String get handoverPrepared;

  /// Normal voluntary handover: handoverCompleted
  ///
  /// In vi, this message translates to:
  /// **'Đã chuyển quyền chấm'**
  String get handoverCompleted;

  /// Normal voluntary handover: handoverCancelled
  ///
  /// In vi, this message translates to:
  /// **'Admin đã hủy yêu cầu'**
  String get handoverCancelled;

  /// Normal voluntary handover: handoverBlocked
  ///
  /// In vi, this message translates to:
  /// **'Đang khóa chấm do bàn giao; cần đối chiếu trạng thái với server.'**
  String get handoverBlocked;

  /// Normal voluntary handover: handoverPrepare
  ///
  /// In vi, this message translates to:
  /// **'Đồng bộ và xác nhận bàn giao'**
  String get handoverPrepare;

  /// Normal voluntary handover: handoverRefresh
  ///
  /// In vi, this message translates to:
  /// **'Đối chiếu trạng thái bàn giao'**
  String get handoverRefresh;

  /// Normal voluntary handover: handoverAccept
  ///
  /// In vi, this message translates to:
  /// **'Chấp nhận trên thiết bị này / thử lại'**
  String get handoverAccept;

  /// Normal voluntary handover: handoverOldConsent
  ///
  /// In vi, this message translates to:
  /// **'Tôi đồng ý dừng chấm và bàn giao sau khi đồng bộ hết dữ liệu.'**
  String get handoverOldConsent;

  /// Normal voluntary handover: handoverRecipientConsent
  ///
  /// In vi, this message translates to:
  /// **'Chấp nhận trận trên thiết bị này từ mốc trạng thái đã đồng bộ? Chỉ chấm sau khi đã lưu snapshot và quyền mới thành công.'**
  String get handoverRecipientConsent;

  /// Forced handover review and explicit recipient consent
  ///
  /// In vi, this message translates to:
  /// **'Bàn giao và đối soát bắt buộc'**
  String get forcedTitle;

  /// Forced handover review and explicit recipient consent
  ///
  /// In vi, this message translates to:
  /// **'Đang khóa quyền chấm để Admin đối soát'**
  String get forcedReview;

  /// Forced handover review and explicit recipient consent
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu chưa gửi được giữ nguyên làm bằng chứng; không tự cộng vào điểm chính thức.'**
  String get forcedEvidenceRetained;

  /// Forced handover review and explicit recipient consent
  ///
  /// In vi, this message translates to:
  /// **'Tôi đã đối chiếu trạng thái Admin duyệt và xác nhận sân, đủ VĐV, trọng tài thực tế. Nhận quyền chấm trên thiết bị này sau khi lưu snapshot và quyền mới thành công?'**
  String get forcedRecipientConsent;

  /// Approved T31 P0 Undo/Replay control and confirmation
  ///
  /// In vi, this message translates to:
  /// **'Hoàn tác pha'**
  String get controlUndo;

  /// Approved T31 P0 Undo/Replay control and confirmation
  ///
  /// In vi, this message translates to:
  /// **'Đánh lại pha'**
  String get controlReplay;

  /// Approved T31 P0 Undo/Replay control and confirmation
  ///
  /// In vi, this message translates to:
  /// **'Hoàn tác pha thắng gần nhất còn hiệu lực và khôi phục đầy đủ điểm, giao/đỡ, vị trí. Không vượt time-out, tạm dừng, đổi bên, bàn giao, sửa trạng thái hoặc kết thúc trận. Lịch sử vẫn được giữ.'**
  String get controlUndoHelp;

  /// Approved T31 P0 Undo/Replay control and confirmation
  ///
  /// In vi, this message translates to:
  /// **'Ghi nhận đánh lại pha; không đổi điểm, người giao/đỡ hoặc vị trí.'**
  String get controlReplayHelp;

  /// Approved T31 P0 Undo/Replay control and confirmation
  ///
  /// In vi, this message translates to:
  /// **'Lý do (không bắt buộc)'**
  String get controlOptionalReason;

  /// T32 owner freeze and full-state correction acceptance
  ///
  /// In vi, this message translates to:
  /// **'Bàn giao / sửa trạng thái'**
  String get handoverAndCorrectionTitle;

  /// T32 owner freeze and full-state correction acceptance
  ///
  /// In vi, this message translates to:
  /// **'Sửa trạng thái trận'**
  String get correctionTitle;

  /// T32 owner freeze and full-state correction acceptance
  ///
  /// In vi, this message translates to:
  /// **'Admin đã duyệt; chờ nhận trạng thái mới'**
  String get correctionApproved;

  /// T32 owner freeze and full-state correction acceptance
  ///
  /// In vi, this message translates to:
  /// **'Dừng chấm và đồng bộ hết trước khi xác nhận. Admin sẽ xem trước và duyệt trạng thái đầy đủ. Bạn nhận quyền mới trên chính thiết bị này trước khi chấm tiếp.'**
  String get correctionHelp;

  /// T32 owner freeze and full-state correction acceptance
  ///
  /// In vi, this message translates to:
  /// **'Tôi đã đối chiếu toàn bộ trạng thái trước/sau với thực tế sân, VĐV và thời gian. Xác nhận áp dụng trạng thái Admin đã duyệt trên thiết bị này?'**
  String get correctionRecipientConsent;

  /// T32 owner freeze and full-state correction acceptance
  ///
  /// In vi, this message translates to:
  /// **'Trước sửa'**
  String get correctionBefore;

  /// T32 owner freeze and full-state correction acceptance
  ///
  /// In vi, this message translates to:
  /// **'Sau sửa'**
  String get correctionAfter;

  /// T32 owner freeze and full-state correction acceptance
  ///
  /// In vi, this message translates to:
  /// **'Nhận trạng thái mới / thử lại'**
  String get correctionAccept;

  /// T32 owner freeze and full-state correction acceptance
  ///
  /// In vi, this message translates to:
  /// **'Chưa bắt đầu'**
  String get correctionNotStarted;

  /// T32 owner freeze and full-state correction acceptance
  ///
  /// In vi, this message translates to:
  /// **'Đang thi đấu'**
  String get correctionPlaying;

  /// T32 owner freeze and full-state correction acceptance
  ///
  /// In vi, this message translates to:
  /// **'Đã kết thúc'**
  String get correctionFinished;

  /// T32 owner freeze and full-state correction acceptance
  ///
  /// In vi, this message translates to:
  /// **'Đang time-out'**
  String get correctionTimeOut;

  /// T32 owner freeze and full-state correction acceptance
  ///
  /// In vi, this message translates to:
  /// **'Chờ xác nhận đổi bên'**
  String get correctionPendingEnds;

  /// T32 owner freeze and full-state correction acceptance
  ///
  /// In vi, this message translates to:
  /// **'Không gián đoạn'**
  String get correctionNoInterruption;

  /// T32 owner freeze and full-state correction acceptance
  ///
  /// In vi, this message translates to:
  /// **'Mốc bắt đầu gián đoạn'**
  String get correctionTimerStart;

  /// Final result submission status or confirmation label
  ///
  /// In vi, this message translates to:
  /// **'Kết quả trận / gửi kết quả'**
  String get resultTitle;

  /// Final result submission status or confirmation label
  ///
  /// In vi, this message translates to:
  /// **'Tổng số ván'**
  String get resultGames;

  /// Final result submission status or confirmation label
  ///
  /// In vi, this message translates to:
  /// **'Số ván thắng A – B'**
  String get resultGameWins;

  /// Final result submission status or confirmation label
  ///
  /// In vi, this message translates to:
  /// **'Đội thắng'**
  String get resultWinner;

  /// Final result submission status or confirmation label
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận toàn bộ tỷ số và đội thắng? Lệnh gửi sẽ được lưu cuối hàng đợi và khóa luồng chấm. Backend nhận đủ dữ liệu mới trả ACK; ACK chưa phải kết quả chính thức.'**
  String get resultSubmitConfirm;

  /// Final result submission status or confirmation label
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận gửi kết quả'**
  String get resultSend;

  /// Final result submission status or confirmation label
  ///
  /// In vi, this message translates to:
  /// **'Đã kết thúc cục bộ; chưa gửi kết quả'**
  String get resultLocal;

  /// Final result submission status or confirmation label
  ///
  /// In vi, this message translates to:
  /// **'Đã lưu lệnh gửi; chờ ACK từ Backend'**
  String get resultPending;

  /// Final result submission status or confirmation label
  ///
  /// In vi, this message translates to:
  /// **'Backend đã nhận; chờ xác nhận chính thức'**
  String get resultAcknowledged;

  /// Post-restore evidence intake; never automatically replays history
  ///
  /// In vi, this message translates to:
  /// **'Xuất bằng chứng sau khôi phục'**
  String get recoveryEvidence;

  /// Post-restore evidence intake; never automatically replays history
  ///
  /// In vi, this message translates to:
  /// **'Sao chép log đã ACK và chưa đồng bộ để Admin nhập vào trang đối soát. Nội dung có dữ liệu trận; chỉ chuyển cho Admin được phép. Không tự cộng lại điểm hoặc xóa dữ liệu trên máy.'**
  String get recoveryEvidenceHelp;

  /// Post-restore evidence intake; never automatically replays history
  ///
  /// In vi, this message translates to:
  /// **'Đã sao chép bằng chứng. Chuyển cho Admin để đối soát; giữ nguyên dữ liệu trên máy.'**
  String get recoveryEvidenceSent;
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
      <String>['en', 'vi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'vi':
      return AppLocalizationsVi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
