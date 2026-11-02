// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Pickle Referee';

  @override
  String get appDescription => 'Điều hành giải pickleball';

  @override
  String get languageLabel => 'Ngôn ngữ';

  @override
  String get languageVietnamese => 'Tiếng Việt';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageNotSaved =>
      'Chưa lưu được lựa chọn ngôn ngữ. Lựa chọn vẫn dùng được trong phiên này.';

  @override
  String get errorUnknown => 'Không thể hoàn thành yêu cầu. Vui lòng thử lại.';

  @override
  String errorReference(String id) {
    return 'Mã tham chiếu: $id';
  }

  @override
  String get prepTitle => 'Chuẩn bị trận';

  @override
  String get prepServer => 'Địa chỉ Backend';

  @override
  String get prepUsername => 'Tên đăng nhập';

  @override
  String get prepPassword => 'Mật khẩu';

  @override
  String get prepLogin => 'Đăng nhập';

  @override
  String get prepLogout => 'Đăng xuất';

  @override
  String get prepReload => 'Tải nhiệm vụ';

  @override
  String get prepReloaded => 'Đã tải danh sách nhiệm vụ từ server.';

  @override
  String get prepSessionNote =>
      'Dữ liệu trên máy thuộc tài khoản và thiết bị này. Phiên API và quyền offline là hai điều kiện riêng.';

  @override
  String get prepLogoutWarning =>
      'Đăng xuất và giữ nguyên dữ liệu chưa gửi trên máy? Đăng nhập mới tạo device binding mới; dữ liệu cũ cần được đối soát trước khi tiếp tục.';

  @override
  String get prepForget => 'Xóa thông tin đăng nhập cục bộ';

  @override
  String get prepForgetWarning =>
      'Chỉ xóa thông tin đăng nhập trên máy khi không thể đăng xuất qua server? Phiên server chưa bị thu hồi. Dữ liệu chấm được giữ nguyên; đăng nhập mới không tự chuyển quyền từ thiết bị cũ.';

  @override
  String get prepCancel => 'Hủy';

  @override
  String get prepConfirm => 'Xác nhận';

  @override
  String get prepEmpty => 'Chưa có nhiệm vụ đã tải. Kết nối và tải nhiệm vụ.';

  @override
  String get prepDownloaded => 'Có gói trên máy';

  @override
  String get prepNotDownloaded => 'Chưa đủ dữ liệu offline — cần tải gói trận.';

  @override
  String get prepBack => 'Danh sách nhiệm vụ';

  @override
  String get prepMatch => 'Mã trận';

  @override
  String get prepCourt => 'Sân';

  @override
  String get prepRound => 'Vòng';

  @override
  String get prepPlanned => 'Giờ dự kiến';

  @override
  String get prepRules => 'Cấu hình luật';

  @override
  String get prepState => 'Trạng thái';

  @override
  String get prepUnspecified => 'Chưa xác định';

  @override
  String get prepTeamA => 'Đội A';

  @override
  String get prepTeamB => 'Đội B';

  @override
  String get prepAccept => 'Nhận nhiệm vụ';

  @override
  String get prepDownload => 'Tải gói offline';

  @override
  String get prepCheckPackage => 'Kiểm tra gói với server';

  @override
  String get prepPermission => 'Quyền';

  @override
  String get prepExpires => 'Hết hạn UTC';

  @override
  String get prepOfflineNote =>
      'SETUP_ONLY chỉ cho chuẩn bị; cần EXECUTE_MATCH để bắt đầu. Có cache không đồng nghĩa quyền còn hiệu lực. Điểm chưa gửi không phải kết quả chính thức.';

  @override
  String get prepSavedPending =>
      'Đã lưu setup trên máy; chưa xác nhận server đã nhận. Kết nối rồi đồng bộ trước khi xin quyền chấm.';

  @override
  String get prepSetupAccepted =>
      'Đã có setup được server chấp nhận. Kiểm tra trạng thái trên máy trước khi tiếp tục.';

  @override
  String get prepSync => 'Đồng bộ';

  @override
  String get prepPending =>
      'Còn thao tác chờ hoặc chưa rõ kết quả. Thử lại đúng thao tác cũ; không đổi dữ liệu.';

  @override
  String get prepInspectLocal => 'Kiểm tra dữ liệu trên máy';

  @override
  String get prepLocalState => 'Trạng thái local';

  @override
  String get prepAcquire => 'Xin quyền chấm trên sân';

  @override
  String get prepAcquireConfirm =>
      'Đã kiểm tra đúng sân, đủ bốn VĐV và setup đúng thực tế? Yêu cầu online này sẽ giữ sân và tài nguyên theo quyền server.';

  @override
  String get prepStart => 'Bắt đầu trận';

  @override
  String get prepStartConfirm =>
      'Bắt đầu trận với setup đã xác nhận và câu hô 0–0–2? Chỉ báo đã lưu sau khi transaction thành công.';

  @override
  String get prepStarted =>
      'Đã lưu sự kiện bắt đầu trên máy, điểm 0–0–2. Có thể mở màn chấm trận.';

  @override
  String get prepConfirmMatch => 'Đã kiểm tra đúng trận, sân và điều lệ';

  @override
  String get prepPresent => 'Có mặt';

  @override
  String get prepTossWinner => 'Đội thắng tung xu / phương thức công bằng';

  @override
  String get prepTossChoice => 'Quyền đội thắng chọn';

  @override
  String get prepServe => 'Giao trước';

  @override
  String get prepReceive => 'Đỡ trước';

  @override
  String get prepEndA => 'Nửa sân END_A';

  @override
  String get prepEndB => 'Nửa sân END_B';

  @override
  String get prepDefer => 'Nhường quyền chọn';

  @override
  String get prepStartingA => 'VĐV starting server đội A';

  @override
  String get prepStartingB => 'VĐV starting server đội B';

  @override
  String get prepFirstServe => 'Đội thực tế giao trước';

  @override
  String get prepTeamAEnd => 'Nửa sân thực tế của đội A';

  @override
  String get prepPreview => 'Preview sân';

  @override
  String get prepFlip => 'Xoay góc nhìn';

  @override
  String get prepLeft => 'Ô trái';

  @override
  String get prepRight => 'Ô phải';

  @override
  String get prepServerPlayer => 'PHÁT';

  @override
  String get prepReceiverPlayer => 'ĐỠ';

  @override
  String get prepPositionNote =>
      'Trái/phải theo hướng từng đội nhìn về lưới. Hai thẻ biểu diễn hai nửa sân; xoay góc nhìn không thay quyền giao hoặc dữ liệu setup.';

  @override
  String get prepConfirmPreview =>
      'Đã đối chiếu đủ bốn VĐV, người phát/đỡ và hai nửa sân thực tế';

  @override
  String get prepSaveSetup => 'Lưu setup trên máy';

  @override
  String get prepAuthRequired =>
      'Phiên API cần đăng nhập lại; dữ liệu chấm trên máy vẫn được giữ.';

  @override
  String get prepGrantInvalid =>
      'Quyền không còn hợp lệ, hết hạn hoặc sai binding. Không tự cấp lại quyền.';

  @override
  String get prepIncomplete =>
      'Chưa đủ dữ liệu trận, bốn VĐV, luật hoặc sân để tiếp tục.';

  @override
  String get prepRevisionConflict =>
      'Dữ liệu server đã đổi. Cần đối soát thao tác đang chờ trước khi làm lại.';

  @override
  String get prepForbidden =>
      'Tài khoản hoặc thiết bị không có quyền với trận này.';

  @override
  String get prepInvalidSetup =>
      'Cần xác nhận trận, đủ bốn VĐV, chọn quyền/tung xu và preview nhất quán.';

  @override
  String get prepStorageError =>
      'Không lưu được thông tin đăng nhập an toàn. Dừng thao tác và đăng nhập lại.';

  @override
  String get prepFailure =>
      'Không thể hoàn thành. Kiểm tra kết nối hoặc bộ nhớ; dữ liệu chưa gửi được giữ nguyên.';

  @override
  String get prepPendingCount => 'Sự kiện chờ gửi';

  @override
  String get scoreTitle => 'Chấm trận';

  @override
  String get scoreOpen => 'Mở màn chấm trận';

  @override
  String get scoreCall => 'Câu hô điểm';

  @override
  String get scoreRallyA => 'Đội A thắng pha';

  @override
  String get scoreRallyB => 'Đội B thắng pha';

  @override
  String get scoreSaving => 'Đang lưu trên máy…';

  @override
  String get scoreNotSaved => 'Chưa lưu — dừng thao tác và thử lại';

  @override
  String get scoreReconcile => 'Cần đối soát — giữ nguyên dữ liệu';

  @override
  String get scorePending => 'Sự kiện chờ đồng bộ';

  @override
  String get scoreSynced => 'Đã đồng bộ';

  @override
  String get scoreRetry => 'Thử lại';

  @override
  String get scoreLoadFailed =>
      'Không khôi phục được trận; dữ liệu được giữ nguyên';

  @override
  String get scoreFinished => 'Kết thúc trên máy';

  @override
  String get scorePlaying => 'Đang chấm';

  @override
  String get scoreChangePending => 'Chờ xác nhận đổi sân';

  @override
  String get scoreTimeout => 'Time-out';

  @override
  String get scorePaused => 'Tạm dừng';

  @override
  String get scoreWinner => 'Đội thắng';

  @override
  String get scoreLocalOnly => 'Chưa là kết quả chính thức';

  @override
  String get courtLegalPositions => 'Ô hợp lệ để phát / đỡ';

  @override
  String get scoreCourtHelp =>
      'Tên và ô hiển thị là vị trí hợp lệ để phát/đỡ, không theo dõi di chuyển thực tế hoặc tự suy vị trí stacking. Mũi tên chỉ tuyến phát chéo tới người đỡ. Xoay góc nhìn không đổi sân vật lý, điểm hoặc quyền giao. Chỉ hai nút thắng pha ghi điểm qua engine; trạng thái mới xuất hiện sau khi lưu bền vững.';

  @override
  String get scoreOffline => 'Offline — sự kiện chờ';

  @override
  String get controlTimeoutA => 'Time-out A';

  @override
  String get controlTimeoutB => 'Time-out B';

  @override
  String get controlTimeoutConfirmA =>
      'Đội A yêu cầu time-out tiêu chuẩn? Chỉ trừ lượt sau khi lưu thành công.';

  @override
  String get controlTimeoutConfirmB =>
      'Đội B yêu cầu time-out tiêu chuẩn? Chỉ trừ lượt sau khi lưu thành công.';

  @override
  String get controlPause => 'Tạm dừng';

  @override
  String get controlReason => 'Lý do (ít nhất 3 ký tự)';

  @override
  String get controlResume => 'Xác nhận tiếp tục';

  @override
  String get controlResumeConfirm =>
      'Đã đối chiếu thời gian và tình trạng thực tế để tiếp tục? Khi đồng hồ chưa xác thực sau khởi động lại, cần đối chiếu thời gian bên ngoài. Hết giờ không tự tiếp tục trận.';

  @override
  String get controlConfirmEnds => 'Đã đổi sân thực tế';

  @override
  String get controlEndsConfirm =>
      'Cả hai đội đã thực sự đổi đầu sân? Chỉ đổi vị trí hai nửa sân sau khi lưu xác nhận; điểm, người phát và quyền giao giữ nguyên.';

  @override
  String get controlClockUnknown =>
      'Chưa xác thực đồng hồ — đối chiếu thời gian trước khi tiếp tục';

  @override
  String get controlPauseNoQuota =>
      'Tạm dừng riêng — không trừ time-out tiêu chuẩn';

  @override
  String get controlExpired => 'Hết giờ — cần xác nhận';

  @override
  String get controlLast15 => '15 giây cuối — trọng tài chủ động tiếp tục';

  @override
  String get controlQuotaNote =>
      'Lượt còn lại theo ván; tạm dừng/đổi sân không trừ lượt';

  @override
  String get controlSingleGameDone =>
      'Profile một ván đã hoàn tất; không có ván tiếp theo. Chưa xác nhận kết quả chính thức.';

  @override
  String get courtMoveTitle => 'Xác nhận chuyển sân';

  @override
  String get courtMoveRetry => 'Thử lại xác nhận chuyển sân';

  @override
  String get courtMoveNone => 'Chưa có yêu cầu chuyển sân hợp lệ.';

  @override
  String get courtMovePending =>
      'Cần hoàn tất xác nhận chuyển sân; đang khóa thao tác chấm.';

  @override
  String get courtMoveHelp =>
      'Chỉ xác nhận khi đã đến đúng sân đích. Ứng dụng phải có mạng và gửi hết dữ liệu; điểm, đội và lịch sử được giữ nguyên. Sân đích vẫn được kiểm tra lại lúc xác nhận.';

  @override
  String get courtMovePhysical =>
      'Tôi đã kiểm tra đúng sân đích và xác nhận tình trạng sân thực tế.';

  @override
  String get courtMoveDone => 'Đã chuyển sân và nhận quyền chấm mới';

  @override
  String get handoverTitle => 'Bàn giao bình thường';

  @override
  String get handoverIncoming => 'Yêu cầu nhận bàn giao';

  @override
  String get handoverNone => 'Chưa có yêu cầu bàn giao phù hợp.';

  @override
  String get handoverHelp =>
      'Máy cũ dừng tạo sự kiện và đồng bộ hết trước khi xác nhận. Sau đó tiếp tục khóa chấm cho đến khi bên nhận chấp nhận hoặc Admin hủy yêu cầu. Không xóa dữ liệu hay tự mở khóa khi mất mạng.';

  @override
  String get handoverRequested => 'Chờ máy cũ xác nhận';

  @override
  String get handoverPrepared => 'Máy cũ đã khóa và đồng bộ; chờ bên nhận';

  @override
  String get handoverCompleted => 'Đã chuyển quyền chấm';

  @override
  String get handoverCancelled => 'Admin đã hủy yêu cầu';

  @override
  String get handoverBlocked =>
      'Đang khóa chấm do bàn giao; cần đối chiếu trạng thái với server.';

  @override
  String get handoverPrepare => 'Đồng bộ và xác nhận bàn giao';

  @override
  String get handoverRefresh => 'Đối chiếu trạng thái bàn giao';

  @override
  String get handoverAccept => 'Chấp nhận trên thiết bị này / thử lại';

  @override
  String get handoverOldConsent =>
      'Tôi đồng ý dừng chấm và bàn giao sau khi đồng bộ hết dữ liệu.';

  @override
  String get handoverRecipientConsent =>
      'Chấp nhận trận trên thiết bị này từ mốc trạng thái đã đồng bộ? Chỉ chấm sau khi đã lưu snapshot và quyền mới thành công.';

  @override
  String get forcedTitle => 'Bàn giao và đối soát bắt buộc';

  @override
  String get forcedReview => 'Đang khóa quyền chấm để Admin đối soát';

  @override
  String get forcedEvidenceRetained =>
      'Dữ liệu chưa gửi được giữ nguyên làm bằng chứng; không tự cộng vào điểm chính thức.';

  @override
  String get forcedRecipientConsent =>
      'Tôi đã đối chiếu trạng thái Admin duyệt và xác nhận sân, đủ VĐV, trọng tài thực tế. Nhận quyền chấm trên thiết bị này sau khi lưu snapshot và quyền mới thành công?';

  @override
  String get controlUndo => 'Hoàn tác pha';

  @override
  String get controlReplay => 'Đánh lại pha';

  @override
  String get controlUndoHelp =>
      'Hoàn tác pha thắng gần nhất còn hiệu lực và khôi phục đầy đủ điểm, giao/đỡ, vị trí. Không vượt time-out, tạm dừng, đổi bên, bàn giao, sửa trạng thái hoặc kết thúc trận. Lịch sử vẫn được giữ.';

  @override
  String get controlReplayHelp =>
      'Ghi nhận đánh lại pha; không đổi điểm, người giao/đỡ hoặc vị trí.';

  @override
  String get controlOptionalReason => 'Lý do (không bắt buộc)';

  @override
  String get handoverAndCorrectionTitle => 'Bàn giao / sửa trạng thái';

  @override
  String get correctionTitle => 'Sửa trạng thái trận';

  @override
  String get correctionApproved => 'Admin đã duyệt; chờ nhận trạng thái mới';

  @override
  String get correctionHelp =>
      'Dừng chấm và đồng bộ hết trước khi xác nhận. Admin sẽ xem trước và duyệt trạng thái đầy đủ. Bạn nhận quyền mới trên chính thiết bị này trước khi chấm tiếp.';

  @override
  String get correctionRecipientConsent =>
      'Tôi đã đối chiếu toàn bộ trạng thái trước/sau với thực tế sân, VĐV và thời gian. Xác nhận áp dụng trạng thái Admin đã duyệt trên thiết bị này?';

  @override
  String get correctionBefore => 'Trước sửa';

  @override
  String get correctionAfter => 'Sau sửa';

  @override
  String get correctionAccept => 'Nhận trạng thái mới / thử lại';

  @override
  String get correctionNotStarted => 'Chưa bắt đầu';

  @override
  String get correctionPlaying => 'Đang thi đấu';

  @override
  String get correctionFinished => 'Đã kết thúc';

  @override
  String get correctionTimeOut => 'Đang time-out';

  @override
  String get correctionPendingEnds => 'Chờ xác nhận đổi bên';

  @override
  String get correctionNoInterruption => 'Không gián đoạn';

  @override
  String get correctionTimerStart => 'Mốc bắt đầu gián đoạn';

  @override
  String get resultTitle => 'Kết quả trận / gửi kết quả';

  @override
  String get resultGames => 'Tổng số ván';

  @override
  String get resultGameWins => 'Số ván thắng A – B';

  @override
  String get resultWinner => 'Đội thắng';

  @override
  String get resultSubmitConfirm =>
      'Xác nhận toàn bộ tỷ số và đội thắng? Lệnh gửi sẽ được lưu cuối hàng đợi và khóa luồng chấm. Backend nhận đủ dữ liệu mới trả ACK; ACK chưa phải kết quả chính thức.';

  @override
  String get resultSend => 'Xác nhận gửi kết quả';

  @override
  String get resultLocal => 'Đã kết thúc cục bộ; chưa gửi kết quả';

  @override
  String get resultPending => 'Đã lưu lệnh gửi; chờ ACK từ Backend';

  @override
  String get resultAcknowledged => 'Backend đã nhận; chờ xác nhận chính thức';

  @override
  String get recoveryEvidence => 'Xuất bằng chứng sau khôi phục';

  @override
  String get recoveryEvidenceHelp =>
      'Sao chép log đã ACK và chưa đồng bộ để Admin nhập vào trang đối soát. Nội dung có dữ liệu trận; chỉ chuyển cho Admin được phép. Không tự cộng lại điểm hoặc xóa dữ liệu trên máy.';

  @override
  String get recoveryEvidenceSent =>
      'Đã sao chép bằng chứng. Chuyển cho Admin để đối soát; giữ nguyên dữ liệu trên máy.';
}
