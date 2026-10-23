# PLAN — HỆ THỐNG ĐIỀU HÀNH GIẢI PICKLEBALL

> **Phiên bản:** 1.1 — 22/10/2026.  
> **Nguồn yêu cầu:** [requirement.md v1.1](requirement.md).  
> **Trạng thái:** Kế hoạch v1.1; đã khởi tạo metadata trạng thái/checkpoint theo mục 15. Chưa triển khai code, chưa cài môi trường, chưa chạy kiểm thử sản phẩm.  
> **Phạm vi bản cập nhật này:** Cập nhật `plan.md`, khởi tạo `docs/task-status.json`, `docs/task-history.jsonl`, `docs/handoff.md` và change record tại `docs/changes/`. `requirement.md` v1.1 được giữ nguyên. Các source, script, API, test và tài liệu phát hành khác vẫn là artifact dự kiến.  
> **Đối tượng:** Kiến trúc sư/người review, điều phối công việc và model triển khai năng lực thấp.  
> **Quy tắc:** Không dùng plan để tự đóng OPEN nghiệp vụ hoặc tự cấp quyền cài đặt/triển khai/phát hành.

## Mục lục

1. [Cách sử dụng và thứ tự ưu tiên](#1-cách-sử-dụng-và-thứ-tự-ưu-tiên)
2. [Baseline, phạm vi và quyết định còn mở](#2-baseline-phạm-vi-và-quyết-định-còn-mở)
3. [Kiến trúc và cấu trúc source bắt buộc](#3-kiến-trúc-và-cấu-trúc-source-bắt-buộc)
4. [Mô hình dữ liệu, trạng thái và bất biến](#4-mô-hình-dữ-liệu-trạng-thái-và-bất-biến)
5. [Hợp đồng API, event và scoring](#5-hợp-đồng-api-event-và-scoring)
6. [Convention, i18n, bảo mật và kiểm tra kiến trúc](#6-convention-i18n-bảo-mật-và-kiểm-tra-kiến-trúc)
7. [Hợp đồng các script môi trường dự kiến](#7-hợp-đồng-các-script-môi-trường-dự-kiến)
8. [Quy trình bắt buộc khi giao task](#8-quy-trình-bắt-buộc-khi-giao-task)
9. [Danh mục task và dependency graph](#9-danh-mục-task-và-dependency-graph)
10. [Cổng nghiệm thu và truy vết](#10-cổng-nghiệm-thu-và-truy-vết)
11. [Đặc tả chi tiết đồng bộ, quyền ghi, kết quả và realtime](#11-đặc-tả-chi-tiết-đồng-bộ-ownership-kết-quả-và-realtime)
12. [Đặc tả bảng, nhánh, lịch và can thiệp khi giải chạy](#12-đặc-tả-bảng-nhánh-lịch-và-chỉnh-thủ-công-khi-running)
13. [Cài đặt Windows, vận hành LAN và hướng dẫn sử dụng](#13-cài-đặt-môi-trường-và-hướng-dẫn-sử-dụng-windowslan)
14. [Phục hồi, kiểm tra hoàn tất và nguồn tham khảo](#14-phục-hồi-kiểm-tra-hoàn-tất-và-nguồn-tham-khảo)
15. [Trạng thái task, checkpoint và tiếp tục công việc](#15-trạng-thái-task-checkpoint-và-tiếp-tục-công-việc)
16. [Phạm vi ảnh hưởng và chống regression](#16-phạm-vi-ảnh-hưởng-và-chống-regression)
17. [Chạy liên tục và điều kiện dừng bắt buộc](#17-chạy-liên-tục-và-điều-kiện-dừng-bắt-buộc)
18. [Prompt khởi chạy và tiếp tục](#18-prompt-khởi-chạy-và-tiếp-tục)

## 1. Cách sử dụng và thứ tự ưu tiên

### 1.1. Thứ tự ưu tiên

1. Hướng dẫn hệ thống/quyền công cụ và yêu cầu trực tiếp hiện tại của người dùng.
2. Quyết định mới được người dùng xác nhận rõ, có ghi lại nguồn/ngày/phạm vi.
3. Các yêu cầu đã chốt trong `requirement.md`, bao gồm bổ sung v1.1.
4. Quyết định kiến trúc đã được review cho task tương ứng.
5. Baseline kỹ thuật và convention trong plan này.
6. Hướng dẫn thư viện, ví dụ và tài liệu tham khảo.

Nếu thấy mâu thuẫn: ghi ID, đoạn mâu thuẫn và task bị ảnh hưởng. Trong autorun, khi task được chọn chưa rõ hoặc cần quyết định thì checkpoint và dừng toàn lượt theo mục 17; không chuyển sang task độc lập. Không sửa requirement để hợp thức hóa implementation. Không diễn giải chỉ dẫn trong file tải về thành quyền thao tác máy, phát hành hoặc gửi dữ liệu cho người khác.

### 1.2. Ý nghĩa ràng buộc

- **MUST/BẮT BUỘC:** phải đáp ứng để task qua nghiệm thu.
- **MUST NOT/CẤM:** vi phạm thì task không được tích hợp.
- **OPEN gate:** chưa có quyết định thì không thực hiện phần nghiệp vụ phụ thuộc. Nếu gate xuất hiện trong task đã được chọn của autorun thì dừng toàn lượt. Phần độc lập chỉ được làm trong lượt khác có phạm vi người dùng cho phép; không skip blocker trong cùng lượt.
- **Baseline kỹ thuật:** phương án thiết kế của plan, không được model tự thay. OPEN-10 vẫn cần được xác nhận trước bootstrap triển khai.
- **Đề xuất chờ duyệt:** chưa được coi là người dùng đã chọn; phải đưa vào sổ quyết định trước khi dùng làm hành vi sản phẩm.

Plan không thể tự cưỡng chế hành vi model chỉ bằng văn bản. Gói T-06 phải biến ràng buộc thành task manifest, kiểm tra file/import/schema/fixture, cùng review độc lập. Trước khi công cụ này tồn tại, người điều phối thực hiện kiểm tra tương ứng bằng tay; không báo có enforcement tự động.

### 1.3. Cách đọc tối thiểu cho executor

Khi bắt đầu hoặc tiếp tục: đọc `docs/task-status.json` → `docs/handoff.md` đúng state revision → checkpoint đang dở → common rules áp dụng → task manifest, dòng task ở mục 9, requirement/spec/contract/fixture liên quan. Trong phiên/context mới, hoặc khi common rules thay đổi/không còn đủ trong context, phải đọc lại các quy tắc mục 1, ranh giới mục 3, convention mục 6, quy trình mục 8 và mục 15–17; không tin một cờ “đã đọc” của phiên cũ. Sau đó chỉ đọc source trong phạm vi task/consumer bị ảnh hưởng, mở rộng khi có căn cứ. Không mặc định đọc lại toàn repo hay hai tài liệu dài cho mỗi task. Chi tiết lazy resume và kiểm fingerprint ở mục 15. Không chạy lại migration/seed/install chỉ vì mất ngữ cảnh.

**Làm rõ ưu tiên v1.1:** Yêu cầu trực tiếp mới của người dùng về dừng chờ quyết định được áp dụng cho autorun. Câu EXEC-05 trong requirement v1.1 về “chỉ dừng phần phụ thuộc” không cho phép vượt stop latch của lượt tự động. Các câu “phần vẫn làm được” trong bảng OPEN mô tả khả năng giao phần độc lập ở lượt được cho phép khác; không phải quyền tự chạy tiếp sau blocker. Các quy tắc OPS-06 về trận độc lập tiếp tục vận hành là hành vi sản phẩm, giữ nguyên.

## 2. Baseline, phạm vi và quyết định còn mở

### 2.1. Kết quả sản phẩm P0

Chạy trọn giải đánh đôi Side-out trên Windows/LAN: tạo nhiều nội dung, đăng ký đội, vòng tròn, xếp hạng theo policy đã duyệt, nhánh theo cấu hình, lịch/sân/trọng tài, Mobile setup và chấm offline, Dashboard nội bộ, xác nhận/sửa kết quả có kiểm soát. Việt/Anh mặc định Việt; có hướng dẫn cài đặt, sử dụng và khôi phục.

Không triển khai scoring thứ hai, singles, Swiss, public Live Score/TV app, đăng ký/thanh toán online, dịch vụ trả phí, VPS/domain, AI API, microservices hoặc OR-Tools trong P0. P1/LATER giữ nguyên theo requirement §16/17; workflow forfeit/chấn thương đầy đủ không được lén đưa vào P0.

### 2.2. Baseline công nghệ

| Thành phần | Baseline của plan | Quy tắc |
|---|---|---|
| Mobile | Flutter stable + Dart bundled, Android trước | Native; không dùng Flutter Web/PWA thay thế |
| Mobile data/state | Drift/SQLite + Riverpod | Drift quản lý ghi bền vững; Riverpod không phải nguồn dữ liệu bền vững |
| Backend | Python + FastAPI | Modular Monolith; không tách sync/scoring thành server riêng |
| ORM/migration | SQLAlchemy + Alembic | Một mô hình session/transaction được chọn trong skeleton; không tự pha sync/async theo task |
| Server database | PostgreSQL local | Chỉ backend truy cập; không đổi backend test thành SQLite |
| Web | React + TypeScript + Vite | Dashboard cùng `web-admin/` |
| Web UI/data | Tailwind, shadcn/ui, TanStack Query | Query cache không sở hữu logic kết quả/nhánh |
| Giao tiếp | REST JSON + WebSocket Dashboard | Scoring upload không phụ thuộc WebSocket liên tục |
| Repo/runtime | Git monorepo; chạy trực tiếp Windows | Docker không bắt buộc; không cloud |

Đây là baseline thiết kế theo hướng đã trao đổi. OPEN-10 chưa tự chuyển sang ĐÃ CHỐT. Khi bắt đầu triển khai, T-02 ghi xác nhận stack; T-04 kiểm tương thích và khóa exact version. Không dùng bản beta/RC chỉ vì số phiên bản lớn hơn.

### 2.3. Quyết định OPEN và phạm vi chặn

| OPEN | Đầu ra cần có | Chặn phần nào | Phần vẫn làm được |
|---|---|---|---|
| OPEN-01 | Xác nhận có/không scoring mới nếu có yêu cầu sau này | Không chặn P0 Side-out | Toàn bộ P0 hiện tại |
| OPEN-02/03 | Format P0, target từng game, biến thể win-by/cap nếu có | Profile vận hành, bộ fixture format cuối | Engine theo contract cấu hình; không bật biến thể |
| OPEN-04 | Ai submit/confirm, quy trình một/hai bước | T-46 và nghiệm thu auto-advance | Upload, kiểm chứng, pending result |
| OPEN-05 | Tie-break theo thứ tự, đồng hạng, Lucky Loser, mẫu play-off/BYE | Công bố qualification/mẫu nhánh cụ thể | Pairing, DAG, provisional/unresolved standings |
| OPEN-06 | Có áp dụng tách cùng bảng đến chung kết và ưu tiên nào | Cam kết ràng buộc nhánh đó | Validator khả thi, cảnh báo |
| OPEN-07 | Điều lệ thay người/đội, bỏ cuộc, xử thua | Ngoại lệ liên quan | Tạm dừng, ghi nhận yêu cầu can thiệp; không tự quyết thắng |
| OPEN-08 | Sân/trận/thiết bị đồng thời và mục tiêu độ trễ | T-62 ký nghiệm thu hiệu năng | Thiết kế giao dịch, đo baseline |
| OPEN-09 | Android mục tiêu, màn hình tối thiểu, orientation | T-29/32 nghiệm thu layout cuối | Responsive và test thiết bị đã có, ghi là tạm |
| OPEN-10 | Xác nhận baseline stack | Cài toolchain/khởi tạo code theo baseline | Lập tài liệu và kiểm tra read-only |
| OPEN-11 | Nhu cầu iOS và nguồn macOS/Xcode | Build/ký/phát hành iOS | Giữ source Flutter có khả năng iOS |
| OPEN-12 | Ngoài LAN/remote access | Thiết kế vận hành ngoài LAN | P0 LAN |
| OPEN-13 | Lưu giữ, nơi backup, mã hóa, xóa dữ liệu | Retention/xóa tự động và SLA backup | Backup thủ công có đích truyền rõ, restore thử |
| OPEN-14 | Thời lượng, nghỉ tối thiểu, ưu tiên lịch | Cam kết chất lượng lịch theo phút | Manual schedule, pairing, kiểm tra có/không đủ dữ liệu |
| OPEN-15 | Undo qua ranh giới vật lý/game/result; quyền correction/biên bản | Hành vi chưa được chốt của T-31/32/48/49 | Log append-only, preview, correction framework |
| OPEN-16 | Hạn quyền offline, phiên API hết hạn, thẩm quyền forced handover | Chính sách cấp/thu hồi cuối của T-23/27 | Epoch, giữ queue, phát hiện conflict |

Mỗi quyết định tương lai có: `decision_id`, trạng thái, nguồn xác nhận, ngày, người duyệt, giá trị, yêu cầu/task liên quan. Không dùng giá trị config rỗng rồi âm thầm fallback điều lệ. Chưa chốt policy thì backend trả `POLICY_NOT_CONFIGURED` tại hành vi cần policy; UI giải thích phần thiếu.

## 3. Kiến trúc và cấu trúc source bắt buộc

### 3.1. Luồng kết nối

```mermaid
flowchart LR
  subgraph Phone[Android trọng tài]
    UI[Flutter UI] --> APP[Application]
    APP --> DE[Dart Engine]
    APP --> SQL[Drift / SQLite + Outbox]
  end
  subgraph Laptop[Windows]
    WEB[React Admin + Dashboard] -->|REST| API[FastAPI / Application]
    API --> PE[Python Engine]
    API --> PG[PostgreSQL]
    PG --> OB[Notification Outbox]
    OB -->|WebSocket| WEB
  end
  SQL -->|REST upload / ACK| API
```

Điện thoại phải chấm không chờ mạng sau commit local. Backend quyết định accepted history và official result. Dashboard không suy điểm chưa gửi. Cài dependency lần đầu có thể cần Internet; runtime P0 sau chuẩn bị không được phụ thuộc Internet.

### 3.2. Cây thư mục mục tiêu

Trong cây mục tiêu, chỉ hai tài liệu gốc và các metadata được đánh dấu ĐÃ KHỞI TẠO đã có. Các source/thư mục còn lại là dự kiến. Chỉ tạo khi task cần; không phát sinh cả khung rỗng hoặc placeholder ngoài task.

```text
pick_refree/
  requirement.md
  plan.md
  AGENTS.md                         # T-05 tạo sau khi được giao triển khai
  .gitignore
  .editorconfig
  backend/
    pyproject.toml
    <lockfile đã chọn>
    alembic.ini
    migrations/versions/
    src/pickle_referee/
      main.py
      bootstrap/                    # wiring/config/lifespan
      shared/                       # ID, time, error, transaction abstraction
      modules/
        auth/
        tournaments/
        registrations/
        competitions/               # groups, standings, brackets
        scheduling/
        referees/
        matches/
        sync/
        results/
        dashboard/
        audit/
      scoring/                      # pure domain engine, không IO
    tests/unit/
    tests/integration/
    tests/contract/
    tests/architecture/
  mobile/
    pubspec.yaml
    pubspec.lock
    lib/
      app/                          # routing, theme, locale, composition
      core/                         # config, auth session, error adapters
      scoring/                      # pure Dart
      data/local/                   # Drift, migrations, transactions
      data/remote/                  # generated API, upload transport
      application/                  # local commands, sync worker
      features/auth/
      features/assignments/
      features/match_setup/
      features/scoring/
      features/settings/
      l10n/
    test/scoring/
    test/data/
    test/application/
    test/widget/
    integration_test/
  web-admin/
    package.json
    package-lock.json               # npm là baseline; không thêm lockfile khác
    src/
      app/
      api/generated/
      api/adapters/
      features/auth/
      features/tournaments/
      features/registrations/
      features/competitions/
      features/scheduling/
      features/referees/
      features/results/
      features/dashboard/
      components/ui/
      i18n/
    tests/
  contracts/
    api/openapi.json                # export; không sửa tay
    scoring/spec.md                 # đặc tả hành vi chuẩn được review
    scoring/state.schema.json
    scoring/fixtures/
    events/                         # export schema theo type/version
    fixtures/sync/
    policies/                       # ví dụ đã ghi rõ trạng thái, không ngầm là điều lệ
    task-manifests/
  docs/
    task-status.json                # ĐÃ KHỞI TẠO: snapshot trạng thái hiện hành
    task-history.jsonl              # ĐÃ KHỞI TẠO: audit append-only
    handoff.md                      # ĐÃ KHỞI TẠO: tóm tắt theo state revision
    changes/                        # ĐÃ KHỞI TẠO: impact/change records
    checkpoints/                    # tạo khi có task đang làm cần checkpoint chi tiết
    decisions/
    glossary.md
    state-transitions.md
    toolchain.lock.md
    setup-windows.md
    development.md
    user-admin.md
    user-referee.md
    operations.md
    troubleshooting.md
    verification/
  infra/
    env/*.env.example
    scripts/
    validation/
  work/                             # nháp phục vụ soạn tài liệu; không runtime/source contract
```

Một backend module có các lớp `domain`, `application`, `infrastructure`, `api` khi cần. Không ép tạo file rỗng cho mọi lớp. Code một module không được import ORM/internal repository của module khác để sửa dữ liệu lén; gọi application interface được công bố. Vòng phụ thuộc module bị cấm.

### 3.3. Quyền sở hữu

| Chủ sở hữu | Được quyết định | Không được làm |
|---|---|---|
| Auth | Session, RBAC, scoped permission | Tin actor/device client tự khai |
| Tournaments/Registrations | Giải, nội dung, Player, TeamRegistration | Sửa snapshot trận đã khóa bằng CRUD |
| Competitions | Pairing, ranking policy, bracket DAG/slot | Tính lại điểm rally hoặc tự chốt tie-break |
| Scheduling/Referees | Lịch, planned booking, assignment | Coi assignment đồng nghĩa writer ownership |
| Matches application | Một cửa nhận mọi mutation nền chấm | Cho route/correction/Sync ghi trực tiếp mỗi nơi một kiểu |
| Scoring | Chuyển state thuần, validator luật | Database, HTTP, Riverpod, React, thời gian ẩn |
| Sync | Protocol upload, receipts, replay verification | Last-write-wins hoặc tự sửa payload |
| Results | Submit/confirm/version/correction | Nhận score summary client như sự thật |
| Dashboard | Projection đọc + freshness | Tính standing/result từ cache tùy ý |
| Audit/Operations | Nhật ký và vận hành | Xóa event để sửa lỗi |

`shared/` không phải nơi gom mọi nghiệp vụ. Scoring đặc thù không chuyển vào shared để né import boundary.

## 4. Mô hình dữ liệu, trạng thái và bất biến

### 4.1. Định danh và scope

- UUID v4 cho entity/event do client hoặc server tạo; ID không có ý nghĩa nghiệp vụ, không dùng timestamp ID để xếp event.
- Dùng `Division` cho nội dung thi đấu; `MatchEvent` cho sự kiện; không dùng cùng tên `Event` cho hai nghĩa.
- Player có ID ổn định; tư cách tham dự và TeamRegistration thuộc nội dung. Không cấm một VĐV dự nhiều nội dung bằng unique toàn giải.
- Foreign key liên quan phải cùng tournament/division hợp lệ; dùng composite FK khi phù hợp, phần không thể biểu đạt bằng constraint kiểm trong transaction application.
- Mỗi đôi có đúng hai player khác nhau. Thiết kế dữ liệu P0 theo doubles; không mở rộng đội hình tùy ý cho môn khác.
- Khóa snapshot participants và luật khi checkout offline; thay nền đó phải thu hồi/đổi ownership trước. Lúc bắt đầu ghi rõ snapshot chính xác đã dùng.
- Sửa tên hồ sơ không được thay đội hình lịch sử; chính sách hiển thị tên hiện tại so với tên trên biên bản được định nghĩa tại DTO, không tùy màn hình.

### 4.2. Nhóm dữ liệu

| Nhóm | Đối tượng | Tính chất |
|---|---|---|
| Gốc quản lý | Tournament, Division, Player, TeamRegistration, Court | CRUD có revision/audit theo tác động |
| Cấu trúc | Group, GroupMembership, Bracket, BracketSlot | Có phiên bản cấu trúc và điều lệ |
| Điều phối | ScheduleEntry, CourtOccupancy, ResourceReservation, RefereeAssignment | Planned khác actual; quyền start offline giữ tài nguyên hiện tại |
| Nền trận | Match, ParticipantsSnapshot, RulesSnapshot, GameSetup | Bất biến theo phiên chấm; can thiệp qua command |
| Lịch sử | AcceptedMatchEvent, CandidateEvidence, SyncReceipt | Accepted append-only; candidate không đồng nghĩa accepted |
| Trạng thái nhanh | MatchStateSnapshot | Cache từ spec/version/event head xác định |
| Quyền | WriterOwnership, OfflineGrant | Có epoch, scope, điều kiện cấp/thu hồi |
| Kết quả | MatchResultVersion | Một phiên bản chính thức hiện hành |
| Tính toán | StandingProjection, SlotResolution | Có source revisions, policy version, trạng thái unresolved |
| Vận hành | AuditLog, ConflictRecord, NotificationOutbox, ServerRecoveryGeneration | Bằng chứng/phục hồi, không tính điểm tùy ý |

### 4.3. Các trục trạng thái độc lập

| Trục | Enum đề xuất | Quy tắc |
|---|---|---|
| Tournament lifecycle | DRAFT, PREPARING, RUNNING, COMPLETED | RUNNING không khóa mọi edit |
| Match lifecycle | NOT_STARTED, IN_PROGRESS, FINISHED | FINISHED không đồng nghĩa official |
| Game phase | SETUP, READY, PLAYING, FINISHED | Chuyển game phải setup hợp lệ |
| Interruption | NONE, PAUSED, TIMEOUT, CHANGE_ENDS_PENDING, BETWEEN_GAMES | Không làm biến mất lifecycle |
| Device sync | SYNCED, PENDING, SYNCING, CONFLICT | Là trạng thái thiết bị; không gửi làm official score |
| Result | NONE, SUBMITTED, AWAITING_APPROVAL, CONFIRMED, CORRECTION_REQUIRED | OPEN-04 quyết định người được chuyển |
| Ownership | UNASSIGNED, OWNED, REVOKED, HANDOVER_REVIEW | Gắn epoch và thiết bị/xác thực |
| Dependency | CURRENT, UNRESOLVED, INVALIDATED, CONFLICT | Dùng cho standing/slot/nguồn trận |

Bảng chuyển trạng thái đầy đủ có precondition, actor, dữ liệu bắt buộc, event, state sau, mã lỗi và tác động queue. Một tên enum không được mang hai nghĩa. Các tổ hợp bất hợp lệ phải bị kiểm tra tự động; ví dụ kết quả CONFIRMED nhưng nguồn lịch sử đang tranh chấp không được dùng để mở trận phụ thuộc.

### 4.4. Bất biến bắt buộc

1. Một accepted event ID chỉ gắn một nội dung bất biến; một sequence chính thức trong trận chỉ có một event.
2. Accepted sequence liên tục; không reset giữa game, reconnect hoặc handover. Candidate epoch cũ có sequence đụng nhau chỉ nằm ở evidence, không nằm chung accepted stream.
3. Một writer epoch được server công nhận tại một thời điểm; không tự chuyển quyền vì heartbeat im lặng.
4. Chỉ đội đang giao có thể tăng điểm từ `RALLY_WON` thông thường; UI gửi đội thắng pha, không gửi lệnh +1.
5. Server thuộc serving team, receiver thuộc đối thủ; starting server thuộc đúng đội/game.
6. Game finished không nhận thêm rally; match finished không quay lại chơi nếu không có workflow mở lại hợp lệ.
7. Vị trí danh nghĩa được suy từ starting server và điểm; không suy vị trí chiến thuật/stacking thực tế.
8. Đổi đầu sân vật lý và flip UI là hai thao tác khác nhau; flip không ghi MatchEvent.
9. Kết quả local/pending không làm nguồn đi tiếp.
10. Standing/slot dùng đúng source/policy version. Slot không rõ đội không phải BYE.
11. Manual override không bị job tự động ghi đè; nguồn không còn hợp lệ thì đánh dấu cần review.
12. Participant/rule snapshot của trận đã khóa/checkout/đang chơi không bị sửa từ CRUD cha.
13. Kiểm tra dependency/start/correction và mutation liên quan phải cùng boundary khóa; không dựa vào preview/UI cũ.
14. Không có transaction phân tán xuyên hai database; local commit, server commit và ACK là các bước có thể gián đoạn.
15. UTC timestamp không thay thế sequence; locale không sửa ID, luật, điểm hoặc thứ tự sự kiện.

### 4.5. Phân biệt revision

| Trường | Ý nghĩa |
|---|---|
| `row_revision` | Optimistic concurrency của bản ghi CRUD cụ thể |
| `match_revision` | Revision nền/trạng thái trận được backend chấp nhận; tăng một lần mỗi transaction mutation nền, không dự đoán từ số event |
| `event_seq` | Thứ tự global trong accepted match stream |
| `writer_epoch` | Phiên quyền ghi; tăng khi handover/thu hồi/can thiệp ngoài owner |
| `ruleset_version`, `engine_spec_version` | Phiên bản hợp đồng luật và chuyển state |
| `result_version` | Các lần xác nhận/sửa kết quả |
| `standing_revision`, `bracket_revision`, `schedule_revision` | Phiên bản projection/cấu trúc/lịch tương ứng |
| `recovery_generation` | Thế hệ server sau quy trình restore có đối soát; có trong grant/snapshot/upload/receipt, không đổi qua restart bình thường |

Không gộp revision toàn giải cho mọi rally. Không coi `event_seq == match_revision`. Model không tự đổi nghĩa trường giữa request, SQLite và PostgreSQL.

## 5. Hợp đồng API, event và scoring

### 5.1. Nguồn sự thật của contract

- API DTO và event payload dùng typed schema backend; export OpenAPI/JSON Schema vào `contracts/` bằng bước sinh có kiểm tra diff.
- Client TS/Dart được sinh/kiểm chứng theo export này; công cụ sinh được thử với union/nullable/enum/error trước khi khóa.
- `contracts/scoring/spec.md` là đặc tả hành vi chuẩn có reviewer; engine Python/Dart là hai bản hiện thực, không bản nào tự làm oracle.
- Fixture expected được tạo/review độc lập từ đặc tả và nguồn luật, không copy output engine đang viết để làm chuẩn.
- Không sửa generated files. Thay contract cần task chuyên biệt: schema → export → regenerate → compatibility tests → hai client.
- Schema lưu bền vững có version riêng; API version không tự cho phép đọc mọi event cũ. Chưa hỗ trợ version phải trả lỗi rõ trước bắt đầu hoặc sync, giữ nguyên dữ liệu.

### 5.2. API dự kiến

Các route sau là danh mục thiết kế, chưa có endpoint chạy. T-08 khóa chính xác path, DTO, quyền và error trước khi client triển khai.

| Nhóm | Hành vi cần có | Mutation condition |
|---|---|---|
| `/api/v1/auth/*` | Login/session/logout, me, đăng ký thiết bị | Không anonymous write; không public self-signup ngoài phạm vi |
| `/api/v1/tournaments/*` | Giải, division, cấu hình | Scoped quyền + expected revision |
| `/api/v1/divisions/*` | Players/teams/groups/bracket/schedule | Cùng scope, kiểm lock/impact |
| `/api/v1/referees/*` | Tài khoản, assignment | Không tự có writer grant |
| `/api/v1/matches/{id}/offline-package` | Checkout snapshot + ownership grant | Actor/device đúng quyền, participants resolved |
| `/api/v1/matches/{id}/events:upload` | Upload ordered candidates, receipt/ACK | Epoch + anchor + sequence + replay verification |
| `/api/v1/matches/{id}/snapshot` | Snapshot accepted và metadata đối soát | Không ghi đè local pending |
| `/api/v1/matches/{id}/ownership/*` | Handover/revoke/forced review | Quyền được duyệt + revision + lý do |
| `/api/v1/matches/{id}/result/*` | Submit, confirm, correction preview/apply | End boundary, official policy, locks |
| `/api/v1/dashboard/*` | Snapshot scoped, freshness | Không công khai; có source/cursor |
| `/api/v1/realtime` | Subscription Dashboard | Xác thực, scope, recovery/cursor |

CRUD idempotency cho create/command quan trọng có request ID/receipt với scope và payload ổn định. `expected_revision` bắt buộc khi sửa đối tượng có thể cạnh tranh. Không có endpoint `PATCH current_score` cho phép bỏ qua Match application.

### 5.3. Response lỗi chuẩn

Contract lỗi có `code`, `message_key`, `params`, `correlation_id`, `details` typed. Khi conflict có revision/source hiện tại an toàn để client tải lại; không lộ dữ liệu ngoài quyền.

Các nhóm mã cần khóa: `AUTH_REQUIRED`, `FORBIDDEN`, `VALIDATION_FAILED`, `REVISION_CONFLICT`, `POLICY_NOT_CONFIGURED`, `MATCH_NOT_OFFLINE_READY`, `OWNERSHIP_REVOKED`, `MISSING_SEQUENCE`, `EVENT_ID_PAYLOAD_MISMATCH`, `INVALID_TRANSITION`, `UNSUPPORTED_VERSION`, `DEPENDENCY_LOCKED`, `RECOVERY_RECONCILIATION_REQUIRED`, `REANCHOR_REQUIRED`, `LOG_SEALED`, `IDEMPOTENCY_KEY_REUSED`, `IMPACT_PREVIEW_STALE`, `RESET_REQUIRED`. Mã ACK `ACCEPTED`/`DUPLICATE` không phải mã lỗi. Trạng thái nghiệp vụ `UNRESOLVED`/`NEEDS_REVIEW` khác mã lỗi HTTP.

Mã ổn định độc lập vi/en. HTTP 401 yêu cầu xác thực lại để sync, không xóa queue hay ngăn việc chấm offline còn grant hợp lệ. Không retry tự động vô hạn lỗi quyền/luật; lỗi mạng/5xx dùng backoff có jitter.

### 5.4. Các loại hành động trận

| Loại | Payload nghiệp vụ tối thiểu | Quy tắc |
|---|---|---|
| Điểm danh/setup | Player ID, lựa chọn trước trận, starting server từng đội, đầu sân | Kiểm đủ bốn người, hợp lệ theo game và quyền |
| `GAME_STARTED` | Game setup snapshot đã xác nhận | Đầu mỗi game theo chuẩn scoring đã chốt |
| `RALLY_WON` | Winning team ID | Engine quyết định tăng điểm/chuyển lượt/side-out |
| `REPLAY_RECORDED` | Lý do nếu có | Đánh lại pha, không đồng nghĩa kỹ thuật replay event log |
| `TIMEOUT_STARTED/ENDED` | Đội, loại, mốc thời gian, xác nhận | Chuẩn tách y tế/trọng tài/đổi sân; hết giờ chỉ nhắc |
| `PAUSE_STARTED/ENDED` | Lý do, mốc và xác nhận | Không tự đoán đội thắng khi sự cố |
| `END_CHANGE_CONFIRMED` | Game, lý do/mốc, đầu sân trước/sau | Xác nhận đổi thực tế, không sửa quyền giao/điểm |
| `UNDO_APPLIED` | Target event ID, reason/permission khi cần | Append-only; quy tắc target/boundary theo OPEN-15 |
| `STATE_CORRECTION_APPLIED` | Trạng thái coherent được kiểm chứng, lý do, nguồn đối soát | Không là patch tùy ý từng trường; đi qua cùng Match application |
| Gửi kết quả | Final accepted/local event boundary và xác nhận | Backend kiểm đủ log; đóng stream thường |

Tên/cấu trúc cuối khóa ở T-08. Event finish game/match nên là kết quả xác định từ action, không thêm một lệnh độc lập có thể mâu thuẫn với rally kết thúc. Nếu ghi derived notification thì không được áp dụng lại scoring khi nhận notification.

### 5.5. Engine thuần và hệ tọa độ

Input engine = rules snapshot + state trước + event typed + dữ liệu thời gian tường minh nếu cần. Output = state sau + lỗi domain hoặc thông tin nhắc dẫn xuất. Không IO, không ORM/Widget/Riverpod/React, không random/time ẩn.

`RIGHT/LEFT` theo hướng từng đội nhìn lưới; `END_A/END_B` là đầu sân vật lý; `view_rotation` là preference cục bộ. Server RIGHT nhận bởi receiver RIGHT đối phương là chéo theo hình học; không tự đổi thành LEFT. Thứ tự player1/player2 hoặc cách vẽ màn hình không xác định starting server/S1.

Đặc tả fixture phải đối chiếu requirement §9/AC-12…20, gồm: đầu game, hai lựa chọn giao đầu/starting server, parity mỗi đội, S1/S2, nhiều side-out, receiver, hết game, các format đã được duyệt, timeout, đổi sân, Replay, Undo/correction và đầu game kế tiếp. Mỗi bước so đầy đủ field, không chỉ score cuối; so cấu trúc typed chuẩn, không phụ thuộc thứ tự key JSON hay chuỗi locale.

Undo không tự quay lại vị trí vật lý hoặc thời gian đã trôi. T-31 chờ quyết định target/boundary; T-32 có correction coherent, preview và quyền. Hệ thống phải có đường tạm dừng/yêu cầu hỗ trợ cho ngoại lệ chưa hỗ trợ, không tự cho điểm/cho thắng.

## 6. Convention, i18n, bảo mật và kiểm tra kiến trúc

### 6.1. Convention chung

| Hạng mục | BẮT BUỘC |
|---|---|
| Python | PEP-style `snake_case`, type annotations cho public interfaces; formatter/linter đã khóa |
| Dart | `lowerCamelCase` code, analyzer strict theo baseline; tên file `snake_case.dart` |
| TS/React | TypeScript strict, không dùng `any` để né contract; component PascalCase |
| Wire JSON | `snake_case`; adapters ánh xạ sang convention client; không đổi theo locale |
| Enum | UPPER_SNAKE_CASE, contract quản lý; không rải magic strings |
| Giá trị rỗng | Optional/null có nghĩa rõ trong schema; không dùng `0`, chuỗi rỗng hoặc tên `TBD` thay team ID |
| Thời gian | ISO 8601 UTC trên wire, UTC trong DB; timezone giải cấu hình riêng |
| Khoảng lịch | Khoảng nửa mở `[start,end)`; missing end/duration là UNKNOWN, không tự an toàn |
| Điểm | Integer theo team ID; không dùng vị trí màn hình A/B làm ID |
| Secret | Env/secure store, không commit, log hoặc đặt vào URL |
| Comment | Giải thích invariant/lý do khi cần; không dùng comment thay validator |
| Exception | Không nuốt lỗi bằng catch-all rồi trả thành công/score mặc định |
| Log | Có correlation ID, match ID/revision khi cần; không log password/session/offline grant secret |
| Migration | Forward revision rõ; không sửa migration đã áp dụng, không auto drop/recreate để chữa lỗi |
| Generated | Export/regenerate có diff; không edit tay |
| Test data | Synthetic, tách database thật; không copy dữ liệu cá nhân thật vào fixtures |

Một package manager cho mỗi source. npm là lựa chọn web của plan; backend chọn một công cụ lock trong T-04 và khóa vào toolchain document; Flutter dùng pubspec.lock. Không thêm npm/yarn/pnpm cùng repo web hoặc pip/uv/poetry tùy task. Không lấy phụ thuộc mới khi thư viện hiện có giải quyết được; thay dependency cần cập nhật baseline/lock và kiểm tương thích.

### 6.2. i18n bắt buộc từ đầu

- `vi`, `en`, default `vi` bất kể OS; lưu lựa chọn trên thiết bị. Không tự thêm ngôn ngữ thứ ba.
- Flutter dùng l10n resource generation chuẩn; Web dùng một thư viện i18n được khóa T-04; không tự viết engine dịch.
- Resource nằm trong bundle, không dịch online/CDN. Hai app có resource theo hệ sinh thái riêng nhưng dùng glossary nghiệp vụ chung.
- Không hard-code text UI, validation, xác nhận, network/conflict/result label. Key ổn định theo nghĩa, không dùng nguyên câu tiếng Việt làm event type.
- Placeholder có schema/kiểm tra đủ cả hai locale; format số/ngày/giờ ở presentation. Không dịch user text/player/team names.
- Đổi locale không dựng lại Match engine/session/timer để mất state. Riverpod/query cache key không vô tình đổi định danh trận vì locale.
- Fallback vi cho lỗi thiếu resource lúc chạy; gate phát hiện thiếu en/vi trước tích hợp. Fallback không là cách đạt đủ bản dịch.
- Test layout cả vi/en, bốn tên dài có dấu, tương phản/nhãn PHÁT/ĐỠ, trạng thái sync và nút thắng pha. OPEN-09 chốt màn hình để ký AC layout.

### 6.3. Bảo mật P0 local

- Local vẫn cần login, RBAC scoped server-side và object authorization; không có public registration/spectator API.
- Admin đầu tiên tạo bằng entrypoint local có nhập secret an toàn; không seed mật khẩu chung vào source. Role hệ thống đa giải nâng cao vẫn P1.
- Baseline auth: Web cùng origin dùng session cookie HttpOnly và CSRF cho mutation; Mobile dùng bearer session cất trong secure storage của OS. Không lưu token Web trong URL/localStorage chỉ để dùng WebSocket.
- Cookie policy/scheme local được cấu hình riêng; không tuyên bố HTTP LAN bảo mật production. WebSocket cũng kiểm session/scope/origin; không dựa CORS như cơ chế phân quyền.
- Offline grant khác API session: gắn match, actor, device, epoch, snapshot/spec; policy expiry theo OPEN-16. Hết API session cần login lại trước upload, không tự xóa offline data.
- Device ID chỉ là định danh; server kiểm binding session/grant, không coi UUID client là bằng chứng quyền.
- Chỉ backend tiếp cận PostgreSQL; binding database local. Chỉ cổng API cần thiết được cho LAN private profile; không mở router/Internet hoặc tắt Firewall.
- Rời quyền hoặc đổi thiết bị không tự xóa dữ liệu chưa đối soát. Logout cần báo pending và giữ cơ chế phục hồi đúng tài khoản/quyền.

### 6.4. Kiểm tra kiến trúc phải tạo ở T-06

1. Scoring pure không import IO/framework/clock ẩn; engine compile/test được không chạy server/UI.
2. Component/widget không import database hoặc sửa official score/standing/bracket trực tiếp.
3. Route không sửa nhiều module qua ORM; qua application interface.
4. Không import vòng; `dashboard` là feature bên trong web-admin; chỉ ba root app.
5. Schema export/generated clean; breaking diff buộc review compatibility.
6. Event/fixture/policy/migration protected paths chỉ được sửa bởi manifest có quyền tương ứng.
7. Bản dịch đủ key/placeholder; phát hiện raw UI strings trong phạm vi đã quy định, có allowlist reviewed cho user text/technical terms.
8. Changed files thuộc allowlist task; trạng thái user có sẵn không được xóa/revert để làm diff sạch.
9. Lockfiles/checks không có SaaS/CDN bắt buộc trong runtime P0; kiểm thư viện và assets phát sinh.
10. Kiểm tra các quy tắc bằng validator và review; không dùng regex đơn giản để tuyên bố bảo đảm toàn bộ semantics.

## 7. Hợp đồng các script môi trường dự kiến

Các file dưới đây **chưa tồn tại**. Lệnh chỉ được chạy sau khi task tạo script đã qua review và người dùng cho triển khai. Script phải là PowerShell đọc được, fail bằng exit code khác 0, chạy được đường dẫn có dấu cách, hỗ trợ cấu hình qua tham số; không ghép shell để xóa/move dữ liệu. Phải fail-fast với lỗi cmdlet/.NET, không chỉ kiểm LASTEXITCODE của native tool; không tiếp tục ghi audit hoặc in thành công sau một bước ghi bắt buộc thất bại. T-06 phải có negative check cho trường hợp này.

| Entrypoint tương lai trong `infra/scripts/` | Input/đầu ra bắt buộc | Điều cấm |
|---|---|---|
| `doctor.ps1` | Phiên bản công cụ, path, cấu hình tối thiểu, port, DB/API health; báo đạt/thiếu | Không tự cài, sửa PATH/Firewall, in secret |
| `bootstrap.ps1` | Toolchain đã cài, lockfiles; restore dependency dev | Không tải `latest`, không tạo DB giải thật/seed thật |
| `db-migrate.ps1` | Environment tường minh dev/test/local_event, DB đích, revision | Không drop/recreate hoặc tự đổi DB đích |
| `create-admin.ps1` | Tài khoản Admin đầu tiên, secret nhập an toàn, DB đúng môi trường | Không mật khẩu mặc định/hard-code/log secret |
| `start-local.ps1` | Mode dev/event, bind host/port/config; health, process ownership | Không nhiều backend worker với in-memory WS; không tự mở Internet |
| `stop-local.ps1` | Chỉ process được start bởi dự án và được nhận diện đúng | Không kill toàn bộ Python/Node/PostgreSQL trên máy |
| `check.ps1` | Task ID + manifest, test selection cố định; báo pass/fail/skipped | Không pass khi command chưa tồn tại/test chưa chạy |
| `task-state.ps1` | T-06 tạo helper đọc/claim/checkpoint/transition/reconcile/release; CAS và snapshot commit | Không tự approve, không sửa lịch sử, không coi thiếu helper trước T-06 là lỗi bootstrap nếu có manual review hợp lệ |
| `verify-contracts.ps1` | Export/regen/schema/parity contract | Không sửa tay output để giấu diff |
| `verify-boundaries.ps1` | Manifest, base diff, file/import boundary | Không bỏ qua file mới/generated/migration không khai báo |
| `package-android.ps1` | Local flavor/config đã duyệt; APK và build metadata | Không nhúng secret hoặc bật cleartext toàn production |
| `backup.ps1` | DB đích + output directory tường minh; backup + manifest/checksum | Không tự xóa backup theo retention chưa duyệt |
| `restore-check.ps1` | Backup + DB kiểm tra mới; xác minh schema/data/auth/events/results | Không ghi đè DB đang chạy, không xóa DB tùy tham số chưa kiểm |

Nếu dùng tên/param khác, T-04 cập nhật hợp đồng và tài liệu trước khi task client phụ thuộc. Hướng dẫn sử dụng không được trình bày một script chưa có như lệnh đã chạy thành công.

### 7.1. Hợp đồng cấu hình môi trường

T-04/08 khóa tên và schema cấu hình dưới đây trước khi các app sử dụng. Giá trị ví dụ không là cấu hình của laptop thực tế.

| Cấu hình | Nơi dùng | Quy tắc |
|---|---|---|
| `APP_ENV` | Backend/scripts | `dev`, `test`, `local_event`; phải tường minh khi migrate/seed/backup |
| `DATABASE_URL` | Chỉ backend/công cụ DB có quyền | Secret; DB dev/test/local_event khác tên và role thích hợp; không đưa vào web/mobile |
| `BIND_HOST`, `BIND_PORT` | Backend/start script | Dev mặc định loopback; LAN là lựa chọn tường minh; port kiểm tra không chiếm của ứng dụng khác |
| `ALLOWED_ORIGINS` | Backend | Danh sách origin Web chính xác; không dùng wildcard kèm session cookie |
| `SESSION_SECRET`/khóa ký grant | Chỉ backend, ngoài Git | Tạo bằng cơ chế mật mã chuẩn; sao lưu riêng có kiểm soát; không gửi client |
| `SERVER_BASE_URL` | Cấu hình Mobile theo môi trường | Người có quyền cấu hình IP/port laptop; không hard-code trong engine |
| `VITE_API_BASE_URL` | Web build/dev proxy nếu cần | Public; ưu tiên relative API khi cùng origin; không chứa secret |
| `BACKUP_DIRECTORY` | Công cụ vận hành | Ngoài Git; kiểm thư mục/ACL/ổ đĩa tồn tại; không tự tạo ổ mạng ngoài quyền |
| `LOG_LEVEL` | Backend/worker | Không bật log HTTP body/session secret để chẩn đoán |
| `recovery_generation` | Database/server identity | Metadata vận hành được quản lý bởi workflow restore; không để người dùng sửa từ form thường |

Múi giờ là cấu hình của từng Tournament với định danh IANA hợp lệ, không suy từ locale tiếng Việt/Anh hoặc timezone máy developer. Local settings và template `.env.example` phải phân biệt giá trị public/secret và required/optional. Không fallback âm thầm sang database giải thật khi thiếu config test.

## 8. Quy trình bắt buộc khi giao task

### 8.1. Task manifest

Mỗi task ở mục 9 có manifest trong `contracts/task-manifests/` do người điều phối tạo/review trước giao executor. Dòng task kế thừa các quy tắc chung này, không miễn trừ vì dòng bảng ngắn. Những dòng có nhiều đầu ra (đặc biệt T-04/08/10/28/32/49/50) là gói phụ thuộc: bắt buộc tách manifest con một hành vi trước khi giao model thấp; không giao nguyên gói để model tự tổ chức. Gói cha chỉ VERIFIED khi tất cả manifest con có evidence và review liên quan.

Manifest bắt buộc có: task ID/title/revision; mục tiêu duy nhất; requirement và AC; dependencies/evidence còn hiệu lực; OPEN gate và bằng chứng đóng; input files/contract versions/fingerprints; exact allowed files hoặc glob đủ hẹp; protected paths; behavior/preconditions/output; error cases; tests/commands đã tồn tại; output artifacts; reviewer; Definition of Done; change/impact record; checkpoint path và tiêu chí resume. Metadata điều phối chỉ coordinator ghi theo mục 15, không biến allowlist source của executor thành cả thư mục docs.

Không dùng allowlist `**/*` hoặc cả repo. Một task cần đổi nhiều module phải chia task hoặc có adapter contract đã chỉ định. Thư mục `application/` không phải giấy phép sửa mọi application service.

### 8.2. Trình tự executor

1. Đọc state/handoff/checkpoint và rules liên quan; kiểm quyền thực hiện, task revision, dependency evidence và decision ledger.
2. Kiểm tra working tree/fingerprints, ghi file user đã thay sẵn; không reset/revert/clean. Claim task qua coordinator trước khi ghi.
3. Chạy precheck read-only và impact analysis mục 16. Thiếu manifest/contract/quyết định hoặc task không rõ thì checkpoint và dừng toàn autorun, báo ID thiếu.
4. Hiện thực một đơn vị nhỏ trong allowlist; không đổi golden expected, policy, contract hoặc dependency để né lỗi. Lưu checkpoint sau mỗi đơn vị có ý nghĩa và trước thao tác rủi ro/chạy lâu.
5. Chạy focused checks cho task, compatibility và regression checks của consumer trong impact record. Test high-impact dùng DB/thiết bị thật theo manifest, không thay bằng screenshot.
6. Nếu actual diff/impact vượt dự kiến hoặc lỗi cần thay ngoài scope: giữ diff, ghi bằng chứng và dừng chờ quyết định; không tự mở rộng hoặc nhảy sang task khác.
7. Review độc lập khi thuộc luật/sync/RBAC/migration/correction và common artifact. Không tự ký duyệt phần của mình. Chưa đủ review/evidence thì không VERIFIED.
8. Coordinator cập nhật status/history/handoff đúng protocol và báo thật. Chỉ chọn task tiếp khi mục 17 cho phép; không coi lời báo cáo hoặc file tồn tại là đủ chứng minh đã làm.

Task kết thúc chỉ khi DoD đạt. `IMPLEMENTED` khác `VERIFIED`, `BLOCKED_DECISION` khác `DONE`. Mock success/placeholder/fixture tự tạo từ output implementation không là nghiệm thu.

### 8.3. Phân công và song song

- Kiến trúc sư/reviewer sở hữu spec, invariant, decision, golden fixture; model thấp hiện thực task rõ. Autorun mặc định tuần tự một executor ghi source và một coordinator ghi state; song song dưới đây chỉ dùng khi được cho phép rõ và đã xác nhận không xung đột.
- T-17 Python và T-18 Dart có thể song song sau T-09; T-19 do reviewer kiểm tương đương.
- T-12/T-13 i18n có thể song song theo glossary/keys đã chốt.
- T-37…T-44 có thể tiến hành song song các phần không chung file/transaction contract với UI sau nền tảng.
- Không hai executor sửa cùng migration stream, contract, lockfile hoặc application transaction trong cùng thời điểm.
- Không giao một task “làm tất cả sync/nhánh/mobile”; nếu implementation vượt phạm vi, người điều phối tách subtask có ID trước khi viết thêm.

### 8.4. Mẫu task cụ thể: T-24 upload không nhân đôi

| Trường | Nội dung |
|---|---|
| Goal | Batch đúng thứ tự được server kiểm chứng và ACK; retry không thêm hiệu lực |
| Dependencies | T-08/10/11/19/23 VERIFIED |
| Input | Event schema, sync fixtures, ownership protocol, error contract |
| Allowed | `backend/src/pickle_referee/modules/sync/**`, sync adapter được chỉ rõ tại matches application, `backend/tests/integration/sync/**` |
| Protected | Golden fixtures/spec, luật engine, auth policy, migration đã áp dụng, mobile/web |
| Cases | Mất ACK; duplicate prefix; ID trùng payload khác; thiếu seq; epoch cũ; base anchor cũ; server chết trước/sau commit |
| Output | Endpoint + typed receipts + transaction/replay integration đúng đặc tả |
| Checks | PostgreSQL thật; focused sync suite; contract/boundary; không chỉ unit mock |
| DoD | Mọi case đúng state/receipt/evidence; không một rally được áp hai lần; reviewer sync ký |

### 8.5. Mẫu task cụ thể: T-13 i18n Mobile

Inputs: glossary, locale policy, resource schema. Allowed: `mobile/lib/l10n/**`, locale wiring cụ thể trong `mobile/lib/app/**`, test locale/widget. Không sửa scoring/local queue/sync. Output: default vi, chọn en lưu trên thiết bị, bundle offline. Tests: đổi locale khi đang có state/queue/timer không đổi; placeholder và key đủ; user text nguyên Unicode. Layout cuối kiểm lại T-29 khi OPEN-09 đóng.

## 9. Danh mục task và dependency graph

### 9.1. Cách đọc bảng

`T-*` là task, không phải requirement. Mỗi dòng có dependencies tối thiểu; nếu manifest phát hiện thêm dependency thì phải ghi trước chạy. Các package nghiệp vụ cuối chỉ được bật khi OPEN tương ứng có quyết định. Mỗi task nhỏ ở đây có thể tách thành subtask reviewed trước khi giao model thấp; không gộp nhiều dòng cho một executor tự xử lý toàn bộ.

Không ấn định sprint/ngày công khi chưa có toolchain/thiết bị/phạm vi format. Ưu tiên kiểm chứng một trận xuyên suốt ở T-36 trước khi đầu tư toàn bộ màn quản lý giải.

### 9.2. Quản trị và nền môi trường

| Task | Dependency | Đầu ra/phạm vi chính | Kiểm tra/điều kiện kết thúc | Requirement/AC |
|---|---|---|---|---|
| T-01 | Không | Kiểm tra/hoàn thiện requirement index, decision ledger và bộ state/checkpoint/history/handoff đã khởi tạo; chuẩn bị manifest bootstrap bằng review thủ công | 63 ID/dependencies và schema đúng; không coi metadata khởi tạo là DoD T-01; phân biệt user-approved/proposal | EXEC-01/02/05, AC-46, mục 15…17 |
| T-02 | T-01 | Ledger xác nhận stack và chính sách đã được user duyệt | OPEN-10 có nguồn xác nhận; OPEN khác không tự đóng | OPEN-01…16, EXEC-01 |
| T-03 | T-01 | Inventory Windows read-only; tool/path/permissions/ports/Android sẵn có | Không install/sửa PATH/firewall; báo công cụ thiếu thật | ENV-01/03/12 |
| T-04 | T-02, T-03 | Cài theo phạm vi được giao; compatibility smoke; `docs/toolchain.lock.md`, công cụ lock và script bootstrap/doctor | Exact versions+nguồn; restore deps tái lập; env secret không lộ | ENV-01…07, AC-40/42 |
| T-05 | T-04 | Skeleton ba app, package config, Git ignore/editor config, AGENTS.md ngắn dẫn state-first/common rules/stop latch của plan | Không thêm app thứ tư; AGENTS không chứa bản sao toàn plan hay cấp quyền; builds tối thiểu không giả tính năng | EXEC-03, API-07, LOC, mục 15…17 |
| T-06 | T-05, T-07 | Manifest/check runner và state coordinator: schema/CAS/checkpoint/recovery/impact/evidence validity; import/contract/protected-path/i18n gates | Negative fixtures gồm tự approve, VERIFIED thiếu evidence, source/contract cũ, DAG lỗi, torn audit, stale handoff và vượt stop latch; chưa có script thì không báo đã tự động cưỡng chế | EXEC-02…10, AC-46/47, mục 15…17 |
| T-07 | T-01, T-02 | Glossary, state matrix, ownership boundaries, lock-order spec | Reviewer domain/sync duyệt; mỗi mutation có owner | DATA, CONS, OPS |
| T-08 | T-05, T-07 | DTO/event/error schemas, OpenAPI export, client generation proof | Nullable/union/enum/version/error dùng được cả TS/Dart | API-05, CONS-01/03, AC-47 |
| T-09 | T-07, T-08 | Golden scoring/sync fixture set; expected từng bước, rule mapping | Review độc lập; không output-generated oracle | SCR, NFR-09, AC-12…20 |

### 9.3. Dữ liệu, quyền, i18n và quản lý nền

| Task | Dependency | Đầu ra/phạm vi chính | Kiểm tra/điều kiện kết thúc | Requirement/AC |
|---|---|---|---|---|
| T-10 | T-06, T-08 | Các manifest con: schema/constraints; primitive transaction journal/cursor theo commit + outbox append; active resource reservation guard | DB thật, migrate clean+upgrade, cursor A/B commit-order và rollback; unique tài nguyên hiện tại; primitive sẵn trước T-14/24, không chờ T-33 | DATA-01…04, CONS-01/04/08, ADM-05 |
| T-11 | T-10 | Local auth/session/device binding/scoped RBAC/admin bootstrap | Cross-tournament/match forbidden; cookie CSRF/mobile storage contract | RBAC-01…03, NFR-06, API-06 |
| T-12 | T-06, T-08 | Web i18n vi/en, locale preference, errors/formatting adapters | Default vi, en persisted; key/placeholder/type gates | I18N-01…08, AC-30/32 |
| T-13 | T-06, T-08 | Flutter l10n vi/en, local preference | Bundle offline; locale không reset state/queue | I18N-01…08, AC-30…32 |
| T-14 | T-10, T-11 | CRUD giải/division/court, config versions/lifecycle | Nhiều nội dung tách scope; RUNNING edit theo field, snapshot không đổi | ADM-01…05, DATA-03, OPS-01/08, AC-01 |
| T-15 | T-10, T-11, T-14 | Player/TeamRegistration, doubles validation/duplicate warnings | Hai người khác nhau; Unicode; đa nội dung; thay sau lock chặn đúng workflow | TEAM-01…04, DATA-04, AC-01 |
| T-16 | T-11, T-14, T-15 | Referee accounts/assignment lifecycle/audit | Assignment không cấp writer tự động; conflict warning | REF-01…06, AC-06 |

### 9.4. Engine và offline/sync — cổng rủi ro cao

| Task | Dependency | Đầu ra/phạm vi chính | Kiểm tra/điều kiện kết thúc | Requirement/AC |
|---|---|---|---|---|
| T-17 | T-09 | Pure Python scoring engine | Cùng golden expected; invalid transition; không IO | SCR-01…16, AC-12…20 |
| T-18 | T-09 | Pure Dart scoring engine | Cùng golden expected; build/test không UI | SCR-01…16, AC-12…20 |
| T-19 | T-17, T-18 | Parity runner + invariant/property scenarios deterministic | State từng bước giống nhau; failing case reproducible; reviewer luật duyệt | CONS-09, NFR-09, AC-12…20 |
| T-20 | T-08, T-13 | Drift schema/cache/candidate log/snapshot/outbox/receipt metadata + migration | DB migration/restart không mất record; không mock persistence | SYNC-01/06/15, NFR-02 |
| T-21 | T-19, T-20 | One local command transaction, command serialization/tap handling | Crash trước/sau commit; double dispatch cùng action ID chỉ một effect; disk full báo chưa lưu | SYNC-01, UX-08/18, AC-09/21/24 |
| T-22 | T-21 | Rehydrate snapshot+suffix, timers/restart/clock anomaly | Full state và pending chính xác; timer không tự resume trận | MOB-12…16, UX-18, AC-20/24 |
| T-23 | T-10, T-11, T-16, T-19 | Checkout manifest/ownership tách grant SETUP_ONLY và EXECUTE_MATCH; atomic reservation sân/VĐV/trọng tài hiện tại trước cấp quyền start offline | OPEN-16 policy đã duyệt; checkout khóa nguồn; hai match cùng sân không cùng nhận EXECUTE_MATCH; dùng constraint nền T-10, không chờ T-44 | MOB-01…04, SYNC-11…14, ADM-05, AC-25/36 |
| T-24 | T-10, T-11, T-19, T-23 | Server upload verifier/atomic suffix/receipts/evidence | Duplicate/gap/ID mismatch/epoch/base anchor; commit trước ACK | SYNC-03…09, API-03/06, AC-23/25/33 |
| T-25 | T-21, T-22, T-24 | Mobile upload worker/backoff/receipt transaction/reconnect | Một batch/match; pending giữ qua restart; 401/conflict không xóa queue | SYNC-04…09, AC-21/23/24/33 |
| T-26 | T-23, T-25 | Normal handover: freeze→sync→transfer→new snapshot | Không hai owner, audit đầy đủ, seq tiếp tục | REF-05/06, SYNC-11/12, AC-25 |
| T-27 | T-23, T-24, T-26 | Forced handover/reconciliation/evidence quarantine | OPEN-16 quyền chốt; old epoch không ghi official; giữ cả history | SYNC-13/14/17, OPS-04, AC-25/38 |

### 9.5. Mobile và Dashboard; kiểm chứng xuyên suốt sớm

| Task | Dependency | Đầu ra/phạm vi chính | Kiểm tra/điều kiện kết thúc | Requirement/AC |
|---|---|---|---|---|
| T-28 | T-13, T-15, T-16, T-23, T-25 | Nhiệm vụ/cache/offline readiness; điểm danh/tung xu/chọn quyền/setup game | Đủ bốn người; không mặc định toss=serve; preview hợp lệ | MOB-01…11, AC-07 |
| T-29 | T-19, T-21, T-28 | Court renderer + hai nút thắng pha + score call/receiver | OPEN-09 device; cả vi/en, view rotation không đổi domain; không cuộn | UX-01…18, AC-08…11/32 |
| T-30 | T-22, T-29 | Timeout/pause/change ends/between games controls | Quota/type đúng, confirmation vật lý, không auto resume; test format | MOB-14…16, SCR-01…12, AC-11/18/19 |
| T-31 | T-19, T-25, T-29 | Replay + Undo theo policy đã duyệt | OPEN-15 boundary; append-only trước/sau ACK; vật lý/timer cần xác nhận | MOB-12/13, SYNC-16, AC-20 |
| T-32 | T-11, T-27, T-31 | Privileged in-match setup/score correction, reason/preview | OPEN-15/16; coherent state, epoch/admin phối hợp; không patch từng field tùy ý | MOB-18, OPS-02…04/09/10, AC-38 |
| T-33 | T-10, T-11, T-24 | Dispatcher outbox/journal đã có primitive ở T-10; scoped WS/subscription/replay | Không tạo cursor rule cạnh tranh; crash sau commit vẫn catch-up; không subscribe-snapshot gap | DBD-03/05, API-04, CONS-08 |
| T-34 | T-12, T-14, T-16, T-33 | Dashboard cards/filters/history/freshness | Server-accepted progress khác official result; stale khi device mất liên lạc | DBD-01…07/09, AC-22 |
| T-35 | T-25, T-33, T-34 | Web reconnect/catch-up/snapshot+revision; monotonic REST/WS/mutation cache; server restart | WS connected không tự Live; delayed GET không ghi đè state mới; duplicate/gap/out-of-order đúng | DBD-04/05, NFR-03, AC-22/23/33 |
| T-36 | T-26, T-27, T-28, T-29, T-30, T-31, T-32, T-33, T-34, T-35 | Một trận thật xuyên chuỗi, ngắt mạng/restart/sync; hoàn tất local, chưa tự official | Android thật + PostgreSQL + Dashboard; logstate/queue/receipts đối chiếu; submit/official nối tại T-45…47 | AC-07…25 phần đã có, AC-30…33; AC-26 hoàn tất tại T-45…47 |

### 9.6. Bảng, nhánh, lịch và kết quả

| Task | Dependency | Đầu ra/phạm vi chính | Kiểm tra/điều kiện kết thúc | Requirement/AC |
|---|---|---|---|---|
| T-37 | T-10, T-14, T-15 | Group membership + round-robin pairs | n(n−1)/2, n lẻ/chẵn, unique unordered pair, deterministic seed | GROUP-01…04, AC-02 |
| T-38 | T-37 | Thứ tự tránh liên tiếp có bounded exact search | FOUND/PROVEN_UNSAT/SEARCH_LIMIT riêng; không gọi timeout là bất khả thi | GROUP-05, AC-03 |
| T-39 | T-08, T-37 | Ranking policy version/standing from confirmed results | OPEN-05; tie unresolved không tự alphabet/team ID; manual decision audit | GROUP-06…08, CONS-07, AC-04 |
| T-40 | T-08, T-37 | Bracket structure/DAG/typed slot sources/validator | Cycle/duplicate competing slot/scope; UNKNOWN khác BYE | BRK-01/02/05…08 |
| T-41 | T-39, T-40 | Slot resolver, qualification, BYE progression theo template duyệt | OPEN-05/06; source version/current/ready, không local pending | BRK-03/05…08/10, AC-04 |
| T-42 | T-11, T-23, T-40, T-41 | Manual override/swap/lock + provenance | Reason/preview/revision, auto không ghi đè, checkout được bảo vệ | BRK-04/09, OPS-05/08/10, AC-05/37 |
| T-43 | T-16, T-38, T-40 | Manual planned schedule/court interval check + participant candidates | Hard court overlap; player/ref warning; UNKNOWN/POTENTIAL tách CLEAR | SCH-01…04, GROUP-05, AC-03/06 |
| T-44 | T-23, T-43 | Hoàn thiện planned/actual court integration, Dashboard và chuyển sân trên guard/reservation đã có ở T-10/23 | Không tạo guard lần đầu ở task này; trận kéo dài không tự rảnh; mất heartbeat không giải phóng sân | ADM-05, SCH-02, OPS-07 |
| T-45 | T-19, T-25, T-30, T-31 | Submit final boundary/seal regular stream/derived summary | Không đủ log/finished condition thì từ chối; offline pending không official | MOB-17, RES-01…03, SYNC-10, AC-26 |
| T-46 | T-11, T-39, T-41, T-45 | Confirmation workflow theo OPEN-04, result versions | Không tự chọn one/two step; idempotent, scope/permission | RBAC-04, RES-03/06/07, AC-26 |
| T-47 | T-41, T-42, T-44, T-46 | Atomic confirmed result→standing→slots→dependent match revisions | Không cộng dồn notification; start/correction locks nhất quán, pending không đi tiếp | RES-04/06, BRK-03/09/10, AC-04/26/33 |
| T-48 | T-32, T-42, T-47 | Correction impact preview/DAG affected set/token revisions | Phân loại unlocked/checkout/started/finished; không apply từ preview | RES-05, SYNC-18, OPS-09/10, AC-05/39 |
| T-49 | T-27, T-48 | Correction apply, result version/invalidation/conflict + audit | OPEN-04/07/15/16 liên quan; recheck/locks; không cascade qua trận khóa | RES-05, BRK-09, OPS-02…10, AC-34…39 |

### 9.7. Web Admin nghiệp vụ, tài liệu và nghiệm thu cuối

| Task | Dependency | Đầu ra/phạm vi chính | Kiểm tra/điều kiện kết thúc | Requirement/AC |
|---|---|---|---|---|
| T-50 | T-12, T-14, T-15 | Web giải/nội dung/VĐV/đội/sân forms; chia manifest theo từng feature trước giao | Scope, Unicode, vi/en, validation server, no silent snapshot mutate | ADM, TEAM, AC-01/30/32 |
| T-51 | T-12, T-37, T-38, T-39 | Web groups/pairing/standing/policy decisions | Preview generation; không tự publish tie unresolved; audit manual | GROUP, AC-02…04/37 |
| T-52 | T-12, T-40, T-41, T-42 | Web bracket sources/resolution/manual swaps/locks | Chưa đủ nguồn không gán đội giả; warning/preview/revision | BRK, AC-04/05/37 |
| T-53 | T-12, T-16, T-43, T-44 | Web schedule/court/referee assignment/live operational edits | Không khóa toàn giải RUNNING, conflict known/unknown, actual transfer | SCH, REF, OPS-01/06/07, AC-06/35 |
| T-54 | T-12, T-34, T-46, T-47, T-48, T-49 | Web pending result/confirm/correction/evidence impact | Đúng quyền/OPEN; không UI-only check; audit hiển thị rõ | RES, OPS, AC-05/26/34…39 |
| T-55 | T-04, T-05, T-10, T-11, T-33, T-50 | Stable event mode build/start/stop/health/Android package | Không dev hot reload mặc định, runtime no CDN/SaaS, port/network scoped | ENV-04…09/11/12, LOC, AC-27…29/40…42 |
| T-56 | T-10, T-24, T-27, T-33, T-47, T-55 | Backup manifest/checksum/restore riêng/recovery-generation đối soát | Không overwrite live DB; ACK cũ thiếu trong backup được phát hiện; old owner không auto upload | ENV-10, NFR-08, DOC-06, AC-43 |
| T-57 | T-04, T-55 | docs setup-windows/development, exact commands/expected outputs | Đi theo từ môi trường sạch; đường dẫn có dấu cách; không secret | ENV-01…12, DOC-01/08, AC-40/42 |
| T-58 | T-50, T-51, T-52, T-53, T-54, T-55 | user-admin + workflow live edits/results | Đi theo tài khoản Admin đúng quyền; tài liệu khớp UI vi/en | DOC-02/04/07/08, AC-44 |
| T-59 | T-26, T-27, T-28, T-29, T-30, T-31, T-32, T-45, T-55 | user-referee + offline/ACK/handover | Trọng tài theo guide trên Android thật, không cần admin/dev secret | DOC-03/05/07/08, AC-45 |
| T-60 | T-27, T-35, T-55, T-56 | operations/troubleshooting: LAN/clock/token/queue/restore/lost device | Diễn tập lỗi; không xóa pending hoặc restore mù để chữa | DOC-05/06, ENV-10/11, AC-43 |
| T-61 | T-36, T-37, T-38, T-39, T-40, T-41, T-42, T-43, T-44, T-45, T-46, T-47, T-48, T-49, T-50, T-51, T-52, T-53, T-54, T-55, T-56, T-57, T-58, T-59, T-60 | Full acceptance run nhiều nội dung/bảng/nhánh/manual/offline | AC-01…47 có evidence/blocked lý do; không đánh DONE phần còn OPEN | Toàn bộ P0/AC |
| T-62 | T-35, T-47, T-55, OPEN-08/09 | Đo capacity/latency/UI theo mục tiêu được chốt | Synthetic envelope rõ, không giả SLA; bảo đảm correctness dưới tải | NFR-01/04/12, OPEN-08/09 |
| T-63 | T-61, T-62 | Review kiến trúc/quyền/sync/migration/docs/state/history/checkpoints/impact, release checklist local | Evidence đúng revision/fingerprints, không VERIFIED stale, không bỏ OPEN bằng default; không yêu cầu chính T-63 VERIFIED trước khi chạy nó; reviewer ký bằng chứng | EXEC-01…10, ENV/DOC/CONS/OPS, mục 15…17 |

### 9.8. Các OPEN không được che bằng test config

Fixture có thể dùng profile mẫu ghi rõ `TEST_ONLY`, nhưng profile đó không tự thành điều lệ giải thật. T-39/41/46 có thể xây contract và kiểm case đã biết; không gọi tính năng vận hành hoàn tất trước policy được duyệt. T-62 chỉ đo baseline nếu chưa có mục tiêu, không báo đạt một SLA tự đặt.

## 10. Cổng nghiệm thu và truy vết

### 10.1. Cổng

| Gate | Điều kiện qua | Task tối thiểu |
|---|---|---|
| G-AUTHORIZE | Được giao thực hiện; baseline/OPEN cần thiết có quyết định; inventory và manifest đủ | T-01…04 |
| G-STRUCTURE | Skeleton/import/file boundaries/contract export/l10n gate hoạt động, có negative checks | T-05…08/12/13 |
| G-RULES | Spec/fixture reviewed, Python/Dart parity toàn state, invalid transitions | T-09/17…19 |
| G-OFFLINE | Commit crash/restart/queue/timer, receipt retry, epoch/handover/conflict đúng | T-20…27 |
| G-VERTICAL | Một trận Android thật→offline→reconnect→Dashboard có evidence | T-28…36 |
| G-COMPETITION | Pairing/order, policy ranking, bracket/DAG/override, schedule unknown rõ | T-37…44/50…53 |
| G-RESULTS | End boundary/confirm/correction/source versions/start races đúng, OPEN đóng theo phạm vi | T-45…49/54 |
| G-OPERATE | Stable Windows/LAN runtime, backup/restore/recovery, hướng dẫn đi được | T-55…60 |
| G-ACCEPT | AC-01…47, capacity/target device và review độc lập đạt | T-61…63 |

Gate không được ghi PASS nếu test bị bỏ qua hoặc quyết định liên quan còn mở. Một gate fail không cho tự sửa golden test/policy. Không chạy lại mọi suite sau mỗi sửa UI nhỏ; focused checks trước, full gates tại mốc tích hợp tương ứng và khi thay rủi ro liên quan.

### 10.2. Ma trận truy vết requirement → task → kiểm chứng

| Nhóm yêu cầu | Task chịu trách nhiệm | AC/gate |
|---|---|---|
| ADM-01…05 | T-14/44/50/55 | AC-01/27/35/36, G-COMPETITION |
| TEAM-01…04 | T-15/23/50 | AC-01/07/36 |
| TEAM-05 | P1; không task triển khai P0 | Chưa thuộc nghiệm thu P0 |
| GROUP-01…08 | T-37…39/47/51 | AC-02…04/37 |
| BRK-01…11 | T-40…42/47…49/52 | AC-04/05/26/37/39; OPEN-05/06 và BRK-11 còn cần quyết định |
| SCH-01…04/07 | T-43/44/53 | AC-03/06/35; OPEN-14 |
| SCH-05/06 | P1/LATER | Không OR-Tools P0 |
| REF-01…06 | T-16/23/26/27/53 | AC-06/25/38 |
| RBAC-01…04 | T-11/23/32/46/49 | G-AUTHORIZE/G-RESULTS; OPEN-04 |
| DATA-01…04 | T-07/08/10/14/15/23 | AC-01/20/24/36/47 |
| DBD-01…07/09 | T-33…35/54 | AC-22/23/26/33 |
| DBD-08 | P1 | Không bắt buộc cảnh báo vận hành nâng cao |
| MOB-01…11 | T-23/25/28/29 | AC-07…11/24/25 |
| MOB-12…18 | T-30…32/45 | AC-18…20/26/38 |
| MOB-19/20 | P1/CẦN CHỐT | Không tự thêm QR/chữ ký/âm thanh/forfeit sâu |
| UX-01…18 | T-13/21/22/28…32/62 | AC-08…11/20/24/30…32 |
| SCR-01…05/07…16 | T-09/17…19/30…32/45 | AC-12…20; OPEN-02/03/15 |
| SCR-06 | P1 | Không tuyên bố engine bao phủ toàn luật 2026 |
| SYNC-01…18 | T-20…27/31/32/35/45/49/56 | AC-21…26/33/38/43 |
| RES-01…07 | T-39/41/45…49/54 | AC-04/05/26/33/39; OPEN-04/15 |
| API-01…07 | T-05/08/10/11/24/33 | AC-23/25/33/47 |
| API-08/09 | P1/LATER | Không Redis/broker/Kubernetes P0 |
| LOC-01…05 | T-03/04/55/57/60 | AC-27…29/40…43 |
| NFR-01…10 | T-10/11/19/21…27/35/55/56/62 | G-RULES/OFFLINE/OPERATE |
| NFR-11 | P1 nâng cao; log chẩn đoán tối thiểu vẫn P0 | Không mở rộng dashboard monitoring |
| NFR-12/13 | T-56/60/62 + OPEN-08/09/13 | Không tự đặt SLA/retention |
| I18N-01…08 | T-12/13/29/50…54/58/59 | AC-30…32 |
| CONS-01…09 | T-07…11/19…27/33…35/39…49/56 | AC-33/34/38/39/43/47 |
| OPS-01…10 | T-14/23/26/27/32/42…44/48/49/53/54 | AC-34…39 |
| ENV-01…12 | T-03…05/55…57/60 | AC-40…43 |
| DOC-01…08 | T-57…60 | AC-44/45 |
| EXEC-01…10 | T-01/02/05…09/61/63 | AC-46/47, mọi task |

Trong bảng trên, `BRK-11` là ID yêu cầu còn mở trong nhóm BRK, không phải `OPEN-11` về iOS. Executor phải phân biệt namespace ID.

### 10.3. Bằng chứng kiểm chứng

Mỗi bản evidence có environment/toolchain version, commit/diff, task/AC, đầu vào synthetic, command đã chạy, exit code, observed/expected và pass/fail/blocked. Không ghi secret hoặc dữ liệu VĐV thật. Test transaction/locking dùng PostgreSQL thật; persistence dùng SQLite file thật; Android lifecycle/offline cần thiết bị thật ở gate tương ứng. Unit mock không thay thế chúng.

Các failure cases bắt buộc: app chết trước/sau SQLite commit; server chết trước/sau PostgreSQL commit; mất ACK; duplicate/gap/ID mismatch; concurrent upload; epoch cũ; admin correction khi offline; confirm đồng thời start; snapshot corruption; disk full; hết session; clock đổi; WS reconnect race; restore backup thiếu event từng ACK.

### 10.4. Definition of Done chung

- Hành vi đúng requirement, không thêm scope; dependency/OPEN đúng trạng thái.
- Chỉ sửa allowlist; không động dữ liệu user hoặc protected paths trái task.
- Type/lint/build/focused tests/contract/architecture checks cần thiết đạt; không che lỗi.
- Không secret, không hard-code IP, không dịch vụ trả phí bắt buộc; runtime LAN offline đủ tài nguyên.
- Có audit/version/permission/failure handling đúng loại thay đổi.
- Tài liệu hướng dẫn liên quan được cập nhật bằng lệnh/UI thực tế.
- Review bắt buộc hoàn tất và có evidence; không tự ký PASS cho phạm vi chưa chạy được.

---

Các phần sau là đặc tả chi tiết dùng cùng các task ở trên. Chúng không thay thế requirement và không đóng OPEN bằng giả định.

## 11. Đặc tả chi tiết đồng bộ, ownership, kết quả và realtime

### 11.1. Tình trạng quyết định và phạm vi

Đây là phần thiết kế kỹ thuật đề xuất để ghép vào plan.md, không phải mã sản phẩm. Các quy tắc kỹ thuật phải được thống nhất trước khi giao model triển khai. Không diễn giải thành việc chủ dự án đã duyệt mọi chi tiết kiến trúc hoặc các nghiệp vụ còn mở.

Căn cứ: SYNC-01…18, RES-01…07, API-03…06, RBAC-01…04, BRK-09…10, SCR-14…15, NFR-01…09, AC-20…26. Bổ sung mới từ người dùng: vi/en, mặc định vi; thống nhất dữ liệu; điều hành được thay đổi thủ công khi giải đang diễn ra.

Đã yêu cầu: SQLite bền vững; một nguồn được server công nhận mỗi trận; không last-write-wins; giữ audit; server quyết định chính thức; kết quả local không tự chuyển nhánh; can thiệp có quyền và lý do.

Còn chờ nghiệp vụ: OPEN-04 về người chốt kết quả; OPEN-15 về phê duyệt sửa/Undo sau trận; điều lệ OPEN-02…07; lưu dữ liệu/backup OPEN-13; quy mô OPEN-08. Thiết kế hỗ trợ policy rõ, model không được tự chọn rồi gắn nhãn đã chốt. Không thêm workflow bỏ cuộc, chấn thương, forfeit hoặc P1 khác ở đây.

### 11.2. Đại lượng và bất biến

| Thuật ngữ | Nghĩa duy nhất |
|---|---|
| accepted stream | Chuỗi sự kiện server đã kiểm chứng/chấp nhận, dùng replay chính thức |
| candidate | Bằng chứng thao tác thiết bị gửi; có thể đúng, trùng, sai, cũ hoặc tranh chấp; chưa mặc nhiên chính thức |
| event_seq | Số nguyên liên tục trên accepted stream toàn trận, qua các game/epoch; không reset khi đổi game/thiết bị |
| writer_epoch | Thế hệ quyền ghi do server cấp; tăng khi đổi owner hoặc can thiệp ngoài owner thay nền thực thi/scoring |
| match_revision | Phiên bản nền thực thi trận do server commit; khác event_seq; khác revision toàn giải |
| row_revision | Phiên bản CRUD tài nguyên quản trị; sửa tên hiển thị không mặc nhiên đổi nền scoring |
| realtime_cursor | Con trỏ journal thông báo trong scope; khác event_seq/match_revision |
| scoring segment | Đoạn diễn tiến có thể chấm; submit seal đoạn này; correction mở đoạn mới có kiểm soát |
| anchor | Cặp event_seq/match_revision nhận thật qua ACK/snapshot hợp lệ và đã lưu cục bộ |

Bất biến:

1. Unique accepted stream theo match_id + event_seq; event_id ổn định. Không có hai accepted event khác nhau cùng vị trí.
2. event_seq candidate offline là vị trí dự kiến. Nhiều nhánh bằng chứng có thể cùng dự kiến một số; không áp unique accepted stream lên candidate rồi làm mất bằng chứng.
3. Epoch mới tiếp tục từ accepted head + 1, không về 1. Barrier đổi quyền làm thay nền thực thi cũng là event chính thức.
4. Một event_id có một nội dung bất biến. ID trùng nhưng payload/actor/match/epoch/sequence khác là EVENT_ID_PAYLOAD_MISMATCH.
5. match_revision tăng mỗi transaction thay nền thực thi được commit; batch nhiều event có thể chỉ tăng một revision. Không suy revision bằng số event.
6. Tên hiển thị/ghi chú/heartbeat dùng revision riêng; không làm queue offline xung đột vô ích.
7. Snapshot là cache/projection accepted stream + ruleset snapshot, không thay event log.
8. Không sửa/xóa accepted event. Undo/correction là event mới có tham chiếu.
9. Thời gian client chỉ hỗ trợ audit/timer, không quyết định thứ tự hay lịch sử thắng.
10. Server chỉ nhận scoring mới của một writer_epoch. Không hứa ngăn máy offline chưa biết bị thu hồi tiếp tục bấm cục bộ.
11. Mọi can thiệp ngoài owner thay nền scoring phải tạo barrier tăng epoch cùng transaction. Quyền Admin không cho ghi đè song song.
12. vi/en chỉ dịch nhãn/error code; enum, event type, ID, score và thứ tự log không phụ thuộc locale. Giữ Unicode tên/lý do.

### 11.3. Các chiều trạng thái độc lập

| Chiều | Giá trị đề xuất | Nơi quản lý |
|---|---|---|
| Match lifecycle | NOT_STARTED, IN_PROGRESS, FINISHED | Engine/accepted stream; Mobile có bản dự kiến |
| Game phase | SETUP, READY, PLAYING, FINISHED | Mỗi game riêng |
| Interruption | NONE, PAUSED, TIMEOUT, CHANGE_ENDS_PENDING, BETWEEN_GAMES | Độc lập lifecycle và sync |
| Đồng bộ từng thiết bị | SYNCED, PENDING, SYNCING, CONFLICT | SQLite/đối soát |
| Kết quả | NONE, SUBMITTED, AWAITING_APPROVAL, CONFIRMED, CORRECTION_REQUIRED | Server; pending local riêng |
| Quyền ghi | UNASSIGNED, OWNED, REVOKED, HANDOVER_REVIEW | Server; Mobile giữ grant từng cấp |
| Bảo vệ đầu vào offline | NOT_CHECKED_OUT, CHECKED_OUT, RELEASED | Server |
| Độ mới Dashboard | CONNECTING, LIVE, STALE, RECONCILING | Web và độ mới nguồn trọng tài |
| Xung đột nghiệp vụ | CLEAR, REVIEW_REQUIRED | Server, theo phạm vi bị ảnh hưởng |

Không trộn thành một enum. match_lifecycle=FINISHED + sync=PENDING hợp lệ; SYNCED không đồng nghĩa CONFIRMED. Socket Web mở không chứng minh Mobile liên lạc được backend.

### 11.4. Hợp đồng khóa trước khi lập trình

#### 11.4.1. Candidate/event bất biến

Các trường: event_id, recovery_generation_at_creation, match_id, manifest_id, manifest_revision, grant_id, event_seq dự kiến, writer_epoch, device_id, actor_id, event_type, payload_version, payload, base_match_revision_at_creation, anchor_event_seq_at_creation, client_created_at. Backend xác định actor từ xác thực, không tin actor_id tự khai. grant_id là tham chiếu, không phải secret/token ký; secret không lưu trong queue/log.

Hai trường anchor tại lúc tạo là anchor thật cuối thiết bị đã lưu. Mười pha offline có thể cùng anchor; không tự cộng revision mỗi pha. Đây là nguồn gốc bất biến, không phải điều kiện duy nhất xét batch upload sau đó.

Retry không đổi thời điểm tạo/lý do. So nội dung nhận dạng theo quy ước JSON đã version hóa; số điểm/sequence là số nguyên. Fingerprint do server tính từ typed candidate đã validate, bao gồm generation-at-creation, manifest_id/revision và grant reference; không bao upload anchor thay đổi theo ACK. Key order/JSON escape tương đương không tạo event mới. T-08 có fixture canonicalization cho Unicode/null/integer và không tự chuẩn hóa mất dấu hoặc sửa Unicode.

#### 11.4.2. Upload command và anchor dùng xét batch

Các trường: request_id, contract_version, recovery_generation, match_id, manifest_id, manifest_revision, grant_id, writer_epoch, device_id, base_match_revision, anchor_event_seq, anchor_receipt_or_snapshot_id, candidates theo event_seq tăng dần. Manifest/grant được kiểm exact binding với snapshot đã freeze; không lấy cấu hình Team/Division hiện tại thay vào lúc replay.

base_match_revision + anchor_event_seq của upload là anchor thật đã nhận qua ACK/snapshot và lưu cục bộ khi xây request. Đây là metadata transport, khác base_match_revision_at_creation của candidate. Đổi anchor upload sau ACK không sửa event_id/nội dung candidate.

Server kiểm nguồn anchor theo receipt/snapshot đã phát hành cho đúng trận/epoch/thiết bị có quyền hoặc token snapshot server xác nhận. Không tin số client tự tính. Không lấy currentRevision trong thông báo lỗi làm anchor để tự gửi lại.

request_id gắn một body transport bất biến. Retry đúng body giữ request_id. Đổi anchor/danh sách batch sau ACK thì tạo request_id mới; event_id giữ nguyên.

#### 11.4.3. Receipt và response

Receipt accepted event được lưu cùng transaction: event_id, accepted_recovery_generation, match_id, event_seq, writer_epoch_at_acceptance, accepted_match_revision, accepted_at, fingerprint. Batch receipt chỉ head/revision của commit nguyên khối.

Response tách accepted_receipts khỏi processing_status/current_status. Receipt chứng minh event từng được nhận; status hiện tại cho biết epoch/revision/lỗi lúc xử lý lần này khi người gọi có quyền xem.

Receipt cũ không đổi thành từ chối vì epoch hiện tại đã khác. ACK epoch cũ không cấp quyền gửi event mới. HTTP 200 không thay kết quả từng phần; chỉ event có receipt hợp lệ được đánh ACK. Sau restore, receipt của generation cũ chỉ là bằng chứng từng nhận: không chứng minh event còn trong accepted history hiện hành và không cho client đặt SYNCED hay tiến anchor generation mới. Server trả RECOVERY_RECONCILIATION_REQUIRED cho convergence hiện tại, tách khỏi receipt lịch sử.

Mã tối thiểu: ACCEPTED, DUPLICATE, REANCHOR_REQUIRED, MISSING_SEQUENCE, REVISION_CONFLICT, OWNERSHIP_REVOKED, LOG_SEALED, INVALID_TRANSITION, EVENT_ID_PAYLOAD_MISMATCH, FORBIDDEN, AUTH_REQUIRED, UNSUPPORTED_VERSION.
### 11.5. Thuật toán anchor và batch chính xác

#### 11.5.1. Tạo và lưu anchor trên Mobile

1. Tải snapshot execution chính thức có recovery_generation, match_id, manifest_id, manifest_revision, grant_id/capability, writer_epoch, head_event_seq, match_revision, ruleset_version, engine_spec_version, snapshot_id server cấp. Lưu snapshot/anchor trong transaction SQLite.
2. Tạo candidate lấy sequence cuối local queue/accepted prefix rồi tăng 1; nếu không queue lấy head_event_seq snapshot + 1. Qua game mới vẫn tiếp tục số này.
3. Ghi candidate, state mới, queue, counter trong một transaction. Chỉ báo đã lưu sau commit. Một trình ghi cục bộ mỗi trận.
4. Anchor không đổi khi thêm pha offline. Không tạo receipt giả, không đoán match_revision tiếp theo.
5. Một worker upload mỗi trận. Trận khác sync độc lập. Kích thước batch là cấu hình kỹ thuật phải kiểm thử, không tự coi một quy mô là yêu cầu đã chốt.
6. Response: kiểm receipt khớp event/sequence/fingerprint/trận; lưu ACK/outbox trong transaction. Không cập nhật anchor qua lỗ sequence chưa đối soát.
7. Receipt chỉ bao prefix: giữ suffix pending. Chỉ sau transaction lưu ACK mới xây request mới bằng anchor thật mới.

#### 11.5.2. Thứ tự Backend

1. Xác thực phiên, schema, kích thước và quyền gửi/đọc bằng chứng trong trận. Dedupe không bỏ xác thực; không trả dữ liệu trận khác theo event_id đoán được.
2. Lưu intake được phép tiếp nhận làm bằng chứng; không lưu secret; chưa tăng accepted event_seq hoặc công bố điểm.
3. Tìm event_id đã accepted và so fingerprint. Trùng đúng là duplicate; ID sai nội dung là integrity error. Nhận diện duplicate trước stale revision/epoch dành cho event mới.
4. Request chỉ được có duplicate prefix rồi new suffix. Không nhận dạng new, duplicate, new. Nếu toàn duplicate đúng nội dung: trả receipt gốc, không replay/tăng revision/phát điểm lần nữa, kể cả epoch hiện tại khác.
5. Nếu có suffix mới: transaction nghiệp vụ, lấy khóa theo mục 11.10; kiểm lại duplicate/head dưới khóa. Kết quả đọc ngoài khóa không thay kiểm tra này.
6. Kiểm recovery generation, manifest exact binding, owner/epoch, seal/review, grant capability, reservation tài nguyên và snapshot luật; sequence đầu suffix phải bằng accepted head + 1, toàn suffix liên tục. Quyền epoch mới chỉ xét phần mới; không biến duplicate đúng thành từ chối. Generation mismatch chuyển recovery intake, không nhận suffix bằng giao thức sync thường.
7. So anchor upload với head thực thi hiện tại. Chỉ replay suffix khi match_revision và anchor_event_seq đều khớp head đã xác thực. Chỉ so sequence là không đủ vì một mutation khác có thể thay nền.
8. Replay toàn suffix từ state chính thức theo engine_spec_version/ruleset đã snapshot; kiểm transition, Undo target, hết game/match, submit. ClientStateHash có thể phát hiện lệch, không thay kiểm chứng.
9. Một event suffix sai: không nhận bất kỳ event mới nào trong suffix; trả event gây lỗi và receipt duplicate prefix đã tồn tại. Giữ candidate sai/các candidate theo sau làm bằng chứng.
10. Toàn suffix đúng: ghi accepted events, state/snapshot, head, revision mới, receipts, audit, outbox trong cùng transaction. ACK/realtime chỉ sau commit.
11. Receipts cùng atomic batch trỏ revision commit của batch; không giả định mỗi event có revision riêng. Chỉ nhận anchor head cuối khi đối soát đủ event đến head đó.

#### 11.5.3. Anchor cũ kèm duplicate prefix

Chọn xử lý bảo thủ: lần xử lý anchor cũ không nhận thêm suffix mới. Trả receipt thật của duplicate prefix, rồi REANCHOR_REQUIRED hoặc CONFLICT theo các điều kiện sau.

REANCHOR_REQUIRED chỉ khi server chứng minh đủ: epoch không đổi; kể từ anchor không có barrier/correction/submit hoặc mutation thực thi ngoài prefix trùng; accepted delta từ anchor đến head chính xác là các event prefix cùng luồng này; fingerprint đúng, sequence đủ. Không chỉ nhìn tỷ số giống nhau. Response chứa batch receipt/head đã commit thật.

Mobile lưu receipt prefix, bỏ chúng khỏi outbox gửi lại nhưng giữ lịch sử, rồi gửi suffix bằng anchor receipt mới và request_id mới. Đây là tiến anchor qua chính event đã được nhận, không phải replay pha cũ lên nền khác.

Nếu có thay đổi thực thi khác, epoch khác, log seal hoặc không chứng minh toàn delta: REVISION_CONFLICT/OWNERSHIP_REVOKED/LOG_SEALED. Giữ queue, tải dữ liệu phục vụ đối soát có quyền; không tự thay anchor rồi retry mãi.

#### 11.5.4. Ví dụ bắt buộc thành fixture

Snapshot thật: head_event_seq 100, match_revision 40, epoch 7. Mobile tạo event 101…110; nếu chưa có ACK thêm thì tất cả có base_match_revision_at_creation 40.

| Bước | Request và điều kiện | Kết quả bắt buộc |
|---|---|---|
| A | Anchor 40/100, gửi 101…105 | Nhận nguyên khối, head 105/revision 41; giả lập mất ACK |
| B | Vẫn anchor 40/100, gửi 101…110 | Duplicate 101…105 có receipt gốc; REANCHOR_REQUIRED; không nhận 106…110 |
| C | Mobile đã lưu ACK thật 41/105, request mới gửi 106…110 | Giữ nguyên ID/payload/base tại lúc tạo; nhận thành công, head 110/revision 42 |
| B khác | Giữa A và B có Admin barrier thay nền | Receipt 101…105 vẫn thành công; suffix bị chặn, không ghép vào epoch mới |
| Retry toàn batch | A từng nhận đủ 101…110 rồi mất ACK | Retry chỉ duplicate, không tăng điểm/revision/sequence |
| Suffix sai | 106…110 có event 108 không hợp lệ | 106…110 đều chưa nhận; không trả acceptedThrough 107 |

### 11.6. Kho bằng chứng và khôi phục

Kho candidate/intake khác accepted stream. Candidate gắn RECEIVED, ACCEPTED, DUPLICATE, REJECTED hoặc REVIEW_REQUIRED, lý do và receipt liên kết. Nhánh cũ đến muộn không tự thành chính thức.

Unique accepted stream không làm rơi evidence có sequence dự kiến trùng ở epoch khác. Lưu attempt/request, actor/device, fingerprint, thời gian nhận; không secret. Quyền xem bằng chứng kiểm ở backend.

Snapshot chứa event_seq, revision, ruleset_version, engine_spec_version, schema version. Khôi phục Mobile kiểm tương thích rồi replay snapshot accepted + pending queue. Snapshot hỏng nhưng log còn đúng phải rebuild được. Không dọn queue chỉ vì restart hoặc nâng phiên bản client.

Không nâng engine/ruleset âm thầm cho trận đang chạy: giữ khả năng xử lý phiên bản đó hoặc migration có kiểm chứng/phê duyệt/audit. Contract không tương thích dừng upload an toàn và giữ dữ liệu; không xóa queue để hết lỗi.

### 11.7. Ownership, checkout offline và bàn giao

#### 11.7.1. Grant và checkout

Tải trận để xem không tự cấp quyền chấm. Checkout cấp frozen manifest/ownership; capability phân biệt SETUP_ONLY và EXECUTE_MATCH. Grant gắn recovery_generation, actor, thiết bị đăng ký, match_id, manifest_id/revision, writer_epoch, capability, anchor và ruleset snapshot; ghi CHECKED_OUT cùng transaction. Grant do server ký/xác nhận; client không có secret ký của server.

Checkout bảo vệ đầu vào từ lúc cấp manifest/quyền chuẩn bị, không đợi START_MATCH tới server. Nếu thiếu bước này, Admin có thể đổi đội vì tưởng chưa bắt đầu trong khi Mobile đã start offline. Frozen manifest chứa participant IDs/membership versions, rules snapshot, source revisions và setup constraints; không khóa các lựa chọn GameSetup mà trọng tài được phép ghi sau checkout (điểm danh, toss, starting server, đầu sân). Các lựa chọn đó được ghi bằng event hợp lệ trên nền manifest, không sửa trực tiếp bản manifest.

Ba mức phải hiện rõ: chỉ cache để xem; đã checkout/SETUP_ONLY để chuẩn bị; EXECUTE_MATCH đã giữ tài nguyên để được start và chấm offline. START/RALLY yêu cầu EXECUTE_MATCH, không suy từ việc đã download hoặc chỉ có writer ownership. Báo rõ chưa sẵn sàng bắt offline nếu thiếu capability. Không tự phát/nâng quyền khi server mất liên lạc.

CHECKED_OUT bảo vệ participant IDs, ruleset snapshot và đầu vào slot; sửa chúng phải qua can thiệp. Không khóa cả giải. Trước cấp EXECUTE_MATCH, T-23 phải lấy và commit reservation hiện tại của court, bốn player và referee cùng transaction cấp grant, dùng constraint/lock từ T-10. Tối đa một active execution reservation cho mỗi tài nguyên; không đợi server thấy START để giữ sân.

Hai future match cùng sân có thể cùng cache/checkout SETUP_ONLY nhưng không cùng EXECUTE_MATCH. Release chỉ sau finish đã chấp nhận và xác nhận giải phóng tài nguyên, hoặc workflow release/relocation có quyền. Mất heartbeat, TTL hay hết giờ dự kiến không tự release. Cưỡng chế khi máy cũ offline phải revoke epoch/generation binding phù hợp, giữ evidence/conflict risk và xác nhận tình trạng sân thực tế trước cấp EXECUTE_MATCH mới. Phần mềm không hứa ngăn máy offline đã bị revoke tiếp tục thao tác hoặc VĐV chơi thực tế.

Reservation execution là kiểm tra tài nguyên đang sử dụng, khác cảnh báo trùng lịch dự kiến SCH-02. Không tự nâng mọi cảnh báo planned player/referee overlap thành cấm tạo lịch. Không cấp mọi trận cả ngày quyền EXECUTE_MATCH để tiện offline; sau trận trước chưa báo về server, trận sau chỉ bắt offline nếu đã có quyền tài nguyên hợp lệ theo protocol, không tự vượt guard. Conditional multi-match offline transfer là ngoài baseline P0 nếu chưa được thiết kế/duyệt riêng.

**Nâng SETUP_ONLY lên EXECUTE_MATCH:** thiết bị freeze tạo command mới, upload/ACK hết setup và lưu anchor thật. Gửi command nâng quyền idempotent với manifest/grant/epoch/head/revision hiện tại. Server kiểm đủ setup/nguồn, khóa tài nguyên theo thứ tự chuẩn, giữ reservation và ghi barrier tăng epoch cùng transaction; grant SETUP_ONLY cũ bị thu hồi, cấp grant EXECUTE_MATCH và snapshot/anchor mới. Mobile lưu response trong transaction rồi mới unfreeze và cho START. Sequence tiếp tục từ head mới, không sửa candidate cũ. Nếu tài nguyên đang bị giữ thì rollback toàn command nâng quyền, giữ trạng thái chuẩn bị và hiển thị lý do.

Mất ACK nâng grant: retry đúng command ID hoặc tra cứu receipt/trạng thái bằng quyền hợp lệ; không phát START bằng grant cũ hoặc tạo command nâng khác để vượt guard. Không gom một upload batch chứa candidate của nhiều grant/epoch/manifest/generation. Khi nâng quyền có setup chưa ACK, server từ chối, không tự đổi grant_id trong candidate. Các bước handshake có thể thực hiện trước lúc ra sân; mất mạng sau khi đã lưu EXECUTE_MATCH vẫn cho chấm offline.

#### 11.7.2. Bàn giao bình thường

Máy cũ dừng tạo event, sync hết và nhận ACK; server kiểm head và pending được khai báo; tạo barrier chuyển owner/tăng epoch/thu hồi khả năng ghi cũ; máy mới lấy snapshot/grant head mới. Chuyển quyền theo revision/khóa tương ứng, không chỉ đổi tên trọng tài.

Không tự cấp owner mới do heartbeat timeout. Heartbeat mất chỉ báo stale; máy cũ có thể vẫn chấm offline theo grant từng cấp.

#### 11.7.3. Cưỡng chế máy cũ offline

Admin có quyền xem head cuối ACK, cảnh báo không biết pha chưa gửi, nhập lý do. Server tạo barrier/tăng epoch/HANDOVER_REVIEW. Grant cũ không tạo accepted event mới. Candidate cũ quay lại giữ evidence; duplicate từng nhận vẫn có ACK gốc.

Chưa biết điểm thực tế thì đối soát nguồn có thẩm quyền trước khi nguồn mới tiếp tục chính thức. Không coi điểm server cuối là chắc chắn ngoài sân. Mất máy chưa sync không thể tự khôi phục dữ liệu chỉ có trên máy đó.

Ai duyệt/cưỡng chế, cách xác nhận số liệu đối soát là policy cần review. Không tự thêm workflow P1 để lấp khoảng trống.
### 11.8. Can thiệp live, Undo và race với bắt trận offline

#### 11.8.1. Phân loại lệnh

- Hiển thị/ghi chú: row_revision; audit phù hợp; không đổi engine state/epoch.
- Lịch/sân/phân công chưa thực thi: kiểm tài nguyên/phiên bản liên quan; không khóa cả giải. Đổi owner hoặc nền trận đã checkout đi qua barrier/handover.
- Participant/slot/ruleset: sửa nơi chưa checkout/bắt đầu/khóa khi hợp lệ; đổi cấu hình giải không thay snapshot trận đã bắt đầu.
- Điểm, server/receiver, vị trí hợp lệ, timeout, kết quả: correction có quyền, lý do, expected revision, before/after, impact preview. Người ngoài owner thay nền này tăng epoch; quyền Admin kiêm nhiệm không cho bypass.

Can thiệp không đi vòng qua engine/audit. Muốn cùng thiết bị tiếp tục sau correction, cấp grant epoch mới và snapshot đã sửa; không chỉ sửa con số trên Web.

#### 11.8.2. Undo và timer

Đề xuất P0: Undo nhắm hành động gần nhất còn được phép trong segment/game hoạt động, tham chiếu event đích và giữ audit. Không xóa event pending tùy tiện làm hai engine replay khác nhau. Undo qua hết game, submit/chốt hoặc đã ảnh hưởng nhánh thuộc OPEN-15; model không tự mở quyền.

Timer lưu trạng thái/mốc phục hồi; đổi đồng hồ điện thoại không đổi thứ tự lịch sử. Hết timeout chỉ nhắc, trọng tài xác nhận tiếp tục. Không tự chấm tiếp khi app mở lại.

#### 11.8.3. Correction và checkout/start cùng lúc

Với upstream match U và dependent D: correction khóa U, các slot và D có thể thay theo thứ tự cố định; kiểm lại D dưới khóa. Checkout/start D cũng lấy khóa cần thiết và kiểm nguồn đội/revision.

- Correction thắng trước, D chưa bảo vệ: slot/revision đổi nguyên khối; checkout dùng nguồn mới hoặc phải tải lại, không nhận snapshot cũ.
- Checkout thắng trước: D đã CHECKED_OUT dù chưa upload START_MATCH; correction không tự thay đội/luật/đầu vào D. Gắn REVIEW_REQUIRED và hiển thị ảnh hưởng để xử lý có quyền.
- D đang chơi/đã xong/khóa: không cascade, không xóa lịch sử thực tế.

Không chỉ kiểm ở frontend/ngoài transaction rồi cập nhật sau. Mở lại U không mặc nhiên mở lại mọi trận sau. Chỉ tài nguyên/phụ thuộc ảnh hưởng cần review; trận độc lập tiếp tục.

### 11.9. Submit seal và kết quả chính thức

Mobile hoàn tất trận, người dùng xác nhận gửi: tạo SUBMIT_RESULT ở sequence kế tiếp trong queue tuần tự. Sau commit local, seal segment cục bộ; không nhận thêm RALLY_WON/Undo tùy tiện vào đoạn ấy.

Backend chỉ nhận submit khi chuỗi trước đó đủ/liên tục, engine thấy kết thúc đúng cấu hình, tỷ số/game thắng khớp và owner có quyền gửi. Submit chỉ rõ head được người dùng xác nhận. Một bảng tỷ số gửi lên không thay log.

Nhận SUBMIT_RESULT thì seal segment tại event_seq/revision đó, tạo submission và SUBMITTED/AWAITING_APPROVAL theo policy. ACK submit không đồng nghĩa CONFIRMED.

CONFIRM_RESULT là command idempotent có expected submission/result revision. Ai gọi, một bước hay hai bước là OPEN-04; chưa tự bật một đáp án nghiệp vụ. Từng policy đã được duyệt có test riêng.

Transaction xác nhận ghi result version, audit, xếp hạng và slot an toàn hoặc trạng thái review. Xếp hạng tính từ tập CONFIRMED đang có hiệu lực, không cộng thêm thắng/thua mỗi notification. Cập nhật cốt lõi không phụ thuộc WebSocket phát thành công.

Control event xác nhận append sau seal được; seal cấm scoring vào segment cũ, không cấm audit/control event. Correction sau submit/chốt cần mở segment mới có quyền, barrier/epoch mới/result version mới; không bỏ seal bằng cờ UI hoặc sửa log cũ.

Kết quả pending, SUBMITTED, unresolved conflict hoặc REVIEW_REQUIRED không làm nguồn tự đi tiếp. Kết quả chốt không bị event offline cũ tự mở lại. Correction ảnh hưởng nhánh theo mục 11.8.3.

### 11.10. Transaction, khóa, outbox và realtime cursor

#### 11.10.1. Atomicity và thứ tự khóa

Batch accepted ghi nguyên khối: events + receipts + match head/revision + snapshot/projection + audit + durable outbox. Command xác nhận/correction cũng nguyên khối với cập nhật phụ thuộc được phép.

Đề xuất đơn giản cho local P0: journal cursor theo scope tournament có một hàng head được khóa ngắn trong transaction làm đổi dữ liệu Admin quan sát. Thứ tự thống nhất: scope journal head trước; match/entity rows theo ID sắp xếp; slot/projection theo thứ tự cố định. Nhiều scope thì khóa scope theo ID trước.

Mọi handler cùng thứ tự; không để handler khóa match trước còn handler khác khóa journal trước. Không giữ khóa khi gọi mạng/chờ người/phát WebSocket. Serialize commit ngắn mỗi giải là tradeoff P0; cần đo theo OPEN-08, không tuyên bố quy mô chưa xác định.

#### 11.10.2. Cursor theo commit đúng

Transaction lấy khóa journal head, tăng cursor, ghi change envelope chứa IDs/revisions bị thay và outbox cùng transaction; chỉ nhả khóa sau commit/rollback. Vì vậy cursor theo thứ tự commit thật.

Không lấy trực tiếp sequence tự tăng được cấp trước commit ở các transaction độc lập. Ví dụ A được cấp 10 chưa commit; B được cấp 11 commit; snapshot lấy 11; sau đó A commit 10. Resume sau 11 làm mất A. BIGSERIAL/MAX(id) tự nó không giải quyết lỗi này.

Dispatcher chỉ đọc bản đã commit, phát theo thứ tự scope, at-least-once. Có thể chết sau phát trước mark sent; Web dedupe bằng stream_id + cursor. Không thực hiện lại nghiệp vụ theo notification. Cờ worker đã gửi không tự sinh domain event gây vòng lặp.

Không cần Redis/broker: outbox/journal ở PostgreSQL local, worker thuộc backend.

#### 11.10.3. Snapshot/subscribe không mất dữ liệu

Snapshot đọc dữ liệu và journal head trong cùng transaction PostgreSQL REPEATABLE READ READ ONLY; trả stream_id, snapshot_cursor C. Dữ liệu bao phủ mọi commit đến C trong scope; không lấy C từ lần đọc mới hơn phần dữ liệu.

Reconnect:

1. Web mở subscription scope được xác thực, gửi stream_id/cursor đã biết nếu có; server xác nhận đăng ký và replay journal. Web đệm message khi lấy snapshot.
2. Lấy snapshot nhất quán tại C và thay projection local. Chưa có cursor hoặc hết retention thì snapshot bắt buộc.
3. Bỏ message <= C; áp dụng > C liên tục, đúng thứ tự; duplicate bỏ qua.
4. Thiếu cursor tiếp theo thì yêu cầu replay phần thiếu; không nhảy đến message lớn nhất. Journal không còn phần đó thì RESET_REQUIRED, snapshot mới.
5. Server đưa caught_up_cursor H từ journal committed. Chỉ kết thúc RECONCILING sau khi có snapshot và nhận đủ đến H; tiếp tục stream bình thường.

Ranh giới đăng ký/replay: server đăng ký live-buffer trước, replay journal đến head H, bỏ trùng rồi drain buffer theo cursor. Hoặc vòng đọc journal sau cursor liên tục. Journal là nền recovery; WebSocket chỉ vận chuyển.

Nếu snapshot trước subscribe, subscribe(after=C) vẫn phải replay toàn bộ > C, không chỉ nghe tương lai. Không dùng subscribe-only không replay để thay hai phương án trên.

stream_id ổn định qua restart bình thường. Restore/reset tạo lịch sử không tương thích phải đổi stream_id theo quy trình; mismatch buộc snapshot/reset cursor, không kết luận chưa có gì mới. Giữ queue Mobile/evidence để đối soát khi restore làm lùi accepted history; không âm thầm reset sequence.

P0 Dashboard Admin có scope giải được phép xem đầy đủ. Sau này lọc message theo quyền nhỏ hơn scope thì cần cursor tiến hợp lệ hoặc scope riêng; không coi message bị ẩn là gap và không tiết lộ dữ liệu trái quyền.

**Cache REST/WebSocket phải đơn điệu trong cùng generation:** mọi snapshot, GET, mutation response, message và tombstone mang revision/cursor tương ứng. Adapter dùng chung kiểm version trước cập nhật TanStack Query/cache. Response cũ về muộn không được hạ revision hoặc khôi phục đối tượng đã bị invalidated/archived bằng tombstone mới hơn; cùng revision khác nội dung là lỗi contract cần đối soát. Không dùng timestamp hoặc thứ tự promise hoàn tất để chọn bản thắng.

Ví dụ GET r10 đang chờ, WS đã áp r11: GET r10 trở về bị bỏ qua cho state; không ghi đè r11. Nếu message chỉ là invalidation, request tải lại vẫn qua cùng guard. Snapshot scope C cũ không được reset cache đã áp đến >C nếu chưa giữ/replay đủ delta; dùng quy trình buffer/catch-up ở trên. Response khác recovery_generation buộc reconcile/snapshot theo protocol, không so số revision xuyên hai generation. Không merge độc lập các trường score/server/receiver từ các revision khác nhau.

#### 11.10.4. Live/stale

Phân biệt Web–Backend và Mobile–Backend. Hiện last_accepted_revision, last_accepted_at, last_device_seen_at, review warning. Không đoán score/queue trên máy offline.

Socket vừa mở chỉ CONNECTING/RECONCILING. Nguồn trọng tài mất liên lạc: điểm server cuối + STALE dù WebSocket khỏe. Ngưỡng heartbeat/stale là cấu hình cần review, không tự thành SLA đã chốt.
### 11.11. Xác thực, phiên và offline grant

Web Admin: session cookie HttpOnly, SameSite phù hợp, CSRF protection cho mutation; kiểm Origin/phiên WebSocket. Cookie Secure bắt buộc trên HTTPS. Local HTTP kiểm soát có cấu hình development riêng, không thành cấu hình production.

Mobile: access/refresh session server quản lý; refresh secret ở OS secure storage. Không lưu password/refresh token trong SQLite outbox hoặc debug log. Thiết bị đăng ký gắn định danh server quản lý; device_id tự khai không chứng minh quyền.

Offline grant tách thời hạn access token. Token hết hạn offline không tự khóa trận đã checkout có grant hợp lệ; vẫn lưu candidate. Nối lại phải refresh/xác thực trước upload; server kiểm epoch/quyền hiện tại.

TTL không làm cơ chế tự cấp owner khác. Mất mạng không chứng minh owner dừng. Thời hạn tuyệt đối grant/session và ngoại lệ offline là policy cần review; không hứa biết revocation từ xa khi offline. Grant giới hạn trận/epoch/capability, không cấp mọi quyền Admin cục bộ.

Duplicate xử lý sau xác thực/quyền đọc receipt nhưng trước stale/epoch check của event mới. Có thể cấp quyền hẹp cho người từng tạo nhận receipt chính event sau khi mất quyền ghi; không tự cho tải dữ liệu mới. Nếu policy thu hồi toàn quyền cấm API thì vẫn giữ receipt server bất biến, không đổi thành event chưa từng nhận.

RBAC kiểm theo giải/nội dung/trận/assignment/thiết bị/epoch/trạng thái. Kiêm nhiệm theo ngữ cảnh, không thành super admin. Error detail không làm lộ dữ liệu/sự tồn tại trận trái quyền.

### 11.12. Retry, lỗi và UI

- Retry backoff/jitter cho mạng/lỗi server tạm thời, giữ body/request_id nếu chưa có ACK mới.
- AUTH_REQUIRED refresh có giới hạn rồi thử đúng request, không event_id mới; không refresh vô hạn khi phiên revoked.
- INVALID_TRANSITION, EVENT_ID_PAYLOAD_MISMATCH, UNSUPPORTED_VERSION, REVISION_CONFLICT, OWNERSHIP_REVOKED, LOG_SEALED: giữ evidence, dừng tự áp suffix, hiển thị hành động/đối soát phù hợp.
- REANCHOR_REQUIRED chỉ theo receipt thật mục 11.5.3; không dùng để vượt correction bên khác.
- SQLite commit lỗi: báo chưa lưu, không coi pha thành công bền vững hoặc chấm tiếp trên state giả đã lưu.
- App chết sau local commit: replay queue/state. Server chết sau commit trước ACK: receipt gốc khi retry. Mất WebSocket sau commit: journal/snapshot recovery.
- Notification lỗi không rollback commit hoặc chốt lại kết quả.
- Conflict: phân biệt score local dự kiến với score server; không thay màn hình bằng snapshot rồi bỏ queue.
- Flip View chỉ preference local; không upload thành CHANGE_ENDS hoặc đổi revision.

### 11.13. Ánh xạ task duy nhất

Schema/spec: T-07/08/09; ownership/checkout: T-23/26/27; local durability: T-20/21/22; intake/accepted stream/receipts: T-24; anchor/worker/reconcile: T-25/27; submit/correction: T-32/45…49; journal/WS/freshness: T-33/34/35; sessions/grant: T-11/23. Không tạo namespace task thực thi thứ hai cho phần này. Manifest T-* ở mục 9 là nguồn giao việc duy nhất.

### 11.14. Failure fixtures bắt buộc

Fixture ghi initial accepted snapshot, epoch/revision/seq, local pending, request, expected receipt/status, accepted log sau cùng, evidence, result/branch state và Dashboard freshness. Revision theo transaction thật, không theo số lần bấm.

1. Offline nhiều pha; một SQLite transaction thất bại xác định chính xác pha nào đã/chưa lưu.
2. App chết sau commit trước redraw: restart không nhân event/counter.
3. Server commit mất ACK: retry duplicate, không tăng score/revision.
4. Duplicate prefix + suffix + stale anchor: ACK prefix thật/REANCHOR_REQUIRED/không nhận suffix; request sau dùng ACK thật thành công.
5. Như trên nhưng chen barrier/correction: ACK cũ vẫn đúng, suffix conflict/revoked, evidence còn đủ.
6. Retry accepted event sau forced handover: receipt giữ epoch/revision cũ, không thành chưa từng nhận.
7. ID giữ nhưng payload/epoch/match đổi: EVENT_ID_PAYLOAD_MISMATCH, không replay.
8. Thiếu sequence/đảo thứ tự/new rồi duplicate/hai worker: không accepted gap hoặc hai event cùng seq.
9. Một event giữa suffix sai: toàn suffix không nhận; duplicate prefix vẫn ACK.
10. Qua game/epoch vẫn tăng event_seq toàn trận; không renumber pending cũ để ghép nguồn mới.
11. Undo offline rồi sync: Python/Dart state và audit tương đương, receipt cũ còn.
12. Submit sau queue, mất ACK/retry: một submission, segment sealed không nhận rally.
13. Hai CONFIRM_RESULT đồng thời/lặp: một result version hiệu lực, một lần cập nhật nhánh/xếp hạng.
14. Correction upstream thắng checkout/start: không start nguồn cũ; checkout thắng: không cascade đổi đội.
15. Downstream checkout và start offline, server chưa thấy START_MATCH: vẫn bảo vệ trước correction.
16. Máy cũ offline bị revoke vẫn bấm: chỉ candidate, không accepted; không tự hòa giải.
17. Access token hết hạn offline: vẫn lưu; reconnect refresh/quyền hiện tại; grant không vượt barrier.
18. Trái giải/trận, actor/device giả, CSRF/WS Origin sai: không lộ dữ liệu/nhận event.
19. Outbox phát rồi chết trước mark sent: phát lại không nhân nghiệp vụ.
20. Hai transaction A/B commit khác thứ tự bắt đầu: cursor/snapshot/replay không mất update; không dùng max sequence cấp trước commit.
21. Subscribe/snapshot/live xen kẽ mọi ranh giới: buffer, bỏ <= C, replay > C không mất/nhân update.
22. Hết journal retention/stream_id đổi sau restore: RESET_REQUIRED/snapshot, không nhảy cursor/xóa Mobile queue.
23. Web socket khỏe, Mobile offline: điểm server cuối + STALE; chưa đối soát không LIVE.
24. Chuyển vi/en giữa trận/offline: ID/payload/counter/ruleset/score/queue không đổi; error code dịch nhãn, tên tiếng Việt giữ dấu.
25. Snapshot/engine contract không tương thích sau nâng app: giữ log/queue, chặn thao tác không an toàn và đối soát; không tự đổi luật trận đang chạy.
26. GET r10 về sau WS/mutation r11: cache không lùi; tombstone/archived newer không bị hồi sinh bởi response cũ.
27. SETUP_ONLY nâng EXECUTE_MATCH có setup pending thì từ chối; ACK hết rồi nâng nguyên tử; mất ACK nâng quyền/retry chỉ một barrier và một grant hiện hành.
28. Hai future match cùng court đều cache/SETUP_ONLY: chỉ một nhận EXECUTE_MATCH; mất heartbeat/plannedEnd không tự cấp trận còn lại; revoke cưỡng chế giữ rủi ro/evidence.
29. Restore dump cũ thiếu event từng ACK: receipt cũ giữ giá trị bằng chứng nhưng không cho SYNCED/current anchor; generation khác chuyển recovery intake, không phát lại tự động.

Điều kiện đóng phần sync: fixture hợp đồng qua cùng schema; engine parity giữ nguyên; integration test các crash/race quan trọng trên SQLite/PostgreSQL thật. Screenshot hoặc mock mạng đơn thuần không chứng minh concurrency/durability.

## 12. Đặc tả bảng, nhánh, lịch và chỉnh thủ công khi RUNNING

Đặc tả chi tiết trong plan.md; dùng cùng task graph mục 9. Đây là thiết kế kỹ thuật đề xuất cho P0, không tự nâng điều chưa chốt thành điều lệ. Không chứa code. Trạng thái: chờ review kiến trúc và đóng các OPEN liên quan. Các tên file bên dưới là ranh giới triển khai đề xuất, chưa yêu cầu tạo ngay.

### 12.A. Phạm vi và nguyên tắc cho model triển khai

- Bám DATA-01..04, ADM-01..05, TEAM-01..04, GROUP-01..08, BRK-01..11, SCH-01..07, REF-01..06, RBAC-01..04, SYNC-10..18, AC-01..06/25/26. P0 không có solver OR-Tools, import hàng loạt hoặc workflow ngoại lệ sâu P1.
- Giải nhiều nội dung dùng chung sân, người và trọng tài; đội và bảng/nhánh thuộc nội dung cụ thể. Stable ID là dữ liệu liên kết; tên chỉ để hiển thị. Không so sánh tên để nối nguồn nhánh.
- PostgreSQL là nguồn chính thức. CRUD quản lý giải dùng transaction và audit; không biến toàn hệ thống thành event sourcing. Event log trận giữ theo thiết kế Scoring/Sync chung.
- Command nhạy cảm có actor, scope, expected_revision, command_id/idempotency_key và reason. Mọi kiểm tra quyền/khóa chạy ở backend; UI chỉ giúp người dùng hiểu.
- Cùng request sửa cấu trúc phải kiểm tra, ghi bản mới, audit và outbox trong một transaction. Không trả thành công rồi mới kiểm tra điều kiện.
- Khi thiếu policy đã duyệt, trả POLICY_NOT_CONFIGURED/UNRESOLVED và OPEN liên quan; không dùng tên/ID, chọn ngẫu nhiên, đối đầu hoặc hiệu số làm tie-break ngầm.

### 12.B. Data model, phạm vi và invariants

#### 12.B.1. Aggregates và dữ liệu gốc so với dữ liệu tính

| Đối tượng | Phạm vi và nguồn dữ liệu | Khóa/version quan trọng |
|---|---|---|
| Tournament | Thông tin giải, timezone, ngày tổ chức, trạng thái | tournament_id + revision |
| Division | Nội dung, format/rule/ranking/bracket policy có version | tournament_id + division_id + revision |
| Player | ID con người ổn định, tên Unicode, tên rút gọn; tên không unique | player_id; TournamentPlayer nếu hồ sơ cần gắn giải |
| TeamRegistration | Đội đăng ký một nội dung, hai player_id khác nhau | tournament_id + division_id + team_id + revision |
| Group/Membership | Bảng thuộc nội dung, tập team entry | tournament_id + division_id + group_id + generation_revision |
| GroupMatch | Trận của đúng bảng/lượt; pair key không thứ tự | group_id + generation_revision + pair_key |
| OfflineExecutionManifest | Participants/rule/setup đã cấp cho thiết bị, nguồn version | match_id + manifest_revision; frozen khi checkout |
| MatchParticipantsSnapshot | Hai team_id, bốn player_id, tên và membership version | match_id + side; CRUD Team không sửa snapshot |
| MatchResultVersion | Kết quả chính thức và chain revision sửa đổi, actor xác nhận | match_id + result_version; một revision có hiệu lực |
| StandingProjection | Thống kê/tie groups từ tập result revision + policy version | group_id + standing_revision |
| StandingDecision | Can thiệp có quyền/reason và source revisions | decision_id; giữ kết quả máy riêng |
| Bracket/Node/Slot | DAG, typed source, resolved team, provenance, lock | division_id + bracket_id + bracket_revision |
| ScheduleEntry | Dự kiến sân, start/end hoặc thứ tự, phân công | match_id + schedule_revision |
| CourtOccupancy | Trận đang chiếm sân thực tế, mốc thực tế | court_id; tối đa một occupancy hoạt động |
| RefereeAssignment | Phân công và lịch sử nhận/bàn giao | assignment_id + revision |
| WriterOwnership | Thiết bị có quyền ghi, tham chiếu frozen manifest | match_id + writer_epoch; thuộc thiết kế Sync |

Player có thể tham gia nhiều nội dung. Không đặt unique player trên giải để cấm việc này. Cảnh báo nhiều TeamRegistration trong cùng nội dung theo điều lệ; không tự xóa/merge hồ sơ trùng tên. TEAM-03 chưa chốt merge tự động.

#### 12.B.2. Scope và foreign key

- Bảng con thuộc nội dung mang tournament_id/division_id. Composite FK tham chiếu đúng khóa cha đã có UNIQUE; ví dụ GroupMembership phải liên kết TeamRegistration trong cùng tournament/event, Match không tham chiếu đội ở nội dung khác.
- Player dùng chung hoặc TournamentPlayer có FK riêng; không ép Player có division_id giả vì một người dùng chung nhiều nội dung.
- Court thuộc giải. Schedule tham chiếu cùng tournament của Match và Court; Assignment có referee đúng scope. FK kiểm chứng quan hệ dữ liệu, service vẫn kiểm tra quyền actor.
- Không cascade delete match/result/audit/event khi xóa đội/bảng. Đối tượng đã dùng chuyển inactive/archived theo policy thay vì xóa mất lịch sử.
- TeamRegistration có đúng hai VĐV khác nhau trước ready/checkout. Một stable player_id không được chiếm hai vị trí trong trận. Match ready có hai đối thủ khác nhau; unresolved chỉ hợp lệ ở planning.
- Trận checkout có frozen manifest; start/upload gửi manifest_revision. Sửa dữ liệu đội/tên/rule hiện tại không âm thầm thay snapshot đã cấp.
- Snapshot tên giữ khả năng đọc lịch sử; player_id là identity. UI có thể thể hiện tên hiện tại theo quyết định được review, nhưng không rewrite event/snapshot cũ.
- Group pair unique trong cùng generation/lượt; không unique team toàn bracket vì đội thắng xuất hiện nhiều vòng.

#### 12.B.3. Không trộn nghĩa revision

Tách ruleset_version, entity/match_revision, writer_epoch + event_seq, manifest_revision, result_version, standing_revision, bracket_revision và schedule_revision. source_dependencies là danh sách ID + revision mà projection/slot sử dụng. Sync quản lý match_revision/ACK; Tournament không tạo sequence cạnh tranh.

expected_revision dùng optimistic concurrency. Stale command trả REVISION_CONFLICT kèm revision chính thức và hướng tải lại. Client không tự thay expected_revision rồi ghi đè. command_id bảo vệ retry; cùng ID/payload khác trả IDEMPOTENCY_KEY_REUSED.

### 12.C. Bốn loại sửa khi giải đang chạy và khóa theo đối tượng

RUNNING không đồng nghĩa cấm sửa mọi thứ. Mỗi đối tượng có revision/lock và affected dependencies riêng.

| Loại sửa | Ví dụ | Điều kiện |
|---|---|---|
| C1 Metadata hiển thị | Tên giải, ghi chú, lỗi chính tả hồ sơ | Có quyền/revision; không đổi identity, participant/rule snapshot của trận đã checkout/đấu; audit khi ảnh hưởng hồ sơ lịch sử |
| C2 Điều phối | Lịch dự kiến, sân, trọng tài trận chưa checkout | Kiểm tra conflict/revision/scope; trận giữ sân/đang chấm dùng relocation/handover riêng, không sửa court_id/WriterOwnership trực tiếp |
| C3 Cấu trúc, tham dự, luật | Thay VĐV/đội, chia lại bảng, slot, format/rule | Đối tượng chưa khóa, impact preview và không phá frozen manifest/nguồn đang được dùng. Trận checkout là dependency đã khóa dù chưa đánh pha đầu |
| C4 Kết quả, tiến trình chính thức | Correction, mở lại trận, thứ hạng chính thức | Workflow có quyền/reason/impact preview/revision/audit; không UPDATE scoreboard/standing/slot trực tiếp |

Khóa đề xuất: registration_lock trên TeamRegistration; generation_lock trên Group; bracket slot/manual decision lock; manifest checkout lock; start lock; result confirmation lock. Không dùng một enum khóa toàn giải thay mọi khóa. Nội dung B chưa bắt đầu vẫn quản lý được khi A RUNNING.

### 12.D. Checkout offline khóa cả dữ liệu trận tương lai

Trận tương lai nhưng đã cấp quyền bắt offline phải coi là đã cấp manifest. Nếu đổi đội trên server khi máy offline vẫn start bản cũ, hai thực tế không thể tự hòa giải.

- Download để xem trước không tự cấp start. Checkout cấp immutable manifest + writer_epoch/offline authorization theo Sync và khóa participants/rule/required setup data.
- Checkout chỉ khi hai đội đã phân giải, đủ bốn VĐV, rule snapshot đầy đủ, nguồn không dispute. Unknown slot được cache xem, không checkout start.
- Sửa C3 trước start cần revoke/release có ACK thiết bị hoặc cưỡng chế có đánh dấu conflict risk; gửi push thành công không nghĩa máy offline đã nhận.
- Chỉ sau release/recheckout hợp lệ mới cấp manifest mới; giữ manifest/epoch cũ để phát hiện late upload.
- Admin cưỡng chế sửa/handover khi máy cũ offline: lưu revoked epoch/risk flag; late data nguồn cũ đi conflict review, không official/auto advance. Không tuyên bố ngăn được thao tác vật lý trên máy mất liên lạc.
- TTL, chính sách offline authorization và quyền can thiệp cần thống nhất Sync/Auth; không tự đặt expiry theo đồng hồ điện thoại hoặc chặn chấm hợp lệ chỉ vì hết heartbeat.

### 12.E. Vòng bảng, pairing, thứ tự và standing

#### 12.E.1. Tạo cặp vòng tròn một lượt

1. Nhận team_ids hợp lệ, scope, group_revision; snapshot input, sắp stable ID hoặc seed đã lưu để deterministic.
2. Tạo mọi unordered pair i < j; canonical pair key từ hai stable ID đã sắp. Mỗi đội xuất hiện n-1 lần, tổng n(n-1)/2.
3. Validate count, pair uniqueness, self-pair và đủ membership trước ghi.
4. Preview cả generation, apply một transaction với expected group_revision, generation_revision, audit. Retry cùng command_id trả cùng generation.
5. Regenerate chỉ nếu các trận bị thay thế chưa checkout/bắt đầu/khóa. Giữ generation có lịch sử; không xóa rồi sinh ID mới cho trận có kết quả.

#### 12.E.2. Tránh đội đánh hai trận liên tiếp ở P0

Đây là thứ tự trận trong một bảng, không đồng nghĩa lịch thời gian đa sân hoàn chỉnh. Hard adjacency constraint: hai trận liền trong chuỗi không chung team_id. Lịch đa sân kiểm tra overlap riêng.

Đề xuất deterministic DFS/backtracking trên tập pairs. State là remaining_pair_ids + last_pair; candidate theo stable tie order/seed đã lưu, có thể ưu tiên ít lựa chọn kế tiếp. Budget số states hoặc elapsed có cấu hình và diagnostics. Pruning cần lý do đúng; heuristic không được prune rồi tuyên bố chứng minh.

Ba kết quả bắt buộc:

- FOUND: ordering đáp ứng adjacency, kiểm chứng độc lập trước apply.
- PROVEN_UNSAT: đã duyệt hết không gian với pruning đúng hoặc có chứng minh toán học áp dụng đúng input; trả diagnostic. Ví dụ ba đội: mọi hai trận đều chung đội, không tránh được mọi cặp liên tiếp.
- SEARCH_LIMIT/UNKNOWN: chưa tìm được trong budget; không được gọi là bất khả thi.

Fallback có thể đề xuất ordering có vi phạm kèm danh sách xung đột, không tự apply dưới nhãn đạt yêu cầu. Không báo tối ưu nếu không chứng minh. Search/cancellation không ghi dở generation hoặc treo vô hạn. GROUP-05 thuộc P0; nghỉ/cân bằng đa ràng buộc SCH-05 thuộc P1, OR-Tools SCH-06 thuộc LATER.

#### 12.E.3. Standings và tie-policy gate

- Chỉ dùng result_version chính thức, đủ quyền và không dispute. Local finished/pending ACK/pending confirmation không vào standings chính thức.
- Có thể hiển thị thống kê tạm từ các trận chính thức và INCOMPLETE nếu chưa đủ trận. Tên/công thức stats do policy định nghĩa; không giả định mọi giải dùng hiệu số.
- Ranking policy chưa duyệt: hiển thị stats tính được, rank null/unresolved, cấm auto-advance. Không xếp 1,2,3 theo ID để lấp chỗ trống.
- Policy đã duyệt nhưng vẫn hòa: tie_group_id và unresolved rank ranges. Stable sort để render không là tie-break nghiệp vụ.
- P0 bảo thủ chỉ resolve GROUP_RANK khi bảng đủ kết quả chính thức và hết unresolved liên quan. Resolve sớm bằng chứng toán học là thay đổi phạm vi phải được duyệt.
- Manual standing decision có actor/reason/source versions; source đổi chuyển NEEDS_REVIEW, không âm thầm duy trì/xóa quyết định. Xử thua/rút đội theo OPEN-07, không tự đếm 0-0 hoặc thua hết.

### 12.F. Bracket DAG và nguồn đội có kiểu

#### 12.F.1. Source contract

Mỗi slot có đúng một source object: type, payload, policy_version, source_dependencies.

| Type | Payload khái niệm | Gate readiness |
|---|---|---|
| DIRECT_TEAM | team_id | TeamRegistration đúng event và đủ eligibility |
| GROUP_RANK | group_id + rank/selector đã duyệt | Standing chính thức resolve đúng policy |
| WINNER_OF_MATCH | source_match_id | Result chính thức không dispute |
| LOSER_OF_MATCH | source_match_id | Result chính thức xác định được loser theo policy |
| BYE | allocation decision/policy reference | Mẫu và vị trí BYE được duyệt |
| POLICY_SELECTION | policy_id + input references | Lucky Loser/selection chỉ hoạt động sau policy + fixtures được duyệt |

Không viết lucky = highest pointDifference mặc định. Không suy loser cho trận hủy/ngoại lệ chưa chốt. BYE không là null/unresolved, không trận ảo tạo event/result 0-0. Auto-advance do BYE có resolution/audit và dependency revision.

#### 12.F.2. Validation, lock và manual override

- Graph acyclic, có topological order. Source không self-reference/cycle/cross-event; forward sources hợp lệ chỉ khi DAG cho phép, không lệ thuộc index vòng do UI tự gán. Slot count/round structure theo template/config đã duyệt, không cố định 8/16 đội.
- Source tồn tại/đủ eligibility; unresolved có lý do. Chống đội chiếm hai suất cạnh tranh cùng round/frontier; không unique team toàn bracket.
- Cảnh báo rematch cùng bảng, tránh gặp trước chung kết theo policy đã duyệt; hard/soft phân biệt. Bất khả thi chỉ khi chứng minh; hết budget trả UNKNOWN.
- Resolution lưu team_id + exact source_dependencies + resolved_at_revision; source đổi đánh dirty/review, không chỉ so tên.
- Override lưu riêng automatic_source và override_decision: actor, reason, expected bracket_revision, team_id, approval nếu policy cần. Resolver không được ghi đè override lần chạy sau.
- Source thay đổi: override vẫn tồn tại, chuyển NEEDS_REVIEW. Chỉ explicit confirm/rebase/remove sau review mới đổi; không ngầm xóa hoặc tiếp tục coi đã xác nhận.
- Checkout/start khóa từng trận, không chỉ khóa bracket toàn bộ. Auto-fill chỉ target chưa khóa và không có override review/dispute.

### 12.G. Lịch dự kiến, chiếm sân thực tế và unknown participants

#### 12.G.1. Planned vs actual

- ScheduleEntry lưu planned_start, planned_end/estimated_duration, court_id/order. Timestamp có offset, server UTC, giải có timezone; không hard-code timezone máy phát triển. Timezone lấy từ cấu hình giải, không suy theo ngôn ngữ UI.
- Thiếu duration hợp lệ vẫn tạo lịch theo thứ tự, completeness = TIME_WINDOW_UNKNOWN; không hứa đã kiểm chứng không overlap.
- Planned windows dùng [start,end), start < end; đủ hai đầu mới kiểm tra range.
- Cấm planned court overlap. Chống race bằng DB constraint hoặc transaction khóa tài nguyên + kiểm tra tương đương, không SELECT rồi INSERT thiếu lock.
- CourtOccupancy từ start/pause/finish/relocation hợp lệ, riêng ScheduleEntry. Mỗi court tối đa một occupancy hoạt động; pause vẫn giữ sân trừ explicit release/relocation.
- Trận vượt planned_end hoặc mất liên lạc không tự release sân. Dashboard hiển thị giữ sân + last update + stale/unknown. Hết heartbeat không nghĩa trận xong.
- Mobile offline finish chưa ACK thì server vẫn chỉ biết state/occupancy đã ACK. Không tự dùng đồng hồ/lịch cho sân rảnh hoặc cho trận sau start offline cùng sân. Cơ chế cấp quyền trước từng trận phải phối hợp Sync; không hứa biết hai thiết bị vật lý chưa gửi dữ liệu.

#### 12.G.2. Conflict detection

- CHECKED_CLEAR chỉ khi biết đủ window/participants; CONFIRMED_CONFLICT nếu trùng thật; POTENTIAL_CONFLICT nếu candidate có thể trùng; UNKNOWN khi thiếu dữ liệu. Không tô xanh UNKNOWN.
- Court overlap chặn apply. TEAM/PLAYER/REFEREE overlap là cảnh báo SCH-02; muốn hard block cần policy duyệt. PLAYER check theo stable ID xuyên nội dung.
- Unknown GROUP_RANK/winner: lần theo DAG lấy candidate_team_ids/player_ids. Policy chưa cấu hình => UNKNOWN. Candidate intersection chỉ là nguy cơ.
- Slot resolve/correction/thay người hợp lệ: revalidate lịch/phân công liên quan, cảnh báo admin, không tự dời lịch vận hành.
- Kéo đổi lịch gửi schedule_revision và revisions liên quan; không sửa participants/writer ownership.
- Chốt SCH-07/OPEN-14 trước lời hứa nghỉ/tối ưu. P0 manual planning + warning + basic group order; SCH-05 P1, SCH-06 LATER.

### 12.H. Official result, correction và cascade

#### 12.H.1. Normal flow

Sync/Python validation -> pending confirmation -> workflow OPEN-04 -> official result_version -> standing recompute -> bracket resolve -> schedule recheck -> dashboard.

Baseline P0: ghi official result, match revision, standing và slot an toàn, trạng thái dependency review nếu có, audit và notification outbox trong cùng transaction. Không có worker tính projection nghiệp vụ sau commit trong baseline này. Outbox chỉ phục vụ thông báo/catch-up; notification không làm lại kết quả. Nếu cần chuyển projection sang job vì dữ liệu thực đo quá lớn, phải có quyết định kiến trúc mới và trạng thái projection_pending chặn checkout nguồn cũ. Realtime sau commit theo giao thức mục 11.

#### 12.H.2. Impact preview

Command có match_id, expected result/match versions, proposed correction reference, actor/reason. Preview trả:

1. Kết quả cũ/mới, mọi revision đọc.
2. Standing/tie decisions bị ảnh hưởng.
3. Slot/match phụ thuộc theo DAG, team cũ/mới nếu tính được.
4. Phân loại target: chưa khóa; override review; checkout chưa start; đang đấu; đã xong; dispute.
5. Lịch/phân công/candidates cần recheck.
6. Approval/OPEN còn chặn.

Preview có token/hash dependencies và ready_to_apply; không phải yêu cầu chữ ký số mới. Nếu có TTL, revision validation vẫn bắt buộc.

#### 12.H.3. Atomic apply/gates

- Recheck quyền và mọi revision/lock trong transaction. Target đổi sau preview => IMPACT_PREVIEW_STALE, không apply nửa chừng.
- Vùng được phép: ghi result revision mới, invalidate/tái phân giải dependencies, audit/outbox atomically. Baseline P0 tính projection liên quan trong cùng transaction; thay sang xử lý sau commit cần quyết định kiến trúc và contract readiness mới.
- Không sửa snapshot/participants target đã checkout/khóa/bắt đầu/kết thúc. Ghi DEPENDENCY_CONFLICT, giữ provenance revision cũ mà target đã dùng và liên kết correction mới.
- Không propagate xuyên blocker; không auto re-open/hủy/ghi đè trận đang đấu.
- Chưa chốt chính sách A/B: A chặn toàn correction khi có protected descendant; B nhận correction chính thức nhưng quarantine affected branch và xử lý blocker. BRK-09 chỉ chốt không auto sửa protected descendant. Model không tự chọn A/B.
- Override/standing decision giữ record và chuyển NEEDS_REVIEW. Offline checkout tuân revoke/conflict, không UPDATE sau lưng thiết bị.
- Không xóa result revisions. Audit có source trước/sau, impact token, applied/skipped/blocked targets và actor/approval.

### 12.I. OPEN gates

| Gate | Chặn | Có thể làm trước |
|---|---|---|
| OPEN-02/03 | Rule snapshot vận hành và fixtures thể thức/biến thể | Schema/version; chỉ Side-out đã yêu cầu |
| OPEN-04 | Ai official-confirm, quyền official transition | Pending contract/RBAC/audit; không auto official |
| OPEN-05 | Tie/đồng hạng/Lucky/Play-off/BYE/mẫu nhánh | Pairing/stats/typed DAG/unresolved UI |
| OPEN-06 | Hard/soft giữ cùng bảng tránh chung kết | Structural validator/diagnostics |
| OPEN-07 | Thay người/xử thua/bỏ cuộc và kết quả | Participant lock/error workflow; không bịa tỷ số |
| OPEN-08 | Cam kết tải/độ trễ | Correctness/concurrency, chưa tự chốt SLA |
| OPEN-10 | Framework/packages cuối cùng | Contract theo định hướng, ghi là đề xuất |
| OPEN-14/SCH-07 | Duration/rest/priority/mức tự động | Manual scheduling + UNKNOWN windows + GROUP-05 |
| OPEN-15 | Approval correction/protected descendants | Impact preview/immutable versions/safe blocking |
| Đề xuất mới cần review | Checkout freeze/revocation; C1..C4; correction A/B; phạm vi hồ sơ Player dùng chung đã nêu ở mục 4 | Explicit states/contracts, không coi là điều lệ chốt |

Không cần đóng mọi OPEN tương lai mới giao phần có phạm vi rõ. Tuy nhiên, autorun đang chạy gặp OPEN bắt buộc của task được chọn thì phải dừng toàn lượt theo mục 17, không tự chọn phần khác để né. Không nghiệm thu end-to-end chính thức khi gate liên quan chưa đóng. Decision record có owner, lựa chọn được review, scope/version và fixtures; model không suy từ comment/ví dụ.

### 12.J. Ánh xạ task duy nhất

Scope/invariants/persistence: T-07/08/10/14/15; manifest guard: T-23; pairing/order: T-37/38; standing: T-39; typed bracket/resolver/override: T-40/41/42; schedule/occupancy: T-43/44; correction: T-48/49; Web nghiệp vụ: T-50/51/52/53/54. Không dùng thẻ task từ tài liệu nháp khác hoặc đường dẫn backend/app. Mọi allowlist lấy theo cây mục 3 và manifest T-* đã review.

### 12.K. Lỗi phải ngăn qua task review

1. RUNNING không được dùng để cấm toàn bộ hoặc cho sửa toàn bộ.
2. Cached future match không start từ manifest bị server đổi âm thầm.
3. Partial ranking/local result không là nguồn đi tiếp.
4. ID/seed sort không là tie-break nghiệp vụ.
5. Search hết budget không là proven impossible.
6. Null không là BYE; BYE không sinh điểm giả.
7. Đội có thể lặp qua vòng; chỉ chặn suất cạnh tranh trùng đội.
8. Source recompute không tự xóa override.
9. Correction không UPDATE người đang đấu.
10. planned_end/lastSeen không tự giải phóng sân.
11. VĐV nhiều nội dung vẫn cần kiểm tra lịch.
12. Official workflow/tie/operational bracket còn OPEN thì chưa nghiệm thu P0 end-to-end.

## 13. Cài đặt môi trường và hướng dẫn sử dụng Windows/LAN

> Bản hướng dẫn chuẩn bị cho hệ thống Pickleball; ngày đối chiếu nguồn: 22/10/2026. Chưa cài phần mềm, chưa chạy ứng dụng, chưa có source sản phẩm. Các màn hình và script repo mô tả dưới đây là hành vi cần triển khai theo `requirement.md` và `plan.md`, không phải tính năng đã tồn tại.
>
> Phạm vi: laptop Windows hiện có, Web Admin gồm Dashboard, Backend Python, PostgreSQL local, Mobile trọng tài Flutter native Android trước. Giao diện hỗ trợ `vi` và `en`, mặc định `vi`. Không yêu cầu cloud, VPS, domain, Docker, tài khoản dịch vụ trả phí hoặc thẻ thanh toán.

### 13.1. Hai giai đoạn sử dụng

- **Chuẩn bị/phát triển:** tải installer, SDK, dependency và Android SDK khi có Internet; kiểm tra tương thích; khóa phiên bản; build, test và cài app thử. Không hứa cài mới hoặc build lần đầu được khi hoàn toàn không có Internet.
- **Vận hành đã chuẩn bị:** laptop chạy database/backend/Admin; điện thoại đã cài app, nhận quyền ghi và tải đủ dữ liệu trận. Các luồng giải cơ bản hoạt động trong LAN không cần Internet. Nếu không liên lạc được laptop, điện thoại tiếp tục các trận đã đủ điều kiện offline; Admin chỉ thấy dữ liệu server đã nhận.

Hướng dẫn không cho phép cài đặt, thay Firewall, chạy migration, tạo tài khoản hay khôi phục database tự động chỉ vì người đọc mở tài liệu. Mỗi bước thao tác phải nằm trong task triển khai hoặc vận hành được giao.

### 13.2. Baseline công cụ: ứng viên, chưa phải khóa phiên bản

Không dùng từ `latest` trong manifest/lock để tạo build khác nhau giữa các máy. Bảng này chọn nhánh ứng viên từ nguồn chính thức; task nền tảng phải kiểm tra trên laptop thật và ghi **exact version** vào `docs/toolchain.lock.md` trước khi giao các task sản phẩm phụ thuộc.

| Công cụ | Baseline ứng viên | Điều kiện khóa |
|---|---|---|
| Windows | Bản Windows 64-bit đang được hỗ trợ, phù hợp phần cứng laptop | Ghi edition/build, kiến trúc CPU, RAM/dung lượng trống; đối chiếu Android Studio/Flutter; không tự mua hoặc nâng OS |
| Git for Windows | Maintained stable, đúng kiến trúc máy | Ghi bản Git và nguồn installer chính thức; không bắt buộc GitHub account để dùng Git local |
| Node.js/npm | Node **24 LTS**, npm đi kèm làm ứng viên | Ngày kiểm tra, Node 24 và 22 là LTS, 26 còn Current; khóa patch Node/npm sau khi tool web thực tế chạy được |
| Python | CPython **3.14** làm ứng viên đầu; **3.13** là phương án tương thích còn được hỗ trợ | Khóa patch, kiểm tra FastAPI/SQLAlchemy/Alembic/PostgreSQL driver và toàn bộ wheel trên Windows; không tự hạ nhánh khi dependency lỗi |
| FastAPI và Python packages | Stable tương thích Python đã chọn | Khóa exact dependency và dependency gián tiếp bằng cơ chế lock được plan chọn; không cài package global cho dự án |
| PostgreSQL | **18** làm ứng viên đầu; **17** là phương án còn được hỗ trợ | Khóa major/minor server và client tools; không chọn 19 RC làm baseline vận hành |
| Flutter/Dart | Flutter **stable**, Dart đi kèm đúng Flutter SDK | Khóa exact Flutter version/revision và Dart; không nâng Dart độc lập khỏi Flutter |
| Android Studio | Stable tương thích Flutter đã chọn | Ghi exact Studio build, SDK Platform, Build-Tools, Platform-Tools, Command-line Tools và các native tool cần dùng |
| JDK/JBR, AGP, Gradle, Kotlin | Ưu tiên JBR đi kèm Android Studio nếu tương thích | Khóa cả bộ; đối chiếu AGP release compatibility và Gradle/JDK; không chọn mỗi thành phần theo bản mới nhất |
| Drift/SQLite | Stable native tương thích Flutter/Dart | Khóa Drift, generator và SQLite native dependency sau khi test transaction, migration và restart trên Android |
| Trình duyệt Admin | Trình duyệt hiện có còn được hỗ trợ | Ghi tên/version đã kiểm tra và viewport; không tự mặc định hỗ trợ mọi trình duyệt |

Nguồn baseline: [Git Windows](https://git-scm.com/install/windows), [Node releases](https://nodejs.org/en/about/previous-releases), [Python supported versions](https://devguide.python.org/versions/), [FastAPI First Steps](https://fastapi.tiangolo.com/tutorial/first-steps/), [PostgreSQL versioning](https://www.postgresql.org/support/versioning/).

`docs/toolchain.lock.md` là deliverable **tương lai**, chưa được tạo trong bước viết tài liệu này. Nội dung bắt buộc: version thực tế, installer/source URL, ngày kiểm tra, hệ điều hành/CPU, lựa chọn package manager, vị trí manifest/lock của từng app, kết quả smoke test, ghi chú tương thích và người xác nhận. Chưa pass smoke test thì ghi `CANDIDATE`, không ghi `VERIFIED`.

### 13.3. Cài môi trường lần đầu

#### 13.3.1. Chuẩn bị máy và thư mục

1. Kiểm tra cấu hình laptop với yêu cầu hiện hành của [Android Studio trên Windows](https://developer.android.com/studio/install). Ưu tiên điện thoại Android thật nếu laptop hạn chế RAM; emulator là lựa chọn phát triển, không phải điều kiện vận hành giải.
2. Giữ repo trong thư mục dự án đã chọn. Đặt SDK/caches ở đường dẫn riêng dễ kiểm soát, tránh đặt Flutter trong vị trí yêu cầu quyền quản trị hoặc đường dẫn gây vấn đề cho toolchain. Không đổi tên thư mục người dùng Windows.
3. Dành thư mục riêng ngoài Git cho backup, installer đã kiểm chứng và cấu hình bí mật. Không đưa database đang chạy, dump, `.env`, signing key hoặc dữ liệu cá nhân vào commit.
4. Chỉ dùng tài khoản quản trị Windows khi installer/cấu hình hệ thống cần. Chạy dev và app hàng ngày bằng tài khoản thường.

#### 13.3.2. Git và Node.js

- Cài Git từ trang chính thức. Mở PowerShell mới sau khi installer cập nhật PATH.
- Tải Windows installer của nhánh Node LTS ứng viên từ [Node Downloads](https://nodejs.org/en/download). Chọn đúng kiến trúc; dùng npm đi kèm trước khi có lý do thay package manager.
- Không chạy lệnh tạo React/Vite project trong bước cài môi trường. Việc scaffold source thuộc task riêng sau khi contract và cấu trúc repo được duyệt.

Các lệnh tool thật, chỉ kiểm tra sau khi cài:

```powershell
git --version
node --version
npm --version
```

Kết quả phải khớp bản đã khóa. Nếu máy có nhiều bản Node, sửa lựa chọn PATH/version theo quy trình được duyệt; không xóa cài đặt dùng bởi dự án khác.

#### 13.3.3. Python và backend

- Theo [Python Windows](https://docs.python.org/3/using/windows.html) để cài Python Install Manager/runtime phù hợp. Máy dùng launcher cũ cần nhận diện trước khi dùng lệnh của manager mới; không gỡ Python đang phục vụ ứng dụng khác.
- Xác nhận interpreter được chọn đúng nhánh đã khóa. Dùng virtual environment riêng cho backend; lệnh `python` toàn máy có thể trỏ sang bản khác khi thêm runtime.
- Lệnh chính thức để tạo venv là `python -m venv <đường_dẫn>`. Ví dụ dưới đây chỉ dùng **sau khi đã có thư mục backend** và interpreter `python` đã được kiểm chứng đúng version; không cần kích hoạt bằng script nếu dùng trực tiếp executable trong venv.

```powershell
python --version
python -m venv .venv
.\.venv\Scripts\python.exe --version
.\.venv\Scripts\python.exe -m pip --version
```

Đây là lệnh Python thật; `.venv` là môi trường cục bộ cần tạo sau, không phải file đã có sẵn. Đứng trong thư mục backend khi thực hiện. Cài dependency từ manifest/lock của repo sau task nền tảng, không dùng một chuỗi `pip install ...` không khóa phiên bản để dựng bản chạy giải. Không hạ Execution Policy toàn máy chỉ để activate venv. [Nguồn virtual environment FastAPI](https://fastapi.tiangolo.com/virtual-environments/).

#### 13.3.4. PostgreSQL

1. Dùng [Windows installer được PostgreSQL liên kết](https://www.postgresql.org/download/windows/). Cài server và command-line tools; pgAdmin là tiện ích quản trị tùy chọn. Không cần StackBuilder hoặc add-on trả phí cho core.
2. Chọn major đã khóa, lưu port/service name thực tế. Ví dụ 5432 chỉ là port mặc định phổ biến, không được tự thay cấu hình nếu máy đã dùng port đó.
3. Tạo database riêng của ứng dụng và role tối thiểu cần thiết theo task nền tảng. Không cho backend chạy bằng PostgreSQL superuser trong vận hành. Role chạy app, role migration và quyền backup/restore phải được quy định rõ.
4. Server chỉ nghe loopback; quy tắc xác thực chỉ cho backend local. Không mở PostgreSQL cho điện thoại và không tạo rule Firewall inbound cho cổng database.
5. Quản lý mật khẩu bằng cấu hình local ngoài Git; `.env.example` tương lai chỉ có tên biến và giá trị minh họa vô hại.

Các lệnh tool thật sau khi PostgreSQL `bin` đã có trong PATH:

```powershell
psql --version
pg_dump --version
pg_restore --version
```

Version client phải được khóa và kiểm tra tương thích server. Việc lệnh tồn tại chưa chứng minh database kết nối được hoặc schema đã migrate.

#### 13.3.5. Flutter, Android Studio và JDK

1. Cài [Flutter SDK stable cho Windows](https://docs.flutter.dev/install/manual), thêm thư mục `bin` vào PATH. Dart đi kèm SDK; không cài một Dart khác làm mặc định cho project này.
2. Cài [Android Studio stable](https://developer.android.com/studio/install); plugin Flutter không thay thế Flutter SDK. Dùng SDK Manager để cài bộ Android SDK/tool đúng tài liệu [Flutter Android setup](https://docs.flutter.dev/platform-integration/android/setup). Trang hiện hành chỉ dẫn API 36; exact SDK/build tools cuối cùng phải theo bộ Flutter/plugin đã được kiểm tra.
3. Kiểm tra JDK mà Flutter thực sự dùng qua `flutter doctor -v`. Theo [Android JDK documentation](https://developer.android.com/build/jdks), bộ AGP/Gradle quyết định JDK tương thích; không kết luận `java --version` ở PATH là JDK Gradle đang dùng. Không cài Oracle JDK thương mại để chữa lỗi một cách mặc định.
4. Dùng Android Studio SDK Manager để bổ sung tool thiếu. Khi được yêu cầu, người phát triển đọc và chấp nhận Android SDK licenses; không để agent chấp nhận điều khoản thay người dùng một cách ngầm định.
5. Trên Android thật: bật Developer options/USB debugging khi phát triển, cắm USB, xác nhận tin cậy laptop, dùng OEM driver nếu Windows yêu cầu. App vận hành đã cài không cần duy trì USB debugging.

Các lệnh tool chính thức; không tạo source sản phẩm:

```powershell
flutter --version
flutter doctor -v
flutter doctor --android-licenses
flutter devices
```

Lệnh licenses có bước đồng ý điều khoản, không phải kiểm tra chỉ đọc. Chỉ chạy khi người phát triển đã quyết định thực hiện. `flutter doctor` không cần xanh cho Windows Desktop/Xcode nếu phạm vi đang kiểm tra chỉ là Android; lỗi Android toolchain vẫn phải giải quyết.

Đối với SQLite/Drift, theo [Drift native platforms](https://drift.simonbinder.eu/platforms/vm/) và [Drift setup](https://drift.simonbinder.eu/setup/). Chọn tổ hợp native package theo version thực tế; không sao chép hướng dẫn cũ và tự thêm thư viện SQLite đã không còn cần. Dependency mobile được quản lý trong manifest/lock của Mobile, không yêu cầu cài PostgreSQL hoặc SQLite server trên điện thoại.

#### 13.3.6. Giới hạn iOS

Windows dùng để phát triển Android và giữ source Flutter cho iOS. Build/ký/test iOS cần máy macOS và Xcode hợp lệ; việc Flutter hỗ trợ iOS không biến Windows thành máy build iOS. Không đưa build iOS hoặc phát hành App Store vào gate Windows. Nếu cần vận hành iOS, mở task riêng về máy Mac, provisioning/signing, thiết bị và cách phân phối; không tự mua Apple Developer. [Flutter iOS setup](https://docs.flutter.dev/platform-integration/ios/setup).

### 13.4. Workflow phát triển và contract script tương lai

**Các script trong bảng sau là đề xuất entrypoint cần được tạo, kiểm thử và đồng bộ với plan; hiện chưa tồn tại, chưa chạy được.** Không báo thành công bằng cách chỉ có file script rỗng. Các tên tham số phải được chốt cùng task nền tảng; nếu plan chọn tên khác thì cập nhật đồng bộ tất cả tài liệu.

| Lệnh repo dự kiến chưa tồn tại | Input/điều kiện | Kết quả và quy tắc |
|---|---|---|
| `infra/scripts/doctor.ps1` | Toolchain lock, manifest, cấu hình local | Kiểm tra tool/version/port/config; không cài package, không in secret, không migrate; exit 0 khi đạt, khác 0 khi lỗi |
| `infra/scripts/start-local.ps1 -Mode dev -BindAddress <loopback>` hoặc chọn BindAddress IP-LAN đã duyệt | Dependency đã cài từ lock, DB dev có sẵn | Khởi động tiến trình dev của repo, in URL và log đã lọc secret; không tự seed/reset/migrate DB; binding LAN phải chủ động chọn |
| `infra/scripts/check.ps1 -TaskId <T-ID>` | Môi trường test và DB test riêng | Chạy các gate có liên quan, gồm fixture Dart/Python; thất bại nếu gate bắt buộc lỗi; không trỏ vào database vận hành |
| `infra/scripts/start-local.ps1 -Mode event` hoặc `infra/scripts/stop-local.ps1` | Bản build đã kiểm chứng, cấu hình LAN riêng | Start bản chạy giải không hot reload; Stop chỉ tiến trình do script sở hữu, không kill toàn bộ Python/Node/PostgreSQL trên máy |
| `infra/scripts/backup.ps1 -DatabaseName ... -OutputDirectory ...` | DB nguồn được chỉ định, quyền backup, thư mục đích ngoài Git | Tạo archive mới + manifest/hash, không ghi đè; báo rõ dữ liệu server tại thời điểm dump, không hứa có event còn trên điện thoại |
| `infra/scripts/restore-check.ps1 -BackupFile ... -TargetDatabaseName ...` | Archive đáng tin, DB đích mới có tên riêng | Tạo/khôi phục DB kiểm thử, kiểm tra schema/dữ liệu/replay, không dùng `--clean`, không đổi kết nối ứng dụng, không đụng DB đang chạy |

Tất cả script cần `--help` hoặc trợ giúp PowerShell tương đương, chạy từ vị trí đã ghi rõ, báo lỗi dễ hiểu, trả exit code, không nhúng mật khẩu, không tự mở Firewall hay cổng Internet. Chuỗi khởi động và dọn tiến trình phải xử lý được một thành phần lỗi giữa chừng. Migration, seed demo và reset dữ liệu là thao tác riêng có target rõ ràng, không là tác dụng phụ của Start.

Luồng cho developer sau khi có source:

1. Đọc task card, requirement IDs, contract và các file được phép sửa. Kiểm tra trạng thái Git trước khi làm.
2. Dùng bộ version đã khóa. Web dùng lockfile đã commit; `npm ci` là lệnh npm thật nhưng chỉ chạy trong web-admin sau khi có `package.json` và `package-lock.json`. [Nguồn npm ci](https://docs.npmjs.com/cli/v11/commands/npm-ci/).
3. Backend dùng venv và dependency lock đã chọn. Mobile dùng `pubspec.lock` đã commit; không tự chạy upgrade, không sửa generated contract bằng tay.
4. Dùng DB dev/test riêng, tuyệt đối không lấy database đang chạy giải làm nơi test migration/reset.
5. Chạy backend trước, rồi Admin/Mobile theo config. Dev hot reload chỉ hỗ trợ giao diện/code; không bảo đảm state chấm điểm bền vững nếu restart process. Mọi phép thử crash/offline phải đánh giá SQLite sau khi đóng/mở app thật.
6. Kiểm tra đúng gate của task rồi review diff. Thay source, version hoặc contract thì cập nhật tài liệu/test có liên quan. Không nâng dependency để tiện làm một task chức năng.

`flutter analyze`, `flutter test`, `flutter pub get`, `flutter run` là lệnh Flutter thật, nhưng cần source Mobile đã scaffold; không gọi được để chứng minh sản phẩm hoạt động trong giai đoạn tài liệu. Ví dụ `flutter run` sau này phải chọn thiết bị Android và cấu hình môi trường đúng task. [Flutter CLI](https://docs.flutter.dev/reference/flutter-cli).

### 13.5. Cấu hình LAN

#### 13.5.1. Hợp đồng kết nối

- Laptop và điện thoại vào cùng mạng LAN được tin cậy; không cần public Internet khi đã chuẩn bị. Không bật port forwarding/router hoặc tunnel public trong P0.
- `127.0.0.1`/`localhost` trên điện thoại là chính điện thoại. Mobile phải dùng IP LAN của laptop và cổng backend đã cấu hình.
- Backend profile LAN phải nghe trên interface phù hợp; bind loopback đơn thuần chỉ cho chính laptop truy cập. `0.0.0.0` là địa chỉ lắng nghe, không phải URL nhập vào điện thoại.
- Port backend và port Admin lấy từ cấu hình; không ghi IP cố định vào nghiệp vụ. PostgreSQL vẫn loopback. Ưu tiên IP reservation trên router khi chủ mạng cho phép; nếu đổi IP phải cập nhật địa chỉ kết nối, không sửa code.
- Web dev origin/CORS/WebSocket origin phải allowlist đúng URL đang dùng. Native Mobile không được coi là đã bảo mật chỉ vì không chịu CORS của trình duyệt.
- HTTP/WS chỉ là profile LAN thử nghiệm có kiểm soát. Android có chính sách cleartext; cần cấu hình flavor môi trường theo [Android Network Security Configuration](https://developer.android.com/privacy-and-security/security-config), kiểm tra trên APK/thiết bị thực tế. Không tắt kiểm tra chứng chỉ hoặc nới policy của bản Internet để chữa lỗi LAN.

#### 13.5.2. Firewall và chẩn đoán

Chỉ mạng tin cậy mới dùng Windows Private profile. Giữ Firewall bật; không tắt antivirus, không mở PostgreSQL và không tạo rule mọi port/mọi mạng. Rule tối thiểu: inbound TCP đúng port backend, đúng local IP/interface nếu cần, nguồn là subnet LAN cụ thể hoặc thiết bị được chỉ định, profile Private. Chỉ mở port Admin nếu cần dùng Admin từ thiết bị khác; Admin trên laptop không cần mở cổng web ra toàn LAN.

Thay đổi rule là thao tác hệ thống của người có quyền, làm sau khi xác nhận port/subnet thực tế; không do script Start tự thực hiện. Có thể tạo rule qua Windows Defender Firewall Advanced Security hoặc cmdlet theo [New-NetFirewallRule](https://learn.microsoft.com/en-us/powershell/module/netsecurity/new-netfirewallrule). Ghi lại tên/phạm vi rule để thu hẹp hoặc gỡ đúng rule của dự án khi không dùng.

Kiểm tra theo thứ tự:

1. Laptop có cắm nguồn, không sleep; đúng Wi-Fi; địa chỉ mạng không thay đổi.
2. PostgreSQL service chạy; backend kết nối DB; backend health/readiness contract tương lai báo DB/schema sẵn sàng. Chưa có endpoint thì không tự bịa URL `/health` đã hoạt động.
3. Truy cập backend từ laptop bằng loopback, sau đó bằng IP LAN. Loopback được nhưng IP LAN không được thường cần kiểm tra bind/interface/Firewall.
4. Truy cập từ thiết bị LAN khác; kiểm tra đúng cổng, Firewall Private và AP/client isolation trên Wi-Fi/guest network. Ping thất bại không đủ kết luận backend chết vì ICMP có thể bị chặn.
5. Điện thoại đọc API được nhưng app không được: kiểm tra base URL, schema HTTP/HTTPS, cleartext policy, quyền app, auth và version contract. API hoạt động nhưng Dashboard không realtime thì kiểm tra WebSocket/origin và reconnect.
6. Nếu buộc phải ở Wi-Fi guest cô lập, đổi sang LAN có quyền sử dụng hoặc giải pháp mạng được duyệt; không tự thay cấu hình router của địa điểm.

### 13.6. Hướng dẫn vận hành mỗi ngày

Tên menu dưới đây mô tả chức năng dự kiến; nhãn thực tế phải được cập nhật khi UI có source. Người vận hành thường ngày không cần Android Studio, SDK hoặc Git để chấm trận đã được cài app.

#### 13.6.0. Tạo và chuẩn bị một giải mới — người điều hành

1. Đăng nhập tài khoản được cấp quyền. Xác nhận đang ở môi trường và giải đúng; chọn Việt/English nếu muốn. Tài khoản không có quyền giải khác không được xem dữ liệu giải đó.
2. Tạo giải: tên, địa điểm, ngày giờ và timezone. Thêm sân; mã sân là nhãn hiển thị, không dùng nhãn làm khóa liên kết.
3. Tạo từng nội dung thi đấu. Chọn Side-out đánh đôi và profile game/timeout/đổi sân đã được duyệt. Nếu format, tie-break hoặc quy trình xác nhận chưa chốt, hệ thống phải chỉ rõ phần thiếu trước hành vi cần nó.
4. Tạo/chọn hồ sơ VĐV, lập đội đúng hai người và gán nội dung. Xem cảnh báo trùng; không tự merge/xóa người cùng tên. Một VĐV dự nhiều nội dung cần kiểm lịch xuyên nội dung.
5. Tạo bảng, phân đội thủ công/ngẫu nhiên theo lựa chọn đã duyệt. Xem preview cặp vòng tròn, số trận, thứ tự và cảnh báo liên tiếp; chỉ áp dụng sau kiểm tra, không sinh lại bảng đã có trận được checkout/đấu.
6. Thiết lập tiêu chí xếp hạng theo điều lệ đã xác nhận. Nếu còn hòa chưa giải được, giữ unresolved và quyết định có quyền; không chọn đội đi tiếp bằng tên hoặc ID.
7. Tạo nhánh theo mẫu được duyệt: nguồn trực tiếp/thứ hạng bảng/thắng hoặc thua trận/selection policy/BYE rõ ràng. Xem preview và cảnh báo cấu trúc/đội trùng/rematch; nguồn chưa đủ giữ đang chờ.
8. Xếp sân, thứ tự hoặc thời gian dự kiến, phân công trọng tài. Kiểm tra xung đột sân, VĐV và trọng tài; nhãn chưa đủ dữ liệu không có nghĩa không trùng. Giờ kết thúc dự kiến không giải phóng sân thực tế.
9. Cho trọng tài nhận nhiệm vụ và tải gói offline khi trận đã đủ điều kiện. Sau checkout, sửa đội/luật/nguồn phải dùng can thiệp phù hợp, không cập nhật âm thầm trên máy chủ.
10. Chuyển giải sang trạng thái vận hành theo điều kiện kiểm tra. Theo dõi Dashboard; trạng thái RUNNING vẫn cho phép sửa đúng phạm vi. Điểm stale chỉ là điểm cuối server biết.
11. Khi trọng tài gửi kết quả, xem event completeness, tỷ số từng game và tranh chấp. Người có quyền cuối xác nhận theo OPEN-04 đã chốt; kết quả chính thức cập nhật standing/nhánh được phép một lần.
12. Nếu cần sửa: xem trước ảnh hưởng, lý do và các trận đã checkout/đấu. Phần được phép sửa áp dụng nguyên tử; phần được bảo vệ theo policy correction đã duyệt, không đổi đội đang chơi. Tự động hóa phải tôn trọng quyết định tay hoặc báo cần review.
13. Kết thúc giải chỉ sau đối chiếu kết quả/pending/conflict và những thiết bị đã nhận trận. Backup, kiểm tra khả năng restore và giữ lịch sử theo policy đã duyệt.

#### 13.6.1. Trước buổi đấu — người điều hành

1. Cắm nguồn laptop, bật chế độ nguồn phù hợp cho thời gian chạy giải, kiểm tra đồng hồ hệ thống. Không nâng app, database hoặc SDK trong lúc giải đang diễn ra.
2. Chạy PostgreSQL, backend và bản build Admin bằng quy trình Start đã được kiểm thử. Xác nhận đúng database/giải đang chọn; không mở nhầm môi trường demo/test.
3. Đăng nhập Admin. Giao diện lần đầu là tiếng Việt; có thể đổi sang English trong phần ngôn ngữ. Tên VĐV/đội là dữ liệu gốc, không bị dịch hoặc mất dấu.
4. Kiểm tra giải/nội dung, luật/format đã duyệt, 4 VĐV mỗi trận, bảng/nhánh, sân, lịch và phân công. Không để tie-break/Lucky Loser/approval policy đang thiếu thành quyết định ngầm.
5. Cho từng trọng tài kết nối laptop, đăng nhập, nhận đúng nhiệm vụ, xác nhận thiết bị sở hữu quyền ghi và tải đủ dữ liệu offline. Chưa tải đủ hoặc chưa có quyền hợp lệ thì không bắt đầu.
6. Tạo bản backup đầu buổi. Kiểm tra một trận thử tách khỏi dữ liệu giải thật để xác nhận API, đồng bộ và Dashboard.

#### 13.6.2. Happy path — trọng tài

1. Mở danh sách trận được giao; đối chiếu đúng sân, hai đội và điều lệ. Điểm danh riêng đủ bốn người.
2. Ghi kết quả phương thức chọn công bằng và lựa chọn của hai đội, chọn đầu sân vật lý, starting server cho từng đội; xem preview bốn VĐV, server/receiver và xác nhận setup.
3. Bắt đầu game `0–0–2`. Sau mỗi pha, bấm đúng một nút **đội thắng pha**, engine tự quyết định điểm/lượt giao. Không dùng hai nút như nút `+1`.
4. Dùng Replay khi trọng tài quyết định đánh lại; dùng Undo/correction khi nhập sai theo quyền và workflow. Không bấm chuỗi điểm giả để sửa tỷ số.
5. Chọn đúng đội khi timeout, theo dõi nhắc giờ và xác nhận tiếp tục. Khi app nhắc đổi sân, chỉ xác nhận sau khi hai đội đổi đầu sân thực tế; Flip View chỉ đổi bản vẽ.
6. Kết thúc game theo luật, xác nhận setup game tiếp theo nếu còn. Kết thúc match, đối chiếu tỷ số từng game và gửi kết quả.
7. Kiểm tra ACK, pending/conflict và trạng thái xác nhận chính thức. Trận hoàn tất trên điện thoại không tự đồng nghĩa trận đã chính thức trên server.

#### 13.6.3. Điều chỉnh thủ công và cập nhật đang diễn ra

- Admin có thể điều chỉnh sân/lịch hoặc slot chưa khóa trong phạm vi quyền, có kiểm tra xung đột, preview ảnh hưởng, xác nhận và audit. Không coi thao tác kéo thả thành quyền bỏ qua ràng buộc.
- Trận đã bắt đầu dùng snapshot luật/đội phù hợp thời điểm bắt đầu; đổi cấu hình giải không tự đổi luật trận đang chấm.
- Sửa điểm/kết quả đang live phải đi qua workflow được cấp quyền và phối hợp quyền ghi. Không để Admin và điện thoại đồng thời phát hai lịch sử hợp lệ.
- Nếu sửa nguồn kết quả làm thay đội đi tiếp, chỉ cập nhật tự động khi trận phụ thuộc chưa bắt đầu/chưa khóa; các trường hợp còn lại phải chặn cascade và xử lý can thiệp.
- Dashboard nhận state server đã chấp nhận. Nếu mất realtime, nạp lại snapshot/revision khi reconnect; không suy điểm điện thoại từ thời gian hoặc dự đoán pha.

#### 13.6.4. Mất kết nối hoặc laptop ngừng chạy

- Mobile đã đủ dữ liệu và quyền offline tiếp tục lưu từng sự kiện vào SQLite. Trọng tài kiểm tra thông báo đã lưu cục bộ và số sự kiện chờ; không clear data, gỡ app hoặc đổi điện thoại khi còn pending.
- Nếu ứng dụng báo lỗi ghi cục bộ, không tiếp tục coi các lần bấm là đã được lưu; tạm dừng xử lý theo quy trình sự cố, giữ biên bản điểm hiện tại và bằng chứng.
- Laptop/backend ngừng thì Admin không hoạt động; điểm Dashboard còn lại là điểm server biết cuối cùng. Không gọi đó là live.
- Khi nối lại, app gửi queue tự động, server kiểm chứng và ACK. Trọng tài kiểm tra pending về 0, không conflict, tỷ số khớp. Nếu conflict, giữ dữ liệu hai phía và chuyển người có quyền đối soát; không chọn đè bản mới nhất.
- Bàn giao trọng tài/thiết bị bằng quy trình chuyển quyền đã thiết kế. Không đăng nhập thiết bị thứ hai và chấm tiếp độc lập để chữa lỗi máy đầu.
- Nếu mất thiết bị chứa event chưa gửi, database server/backup không thể tự khôi phục phần chưa từng nhận; dùng quy trình đối soát với biên bản hợp lệ.

#### 13.6.5. Kết thúc buổi

1. Kiểm tra trực tiếp từng thiết bị còn nhiệm vụ: không còn queue chờ/transaction lỗi. Server không thể biết chắc queue hiện tại trên một thiết bị đang offline chỉ từ snapshot cuối.
2. Đối chiếu các trận local finished, ACK, chờ duyệt và chính thức; xử lý conflict trước khi dùng kết quả cho bảng/nhánh.
3. Backup sau buổi, kiểm tra archive và lưu bản thứ hai trên nơi đã được duyệt. Không xóa bản tốt trước khi bản mới đã được xác minh.
4. Stop các tiến trình ứng dụng theo quy trình; giữ PostgreSQL service nếu còn ứng dụng khác dùng. Đóng buổi không tự xóa SQLite/audit.

#### 13.6.6. Xử lý lỗi thường gặp theo vai trò

| Hiện tượng | Người dùng thực hiện | Dữ liệu cần giữ |
|---|---|---|
| Không thấy nhiệm vụ | Kiểm đúng tài khoản/giải, kết nối laptop, yêu cầu người điều hành kiểm phân công | Không tự tạo trận khác để chấm thay |
| Đã tải trận nhưng chưa được bắt offline | Xem trạng thái đủ dữ liệu và quyền bắt đầu; kết nối để nhận quyền tài nguyên khi sân/người đã sẵn sàng | Không đổi trạng thái sẵn sàng bằng tay hoặc dùng thiết bị thứ hai |
| Phiên đăng nhập hết hạn | Khi có kết nối, đăng nhập lại đúng tài khoản theo hướng dẫn rồi để app tiếp tục đồng bộ | Giữ log/queue; không gỡ app hoặc clear data |
| Queue không giảm | Kiểm địa chỉ laptop/kết nối/phiên; đọc lỗi cụ thể và chuyển người có quyền nếu là tranh chấp | Giữ cả event đã ACK và pending; không bấm gửi với ID mới |
| Hiện Cần đối soát | Dừng thao tác can thiệp làm chồng lịch sử, báo người điều hành/trọng tài có quyền và đối chiếu biên bản | Giữ hai phía dữ liệu; không tự chọn bản gửi sau |
| Nhập sai pha | Dùng Undo hoặc correction đúng quyền, xem lại người giao/đỡ và điểm sau thao tác | Không bấm các pha giả để cộng/trừ bù |
| App đóng/mở lại | Mở đúng trận, kiểm điểm/người giao/timer/queue được khôi phục; nếu sai thì giữ máy và báo hỗ trợ | Không reset trận hoặc xóa SQLite |
| Laptop tắt/restart | Trọng tài có quyền offline tiếp tục lưu; người điều hành khởi động lại đúng cấu hình và kiểm dữ liệu sau nối lại | Không coi Dashboard cũ là live hoặc khởi tạo database rỗng |
| Mất máy trọng tài | Báo ngay, xác định mốc cuối server biết và bàn giao cưỡng chế theo quyền | Không hứa khôi phục điểm chưa từng gửi; giữ biên bản ngoài sân |
| Vừa khôi phục server từ backup | Làm theo quy trình đối soát mục 14, xác nhận đúng thiết bị/trận trước cấp quyền lại | Không xóa ACK cũ/queue hoặc tự phát lại vào server mới |

Tài liệu phát hành phải dùng nhãn và vị trí nút thật của UI; bảng này hiện mô tả chức năng dự kiến, không khẳng định màn hình đã tồn tại.

### 13.7. Ngôn ngữ vi/en

Đây là contract sản phẩm cần được thực hiện đồng thời ở Admin và Mobile:

- Lần dùng đầu mặc định `vi`, độc lập ngôn ngữ Windows/điện thoại. Người dùng chủ động chọn `vi` hoặc `en`; lưu lựa chọn trên thiết bị, khôi phục sau restart; locale không hỗ trợ fallback về `vi`.
- Bản dịch được đóng gói trong app/web build và hoạt động offline. Mọi nút, nhãn sân, lỗi, trạng thái mạng/approval, dialog xác nhận và nội dung trợ giúp vận hành phải có cả hai ngôn ngữ.
- Backend trả error code/parameters ổn định để client dịch; không dùng câu lỗi tiếng Anh làm mã nghiệp vụ. Log/audit giữ event/type/ID chuẩn, ngôn ngữ hiển thị không thay đổi dữ liệu trận.
- Tên Unicode, tên giải, đội, VĐV và dữ liệu người dùng nhập giữ nguyên; không dịch hoặc tự bỏ dấu. Câu hô điểm vẫn suy từ cùng state và thứ tự phục vụ/đỡ/ordinal, không đổi logic khi đổi ngôn ngữ.
- Chuyển ngôn ngữ giữa trận không reset state, thay quyền giao, làm mất queue hoặc sinh scoring event. Các nhãn English dài hơn vẫn không làm tràn màn hình/ngăn nút chấm chính.
- Mobile dùng localization resources/generator phù hợp Flutter; theo [Flutter internationalization](https://docs.flutter.dev/ui/internationalization). Web dùng resource keys và cơ chế i18n được plan chọn, không chèn text trực tiếp rải trong component.

Nghiệm thu thao tác: mở app mới thấy tiếng Việt → chọn English → đóng/mở vẫn English → mất mạng vẫn đổi được sang tiếng Việt → điểm/receiver/pending không thay đổi. Tên menu cụ thể và vị trí bộ chọn ngôn ngữ phải được review khi có UI.

### 13.8. Backup và thử khôi phục an toàn

#### 13.8.1. Nội dung cần bảo vệ

- PostgreSQL backup chứa dữ liệu **đã tới server**: event log, snapshot, kết quả, audit và cấu hình nghiệp vụ. Pending trong SQLite của điện thoại chưa có trong dump; phải theo dõi đồng bộ riêng.
- Giữ bản app/build identifier, schema migration version, rules/contract version, thời điểm dump, DB nguồn và hash trong manifest backup. Không gắn dump của phiên bản cũ vào app mới rồi tự chạy mọi migration.
- Thư mục backup ngoài repo, quyền truy cập giới hạn. Dump có thể chứa dữ liệu cá nhân hoặc dữ liệu xác thực dạng hash, không được đưa lên chat công khai/Git hoặc dùng làm fixture.
- Secret, signing key và cấu hình vận hành phải có phương án sao lưu riêng có kiểm soát. Không in password/connection string ra log, không ghi password vào dòng lệnh hoặc commit. Bản dump một database không tự chứa mọi role/global object; tài liệu khôi phục phải nêu cách tạo lại role/ownership tối thiểu.
- Lịch giữ/xóa, ổ thứ hai và yêu cầu mã hóa là quyết định vận hành cần chốt; không tự xóa backup theo một con số ngày chưa duyệt. Một bản trên cùng laptop chưa bảo vệ được hỏng/mất laptop.

#### 13.8.2. Tạo dump

Dùng custom archive để kiểm tra/khôi phục bằng `pg_restore`; dùng `--file`, không chuyển binary dump qua pipeline PowerShell. `pg_dump` có thể tạo snapshot nhất quán khi DB đang dùng; phải kiểm tra exit code và cảnh báo. [PostgreSQL pg_dump](https://www.postgresql.org/docs/current/app-pgdump.html).

Ví dụ dưới đây là lệnh PostgreSQL/PowerShell thật nhưng **tên DB, role, port và thư mục là ví dụ phải thay theo cấu hình đã được xác nhận**; chúng chưa được tạo. Không chạy nguyên khối trước khi biết target. Thư mục đích ngoài Git phải tồn tại và người vận hành có quyền ghi. `--password` yêu cầu nhập tương tác, không để mật khẩu trong command history.

```powershell
$backupDirectory = 'E:\PickRefereeBackups'
if (-not (Test-Path -LiteralPath $backupDirectory -PathType Container)) {
    throw 'Thư mục backup chưa tồn tại; xác nhận đích trước khi tiếp tục.'
}
$backupSuffix = [guid]::NewGuid().ToString('N')
$backupFile = Join-Path $backupDirectory ('pick_refree_{0}_{1}.dump' -f (Get-Date -Format 'yyyyMMdd_HHmmss'), $backupSuffix)
if (Test-Path -LiteralPath $backupFile) {
    throw 'File đích đã tồn tại; chọn tên mới, không ghi đè.'
}
pg_dump --host 127.0.0.1 --port 5432 --username pickle_backup --password --dbname pick_refree --format custom --file $backupFile
if ($LASTEXITCODE -ne 0) {
    throw 'Backup thất bại; không đánh dấu bản dump là hợp lệ.'
}
$backupFile
```

Nếu exit code khác 0, không đánh dấu backup thành công. Sau khi dump thành công, dùng lệnh read-only dưới đây với **đúng file vừa tạo**:

```powershell
pg_restore --list $backupFile
if ($LASTEXITCODE -ne 0) {
    throw 'Không đọc được archive; dừng quy trình xác minh.'
}
Get-FileHash -Algorithm SHA256 -LiteralPath $backupFile
```

Các đoạn lệnh dùng chung biến `$backupFile` trong cùng phiên PowerShell. Nếu mở phiên mới, chọn rõ archive đã tạo và xác minh nguồn/hash trước khi gán biến, không tự đoán file mới nhất. Script backup thực tế phải dùng tên duy nhất và cơ chế chống ghi đè; không chỉ dựa vào một tên ngày giờ tĩnh. File có hash hoặc liệt kê được chưa chứng minh khôi phục hoàn chỉnh; cần diễn tập ở DB riêng. Không sao chép trực tiếp thư mục data của PostgreSQL đang chạy để coi là backup hợp lệ.

#### 13.8.3. Restore drill vào database riêng

1. Chọn archive do mình quản lý, ghi nhận nguồn/hash/version. Chỉ restore bản đáng tin; archive có thể thực thi nội dung database khi khôi phục.
2. Dùng role kiểm thử có quyền cần thiết, tạo **database mới hoàn toàn** với tên riêng. Nếu database đích đã tồn tại hoặc lệnh tạo thất bại thì dừng, chọn tên mới; không drop database để làm lại.
3. Đảm bảo backend/Admin/Mobile đang chạy vẫn trỏ DB vận hành cũ; không đổi `.env` vận hành trong diễn tập. Không dùng `pg_restore --create` vì có thể lấy lại tên database trong archive; không dùng `--clean`.
4. Restore vào DB đích đã xác nhận, dừng khi có lỗi. Lựa chọn `--no-owner --no-acl` phù hợp môi trường diễn tập để tránh áp quyền nguồn ngoài dự kiến; role diễn tập cần sở hữu DB/schema cần thiết.

Các lệnh thật dưới đây dùng **tên/role/đường dẫn minh họa**, chỉ chạy từng bước sau khi đối chiếu. Chỉ chạy lệnh thứ hai khi `createdb` đầu tiên thành công:

```powershell
if (-not (Test-Path -LiteralPath $backupFile -PathType Leaf)) {
    throw 'Phải chọn archive đã xác minh trước khi restore drill.'
}
$restoreSuffix = [guid]::NewGuid().ToString('N').Substring(0, 8)
$restoreDatabase = 'pick_refree_restore_{0}_{1}' -f (Get-Date -Format 'yyyyMMddHHmmss'), $restoreSuffix
createdb --host 127.0.0.1 --port 5432 --username pickle_restore_owner --password --template template0 --encoding UTF8 $restoreDatabase
if ($LASTEXITCODE -ne 0) {
    throw 'Không tạo được database đích mới; dừng, không dùng database đã có.'
}
pg_restore --host 127.0.0.1 --port 5432 --username pickle_restore_owner --password --dbname $restoreDatabase --no-owner --no-acl --exit-on-error --single-transaction $backupFile
if ($LASTEXITCODE -ne 0) {
    throw 'Restore drill thất bại; không chuyển ứng dụng sang database này.'
}
```

[PostgreSQL createdb](https://www.postgresql.org/docs/current/app-createdb.html), [PostgreSQL pg_restore](https://www.postgresql.org/docs/current/app-pgrestore.html).

Sau restore, kiểm tra schema version, số lượng bản ghi quan trọng, điểm/kết quả mẫu, audit, event replay và trạng thái result/branch bằng quy trình test riêng. Chạy bản app kiểm thử với cấu hình riêng nếu cần, không cho điện thoại thật sync vào DB diễn tập. Ghi kết quả restore drill vào biên bản; không tuyên bố thành công chỉ vì có file dump.

Khi cần khôi phục để vận hành thật: đưa hệ thống vào trạng thái bảo trì, giữ bản hiện tại, đối soát server revision/writer epoch với từng thiết bị và queue còn lại, rồi mới thực hiện workflow chuyển DB có quyền. Sau rollback database, thiết bị có thể giữ ACK/event mới hơn backup; không nhận lại sự kiện theo cách ghi đè ngầm. Không tự động thay DB đang chạy từ script restore-check.

### 13.9. Điều kiện hoàn thành task môi trường

- [ ] Có exact toolchain lock và dependency locks; không còn version baseline bị hiểu là bản đã test.
- [ ] Laptop chạy được backend/web, Android build và fixture chung Dart/Python; đã ghi nhận thiết bị/viewports kiểm tra.
- [ ] Các entrypoint thực tế có help, exit code, config rõ, không tự cài/migrate/reset/mở Firewall.
- [ ] Test điện thoại thật qua LAN, mất Internet nhưng còn LAN, mất LAN rồi reconnect, crash/restart và pending/ACK/conflict.
- [ ] `vi` mặc định, đổi `en` và khôi phục lựa chọn; không ảnh hưởng scoring/offline.
- [ ] Có backup thực và restore drill vào DB riêng; không chứa secret trong log/repo; không đụng DB vận hành.
- [ ] Tài liệu sử dụng được cập nhật theo tên màn hình/script thật; toàn bộ câu “dự kiến/chưa tồn tại” được sửa chỉ sau khi có bằng chứng triển khai.

Các test thao tác hệ thống ở đây thuộc kế hoạch tương lai; bước hiện tại chỉ tạo tài liệu, chưa thực thi chúng.

## 14. Phục hồi, kiểm tra hoàn tất và nguồn tham khảo

### 14.1. Khôi phục server từ bản backup cũ

Backup nhất quán không có nghĩa backup mới nhất. Server có thể từng ACK các event sau thời điểm dump; khi restore dump cũ, Mobile vẫn giữ receipt/log đã ACK mà database vừa khôi phục không còn biết. Đây là một tình huống recovery, không phải reconnect bình thường.

Quy trình bắt buộc của T-56/60:

1. Chuyển sang bảo trì trong phạm vi server cần khôi phục. Giữ nguyên database/file hiện có và bằng chứng trên mọi thiết bị; không clear data/reinstall Mobile. Mobile còn grant có thể đang chấm offline, nên cần thông báo vận hành và đối soát trực tiếp theo khả năng liên lạc.
2. Restore vào database mới riêng; xác minh checksum/nguồn, schema, rules/spec versions và dữ liệu. Chưa cho điện thoại giải thật sync vào database diễn tập.
3. Thu thập accepted head/receipts và cả log đã ACK lẫn pending từ các thiết bị được phép. Chỉ thu queue pending là không đủ. Việc thu thập có quyền và không đưa secret/PII vào log công khai.
4. Khi quyết định dùng database đã restore để vận hành, tạo `recovery_generation` mới và `stream_id` mới cho các scope realtime. Hai giá trị không được lấy nguyên từ backup làm thế hệ hiện hành. Restart bình thường không đổi chúng.
5. Thu hồi session/grant cũ theo workflow recovery; không chỉ tăng epoch từ giá trị thấp đã bị rollback trong dump. Mọi grant/snapshot/upload/receipt mang generation để chặn phiên cũ dù số epoch/revision vô tình trùng lại.
6. Client phát hiện generation khác giữ nguyên log, receipt và pending, vào RECONCILING. Không tự reset sequence/ACK, không sửa generation-at-creation của event cũ và không phát lại mù vào accepted stream mới.
7. Đưa log/receipt từ thiết bị vào recovery intake riêng, kiểm nguồn có quyền, fingerprint, luật và bằng chứng. Receipt lưu trên thiết bị là bằng chứng cần kiểm tra, không tự cấp quyền nhập bất kỳ lịch sử nào vào server. Nếu thiết kế dùng chữ ký receipt, schema/key lifecycle phải được review và kiểm thử trước; không tự phát minh thuật toán mật mã.
8. Người có thẩm quyền quyết định phần lịch sử khôi phục/correction; replay bằng engine đúng phiên bản, đối chiếu kết quả/standing/nhánh và các trận đã thi đấu. Mọi quyết định giữ provenance generation cũ/mới. Không renumber event cũ để ép khớp một lịch sử khác.
9. Chỉ mở cấp quyền chấm mới cho các trận đã đối soát đủ hoặc có quyết định can thiệp được ghi rõ. Các thiết bị chưa liên lạc được giữ cờ rủi ro ở phạm vi liên quan; không tuyên bố toàn giải đã đồng bộ chỉ vì server vừa lên.
10. Kiểm tra toàn bộ nguồn kết quả, audit, actual occupancy, writer và Dashboard freshness; cấp snapshot/grant thế hệ mới, reconnect và backup lại trạng thái đã phục hồi.

Không hứa phục hồi phần chỉ tồn tại trên thiết bị đã mất/hỏng hoặc phần server từng ACK nhưng mọi bản sao/log liên quan đều đã mất. Không đổi một receipt cũ thành “chưa từng được server nhận” để che việc rollback dữ liệu. Chính sách thẩm quyền và mất dữ liệu được liên kết OPEN-13/15/16; task chưa có quyết định thì recovery giữ trạng thái cần can thiệp.

### 14.2. Bốn bằng chứng riêng phải có trước nghiệm thu

| Loại bằng chứng | Chứng minh điều gì | Không thay thế được |
|---|---|---|
| Contract/fixture/schema | Hai engine/client hiểu cùng dữ liệu/quy tắc | Durability/locking trên database thật |
| Integration/crash/race | Transaction, ACK, ownership, rollback, restore | Khả năng thao tác ngoài sân trên thiết bị thật |
| User walkthrough | Admin/trọng tài đi được luồng theo tài liệu | Tính đúng mọi nhánh luật và tranh chấp |
| Môi trường/vận hành | Windows/LAN không phí, start/stop/backup/restore | Cam kết hiệu năng khi OPEN-08 chưa chốt |

Mỗi AC-01…47 có evidence hoặc BLOCKED với quyết định còn thiếu. Không đánh PASS bằng đường dẫn test chưa tồn tại. Các tiêu chí sample trong requirement là hành vi; không chuyển thành chỉ chụp màn hình.

### 14.3. Những quyết định bắt buộc trước nhiệm vụ tương ứng

- OPEN-10: xác nhận baseline stack; sau đó T-04 mới khóa exact toolchain thực tế. Bảng phiên bản ứng viên trong mục 13 không phải kết quả đã cài/test.
- OPEN-02/03: các format/điều lệ phải vận hành; chỉ thêm fixture format đã duyệt, không bật scoring thứ hai hoặc biến thể không được yêu cầu.
- OPEN-04/15/16: ai được chốt/can thiệp, giới hạn Undo, hạn offline và forced handover. Quyền thao tác khi RUNNING đã chốt; thẩm quyền phê duyệt chi tiết chưa được tự chọn.
- OPEN-05/06: tie-break, đồng hạng, selection/Lucky Loser, mẫu play-off/BYE và ràng buộc cùng bảng. Thiếu policy thì giữ unresolved.
- OPEN-15 bao gồm lựa chọn correction khi có protected descendant: A chặn áp dụng toàn correction cho tới can thiệp; hoặc B nhận phiên bản kết quả mới và quarantine phạm vi nhánh bị ảnh hưởng. Hai phương án đều phải bảo vệ trận đã chơi; chưa được chọn ngầm.
- OPEN-08/09/14: tải đồng thời, Android/viewports, thời lượng/nghỉ. Chưa có số liệu thì chỉ báo baseline/UNKNOWN, không tự tạo SLA hoặc cam kết tối ưu.
- OPEN-13: retention/đích backup/ổ thứ hai/mã hóa. Không thực hiện xóa tự động hoặc gửi backup ngoài máy khi chưa có policy/quyền phù hợp.

### 14.4. Kiểm tra tài liệu trước bàn giao

- Hai file có phiên bản/ngày, liên kết tham chiếu nhau và giữ nguyên ID yêu cầu gốc; bổ sung v1.1 có ID riêng.
- Một task graph duy nhất T-01…63; mọi thẻ chi tiết kế thừa manifest/allowlist/gates. Không có namespace task từ bản nháp cạnh tranh với graph chính.
- Thuật ngữ DTO dùng snake_case; `match_revision` là revision server của nền trận, `row_revision` là CRUD. `base_match_revision_at_creation` là nguồn gốc candidate; `base_match_revision` là anchor của upload thật đã nhận.
- Tài liệu dùng `requirements` theo nghĩa nội dung yêu cầu không tạo file `requirements.md` thứ hai; file chính xác là `requirement.md`.
- Script, API, app và test đều ghi là dự kiến khi chưa triển khai. Không có tuyên bố đã cài môi trường, đã build hoặc đã chạy AC trong giai đoạn này.
- Cấu trúc/convention thực thi có gate dự kiến và review; không tuyên bố chỉ văn bản đủ bảo đảm model không bao giờ sai.

### 14.5. Nguồn chính thức và phạm vi sử dụng

Nguồn tham khảo dưới đây để kiểm tra luật/công cụ. Khi triển khai cần đối chiếu đúng phiên bản đã khóa, không tự cập nhật nghiệp vụ của trận đang chạy theo trang web thay đổi.

| Nội dung | Nguồn |
|---|---|
| Yêu cầu dự án | [requirement.md v1.1](requirement.md) |
| Luật mặc định | [USA Pickleball Rules](https://usapickleball.org/rules/), [Official Rulebook 2026](https://usapickleball.org/docs/rules/USAP-Official-Rulebook.pdf) |
| Giao dịch/constraint/khóa PostgreSQL | [Constraints](https://www.postgresql.org/docs/current/ddl-constraints.html), [Explicit locking](https://www.postgresql.org/docs/current/explicit-locking.html), [Transaction isolation](https://www.postgresql.org/docs/current/transaction-iso.html) |
| Drift transactions | [Transactions](https://drift.simonbinder.eu/dart_api/transactions/) |
| FastAPI WebSocket và giới hạn in-memory | [WebSockets](https://fastapi.tiangolo.com/advanced/websockets/) |
| Cài Windows/Android và compatibility | Các liên kết chính thức tại mục 13, ghi ngày kiểm tra 22/10/2026 |

Nguồn cạnh tranh trong requirement chỉ là tham khảo UX, không là đặc tả luật hoặc phụ thuộc runtime. Thiết kế journal cursor, anchor, manifest và recovery ở plan là quyết định kiến trúc đề xuất để review; không gắn nhãn “quy định USA Pickleball” cho các cơ chế phần mềm đó.

## 15. Trạng thái task, checkpoint và tiếp tục công việc

### 15.1. Nơi lưu và nguồn có thẩm quyền

Đọc nhanh: [trạng thái hiện hành](docs/task-status.json), [bản bàn giao](docs/handoff.md), [lịch sử](docs/task-history.jsonl). Đây là metadata dự án thật đã có, khác các script/source dự kiến.

| Artifact | Vai trò | Quy tắc |
|---|---|---|
| `docs/task-status.json` | Snapshot hiện hành duy nhất để điều phối/resume | Commit point trạng thái; schema/revision hợp lệ; không chứng minh quyền hoặc kết quả chỉ bằng cờ |
| `docs/task-history.jsonl` | Audit append-only các transition | Mỗi dòng một event; không sửa fail thành pass; không tự replay để nâng status khi snapshot bất thường |
| `docs/handoff.md` | Bản đọc nhanh của checkpoint gần nhất | Có generated_from_state_revision; là projection, không override state/requirement/plan |
| `docs/checkpoints/` | Chi tiết bước dở/checks/side effects của từng attempt | Chỉ tạo khi thật sự làm task; ref lưu trong snapshot, không ghi chat transcript dài |
| `docs/verification/` | Bằng chứng kiểm chứng/review bất biến theo lần chạy | Gắn task/revision/input/output/checks/environment/reviewer thực tế |
| `docs/changes/` | Change record và impact analysis | Áp dụng cho thay task/tài liệu/contract/code; trước và sau thay đổi |
| `docs/decisions/` | Quyết định có nguồn xác nhận | Agent tự viết approved=true không thành quyết định người dùng |

Đã khởi tạo ba file đầu và change record CHG-DOC-20261022-01. Tất cả 63 task sản phẩm là NOT_STARTED, attempts=0, chưa có manifest/approval/evidence. Việc tạo metadata hôm nay không làm T-01/T-06 hoặc bất kỳ task sản phẩm nào VERIFIED. Không có source/script kiểm tra trạng thái đang chạy trong lần cập nhật tài liệu này.

### 15.2. Schema snapshot bắt buộc

Top-level: schema_version, project_id, state_revision, updated_at_utc, source_documents, run_control, task_field_defaults, tasks, checkpoint_index, last_transition. ID task là key; các trường chưa ghi riêng kế thừa task_field_defaults với giá trị null/rỗng/NOT_STARTED, không có mặc định approved hoặc VERIFIED.

| Vùng | Trường và ý nghĩa |
|---|---|
| Source documents | Path, version, SHA-256 để phát hiện thay đổi; full file hash là tín hiệu cần xem impact, không tự invalidate mọi task |
| Run control | run_state, run_id/owner, active_task_id, authorized_scope, authorization_ref, stop_latch, stop_reason, pending_questions, resume_condition |
| Task identity | Task ID, definition_revision, definition_sha256, depends_on, parent/subtask IDs nếu có; task đã dùng ID không được tái sử dụng |
| Manifest/authority | manifest_ref/fingerprint, approval_ref/approved_scope, decision_refs; nguồn xác nhận phải tồn tại và đúng phạm vi |
| Progress | status, implementation_state, attempts/attempt_id, owner_run_id, started_at, updated_at; không giả thời điểm chưa chạy |
| Checkpoint | checkpoint_ref/checkpoint_sha256/task/attempt/definition_revision, last_completed_step, next_safe_action, changed_files, command_in_flight/side_effects, resume_preconditions |
| Verification | required_verification_revision, verified_revision, verification_state, evidence_refs, reviewer_ref, relevant input/output/test/environment fingerprints |
| Blockers | blocker IDs/type/question, impact_change_refs, quyết định cần có và hành động an toàn trước khi tiếp tục |
| Last transition | event_id, previous_state_revision, state_revision, time, actor/run/task/attempt, before/after hoặc patch đủ khôi phục audit, reason, evidence refs |

`definition_sha256` khởi tạo từ nguyên dòng định nghĩa T-* đã chuẩn hóa line ending LF; không dùng nó làm bằng chứng đã code. Runtime evidence còn phải hash input/contract/fixture/test definition/config liên quan. Hash actual working-tree content, không chỉ Git commit: code chưa commit vẫn có thể đổi. Không đưa status/history/handoff/checkpoint hoặc chính evidence vào fingerprint input của nó để tạo vòng tự làm stale.

### 15.3. Status task và điều kiện chuyển

| Status | Ý nghĩa/điều kiện |
|---|---|
| NOT_STARTED | Chưa bắt đầu; không suy blocked chỉ vì mọi dependency tương lai chưa có |
| READY | Coordinator đã xác nhận authorization, approved manifest, deps hiện hành, OPEN/impact/environment đủ |
| IN_PROGRESS | Đã claim attempt, có owner và checkpoint trước mutation |
| IMPLEMENTED | Đã có thay đổi theo task, chưa đủ review/kiểm chứng để sử dụng làm dependency VERIFIED |
| IN_REVIEW | Đang kiểm chứng/review đúng đầu vào hiện hành |
| VERIFIED | DoD/gates/review/checks bắt buộc đạt, evidence còn áp dụng cho required revision và source hiện hành |
| NEEDS_REVALIDATION | Có implementation/bằng chứng cũ, nhưng thay đổi liên quan làm verification hiện tại STALE; giữ evidence cũ |
| INTERRUPTED | Attempt dở sau mất phiên/worker đã dừng được xác nhận; giữ checkpoint và diff |
| BLOCKED_DEPENDENCY | Không đủ dependency; không tự gọi task này để sửa dependency ngoài scope |
| BLOCKED_DECISION | Task được chọn chưa rõ/cần quyết định user; latch toàn lượt WAITING_FOR_USER |
| BLOCKED_REVIEW | Cần reviewer chưa có; không tự ký, lưu checkpoint và WAITING_FOR_REVIEW |
| FAILED | Check bắt buộc thất bại chưa được khắc phục; giữ bằng chứng, không giả PASS |
| CANCELLED | Có quyết định hủy/retire rõ; giữ ID, reason, consumers và audit; không xóa row để quên dependency |

implementation_state và verification_state tách nhau: implementation đã làm không bị xóa khi evidence STALE. VERIFIED chỉ có hiệu lực khi verified_revision phủ required_verification_revision và fingerprint còn đúng. Parent chỉ VERIFIED khi mọi subtask bắt buộc đã VERIFIED hiện hành. Không có trạng thái DONE mơ hồ được dùng thay VERIFIED.

Readiness là kiểm tra tại thời điểm chọn, không phải suy từ task đứng đầu danh sách. Không đánh cả 63 task BLOCKED khi mới khởi tạo. Không chọn CANCELLED hoặc VERIFIED để chạy lại; NEEDS_REVALIDATION chỉ chạy checks cần thiết trước khi quyết định có cần sửa implementation.

### 15.4. Quy trình cập nhật và gián đoạn giữa ba file

Chỉ một coordinator ghi metadata; executor gửi báo cáo. Autorun mặc định không chạy hai writer source hoặc hai writer state. T-06 phải tạo helper `infra/scripts/task-state.ps1` với actions đọc/claim/checkpoint/transition/reconcile/release và schema tests; file này hiện chưa tồn tại. Bootstrap trước T-06 dùng cùng quy tắc bằng review thủ công, không giả đã có file-lock validator.

Protocol:

1. Có exclusive writer lock và kiểm CAS state_revision cùng hash snapshot đã đọc. Khóa stale không tự hết hạn rồi cho hai writer; xác minh owner cũ đã dừng, không rõ thì hỏi user.
2. Đối soát history tới revision snapshot hiện tại trước mutation tiếp theo. Mỗi task transition có event_id duy nhất, cùng event_id không được mang patch khác.
3. Nếu có checkpoint chi tiết, ghi file phiên bản mới bất biến theo task/attempt/checkpoint sequence, validate/flush rồi lấy hash trước. Không overwrite checkpoint đang được snapshot tham chiếu. Chuẩn bị snapshot mới tham chiếu checkpoint_ref + checkpoint_sha256 + task/attempt/definition revision và last_transition đủ nội dung; validate schema/DAG/approval/evidence constraints. Ghi snapshot temp cùng thư mục/volume, flush và atomic replace target. **Chỉ snapshot này là commit point**, không tuyên bố nhiều file có một transaction. Checkpoint orphan chưa được snapshot commit không tự thành điểm resume; giữ để đối soát, không suy task đã làm thêm từ nó.
4. Đọc lại snapshot từ đĩa, kiểm revision/transition ID/hash đúng bản vừa commit; chỉ sau đó append chính last_transition vào history, idempotent theo event_id. Sau cùng sinh handoff, kèm generated_from_state_revision và transition ID. Lỗi replace/read-back phải chặn mọi append và không được báo thành công; helper Windows phải được kiểm thực tế với overload/backup path được dùng, không giả tham số null luôn được shell truyền đúng.
5. Chưa hoàn tất audit/handoff thì không bắt đầu đơn vị mutation tiếp theo. Không ghi secret hay nội dung nguồn dài vào các file này.

Crash sau replace trước append: history thiếu đúng transition cuối có trong snapshot và kết thúc bằng dòng/newline hoàn chỉnh thì coordinator có thể append lại nguyên event sau kiểm revision/ID; handoff cũ sinh lại. Đây là sửa projection/audit theo commit đã có, không cấp approval mới. Dòng cuối JSONL bị ghi dở hoặc thiếu newline phải được phát hiện trước append: giữ nguyên bytes/hash/offset làm bằng chứng và dừng đối soát, không nối event mới vào tail dở, không tự truncate/xóa để tiếp tục. History vượt snapshot, thiếu nhiều revision, event giữa file hỏng, state JSON sai, CAS fail hoặc source đổi không có record cũng phải dừng. Không tự replay history để đẩy task thành VERIFIED.

Nếu snapshot hỏng hoặc không thể ghi metadata, không tạo lại snapshot trắng chỉ để đặt stop latch. Dừng mutation thực tế, giữ file hỏng và ghi recovery incident/checkpoint riêng nếu còn ghi được, báo rõ trạng thái chưa persist. Lượt sau phải đối soát incident trước khi thực thi; không báo checkpoint thành công khi lỗi ghi chưa được giải quyết.

### 15.5. Nội dung và tần suất checkpoint

Checkpoint phải trả lời: đang làm task/attempt/revision nào; phần gì đã ghi bền vững; file nào đã đổi; check nào thật sự đã chạy/kết quả/evidence; điều gì chưa xong; command nào có thể còn chạy; side effect nào cần kiểm trước retry; bước tiếp theo an toàn; blocker/câu hỏi; input/output fingerprints và điểm cần đọc tiếp.

Lưu checkpoint **trước mutation đầu**, sau mỗi đơn vị thay đổi có ý nghĩa, sau command/test có kết quả, trước thao tác chạy lâu/rủi ro, trước chuyển task và trước dừng/chuyển phiên/compaction khi có thể. Không chờ sát hết token mới lưu. Không bảo đảm biết trước thời điểm hết ngữ cảnh; phần phát sinh sau checkpoint phải đối chiếu diff/output thực tế khi resume. Không sao chép toàn bộ hội thoại vào checkpoint.

Nếu command vẫn chạy, ghi session/process và thao tác kiểm trạng thái; không chạy lại một command có thể đã migrate/seed/install/submit chỉ vì chưa có output trong checkpoint. Fingerprint output, exit code và artifact mới là căn cứ. Không rõ side effect đã xảy ra hay chưa thì hỏi user khi không thể xác minh an toàn trong scope.

### 15.6. Lazy resume và giới hạn đọc source

1. Đọc snapshot, kiểm project/schema/state revision/stop latch và quyền của lượt hiện tại; đọc handoff nếu đúng revision. Handoff stale không được dùng làm chỉ dẫn thực thi.
2. Kiểm coordinator/command cũ có còn chạy. IN_PROGRESS không tự chứng minh còn hoạt động hay hoàn tất; nếu đã dừng thì ghi INTERRUPTED, giữ attempt/checkpoint, xác minh lại trước claim.
3. Đọc checkpoint hiện hành, common rules cần thiết theo mục 1.3, manifest được duyệt, decision/contract/fixture liên quan và evidence dependency.
4. Kiểm checkpoint hash/task/attempt/revision, so fingerprint scoped input/output và working-tree diff. Phân biệt input baseline trước sửa với output cuối đã lưu; diff dở đúng đơn vị đã khai báo, trong allowlist/impact đã duyệt có thể được đối chiếu bằng source/checks để resume, không suy đã hoàn tất. Diff ngoài phạm vi hoặc không giải thích được thì dừng. Không đọc toàn bộ source để “làm quen” mỗi lần; tìm file/consumer có căn cứ rồi chỉ đọc vùng liên quan. Bỏ đọc hoàn toàn source cũng không hợp lệ khi cần sửa nó.
5. Nếu khác input có impact record hợp lệ, dùng trạng thái/revalidation đã được review. Nếu khác chưa được giải thích thì UNKNOWN_IMPACT và dừng lượt, không giả checkpoint vẫn đúng.
6. Giữ các task VERIFIED còn hiệu lực. Tiếp tục đúng next_safe_action sau precheck, không install/seed/migrate/chạy lại mọi test hoặc sinh lại project từ đầu vì chat mới.

Nếu state thiếu/hỏng, bootstrap là tác vụ đối soát có thẩm quyền, không tự gán mọi task DONE/TODO hoặc bịa tiến độ từ tên file. Metadata không thay thế bằng chứng thực tế; “đã đọc ở phiên trước” không bảo đảm model đang nhớ đủ luật.

## 16. Phạm vi ảnh hưởng và chống regression

### 16.1. Điều kiện trước mọi thay đổi

Mọi sửa/thêm/retire task, requirement/plan, contract, shared helper, code hoặc tài liệu hướng dẫn có change_id và đánh giá ảnh hưởng **trước mutation nội dung tương ứng**. Change record được chuẩn bị/review trong phạm vi đã được cho phép, không tự coi PROPOSED là người dùng đã duyệt. Khởi tạo/cập nhật thông tin hành chính của chính change record và ghi status/history/handoff/checkpoint thuần cơ học theo task/change đã có không tạo CHG lồng nhau; thay phạm vi/ngữ nghĩa phải đánh giá và được cho phép lại. Đổi schema hoặc ý nghĩa metadata vẫn cần change record.

Change record tối thiểu: nguồn yêu cầu/quyền; mục tiêu; baseline version/hash; allowed/protected files; đoạn/ID trước-sau; direct affected tasks/artifacts; reverse dependencies; shared consumers; compatibility/migration/permission risk; OPEN cần quyết định; checks trước/sau; evidence có thể stale; reviewer; stop conditions; actual diff/impact và kết quả sau sửa.

Phân loại: KNOWN_IMPACT khi xác định đủ phạm vi và kiểm chứng; UNKNOWN_IMPACT khi chưa tìm đủ consumers hoặc chưa hiểu semantics. UNKNOWN_IMPACT không được đổi tên thành “không ảnh hưởng” để tiếp tục. Nếu không có test/source tương ứng, ghi NOT_APPLICABLE kèm lý do thật; không dựng một lệnh giả hoặc báo PASS.

### 16.2. Tính phạm vi qua hai đồ thị

1. Task graph: direct/reverse dependencies và parent/subtasks. Khi sửa DAG dùng **hợp graph trước và sau** để tìm ảnh hưởng, tránh xóa dependency rồi quên consumer cũ.
2. Module/contract graph: imports, callers, DTO/generated client, serialization/error, persisted payloads, engine spec/fixtures, DB/migration, RBAC/grants, shared transaction/lock helper, UI/i18n và docs vận hành.
3. Liệt kê consumer trực tiếp và gián tiếp; mỗi consumer ghi cần test/review hay không ảnh hưởng với lý do có thể kiểm chứng. Task graph đơn lẻ không tìm đủ shared helper callers.
4. Chọn check plan trước sửa; dùng evidence baseline còn hợp lệ hoặc chạy focused baseline; ghi lỗi đã có. Không sửa lỗi có sẵn ngoài phạm vi bằng tiện tay refactor.
5. Sau sửa, so actual diff với allowlist/impact. Consumer mới hoặc tác động rộng hơn dự kiến phải bổ sung impact và dừng xin quyết định nếu vượt phạm vi hoặc chưa rõ.

### 16.3. Phạm vi kiểm chứng tối thiểu

| Thay đổi | Kiểm chứng bắt buộc khi liên quan |
|---|---|
| Typo/format docs không đổi nghĩa | Semantic diff, links/anchors/table; không reset backend hoặc ép chạy toàn suite |
| Task/DAG hoặc requirement/plan có nghĩa mới | ID/dependencies/cycle/OPEN, manifests/AC/consumers, evidence invalidation và hướng dẫn |
| API/schema/error/serializer/shared adapter | Unit, schema/export/generated TS/Dart, compatibility và integration consumers |
| Scoring/spec/fixture | Review luật, golden expected hợp lệ, Python/Dart parity, replay/Undo/sync/result consumers |
| PostgreSQL/Drift/migration | Constraint/transaction thật, clean + upgrade, durability và restore nếu liên quan |
| Auth/RBAC/ownership/reservation | Allow/deny scopes, replay/epoch/grant upgrade, offline/conflict và gọi từ Web/Mobile |
| Result/standing/bracket/schedule | Source revisions, checkout/start/correction race, override và actual occupancy |
| i18n/shared UI | Đủ key/placeholder, cả vi/en, consumers/layout/state giữ nguyên |
| Toolchain/config/scripts | Reproducibility, môi trường đúng đích, secret/port, build/run/backup consumers |
| State/checkpoint/autorun | Schema/CAS, interrupted write, stale handoff/evidence, stop latch, không tự approve |

Không có prompt hoặc bộ test hữu hạn nào tự chứng minh tuyệt đối không có lỗi. Ràng buộc ở đây là không cho tích hợp khi impact chưa rõ, chưa đủ checks/review hoặc còn regression chưa xử lý. Không nới constraint, bỏ test hoặc sửa golden để làm xanh.

### 16.4. Đổi task và hiệu lực bằng chứng

- Task mới có ID chưa dùng, mục tiêu, dependencies, allowlist, OPEN, AC và reviewer; không đánh READY chỉ vì vừa thêm row.
- Task sửa có definition_revision mới nếu thay ý nghĩa; lịch sử định nghĩa/evidence cũ được giữ. Đổi format không có nghĩa mới không tự tăng revision nghiệp vụ.
- Task retire giữ CANCELLED/reason/replacement, không xóa ID hoặc renumber các task còn lại; mọi consumer phải được review trước đổi dependency.
- Tăng required_verification_revision cho phần bị ảnh hưởng; giữ implementation/evidence từng pass nhưng đặt verification_state=STALE và status=NEEDS_REVALIDATION khi cần.
- Reverse dependency là tập **cần đánh giá**, không tự động reimplement toàn bộ. Chỉ invalidation consumer có input/contract/hành vi/test đổi thật hoặc chưa chứng minh tương thích. Ghi lý do consumer không bị ảnh hưởng.
- Evidence mới phải phủ required revision và fingerprint của source, contract/policy/fixture, test definition/commands và môi trường liên quan. Đổi kiểm tra cũng có thể làm evidence cũ không còn đủ.
- Không dùng hash toàn plan để reset mọi task; không dùng một chữ VERIFIED lịch sử để cho consumer đi qua gate hiện hành.
- Source thay đổi ngoài ledger hoặc artifacts không khớp phải giữ diff và dừng đối soát; không reset/revert dữ liệu user.

## 17. Chạy liên tục và điều kiện dừng bắt buộc

### 17.1. Quyền và chọn task

Prompt autorun cho phép làm liên tục **trong phạm vi đã được người dùng giao**, không tự duyệt toàn bộ plan hoặc OPEN. Snapshot ghi authorization_ref và authorized_scope từ yêu cầu người dùng thực sự; flag do agent tự ghi không tạo thêm quyền. Mặc định chạy tuần tự; metadata chỉ coordinator ghi.

Đọc state trước. Nếu có task dở được phép resume, kiểm checkpoint và tiếp tục nó trước khi chọn mới. Nếu không, chọn task chưa hoàn tất theo dependency và thứ tự ưu tiên đã được duyệt. Kiểm eligibility đầy đủ trước mutation: authorization, approved manifest, dependency evidence hiện hành, OPEN gates liên quan, impact known, môi trường và reviewer cần có. VERIFIED current thì bỏ qua, không làm lại; task cancelled không chọn.

Task chưa đủ dependency không được bắt đầu. Có thể tính các ứng viên ready trong scope trước khi claim. Nhưng **sau khi task đã được chọn gặp mơ hồ/thiếu quyết định**, không được bỏ task ấy rồi chọn ứng viên khác để né điểm dừng. OPEN của task tương lai ngoài scope chưa phải lý do chặn phần hiện tại đã rõ.

Nếu thiếu manifest nhưng task và scope đã rõ, người điều phối được chuẩn bị thẻ trong phạm vi user đã cho phép và đưa reviewer độc lập có thẩm quyền kiểm tra; executor không tự tạo rồi tự approve. Chỉ tiếp tục sau review đủ điều kiện và có approval_ref thực tế. Thiếu quyết định của user, task mơ hồ, chưa được quyền chuẩn bị hoặc không có reviewer cần thiết thì dừng đúng blocker; không dùng quy trình này để tự chọn điều lệ/scope. Bootstrap T-01…05 dùng review thủ công trước T-06. T-04 kiểm/cài toolchain theo scope; restore dependency app chỉ khi manifests/lockfiles thật đã có sau scaffold, không giả chạy script trước tồn tại.

### 17.2. Vòng lặp cho mỗi đơn vị

State/resume → preflight + impact → claim/checkpoint → hiện thực nhỏ → focused/consumer regression checks → checkpoint → review/gates → cập nhật state/history/handoff → chọn task tiếp nếu đủ điều kiện.

Không cần hỏi lại cho mỗi bước routine rõ và đã được giao. Review độc lập có thể do reviewer đủ thẩm quyền theo task; không mặc nhiên mọi review đều phải user. Nếu task đòi user quyết định thì technical reviewer không được thay người dùng chọn điều lệ/quyền/scope.

Nếu check fail do lỗi implementation đã xác định và cách sửa nằm trong allowlist/approved impact, có thể sửa và kiểm lại. Không retry mù; nếu lỗi cần thay contract/golden/policy, thiếu thông tin, phát sinh tác động ngoài scope hoặc không xác định nguyên nhân thì dừng. Không giới hạn thất bại bằng cách tự đổi kỳ vọng test.

### 17.3. Stop latch toàn lượt

Các trường hợp phải dừng trước mutation tiếp theo: task chưa rõ; thiếu quyết định OPEN liên quan; mâu thuẫn tài liệu; thiếu approved manifest/contract; UNKNOWN_IMPACT; cần vượt phạm vi hoặc sửa shared contract chưa được review; state/source/approval không khớp; không xác minh được side effect cũ; cần quyền/công cụ/môi trường chưa có.

1. Dừng cấp task mới, đưa executor về ranh giới an toàn; không tiếp tục task độc lập trong cùng lượt.
2. Giữ diff/evidence, kết thúc transaction đang có theo thiết kế; không reset/revert source để làm sạch. Chỉ làm cleanup/checkpoint cần thiết an toàn, không triển khai tiếp.
3. Ghi task BLOCKED_DECISION và run_state=WAITING_FOR_USER, stop_latch=true; ghi blocker_id, câu hỏi cụ thể, những lựa chọn nếu có, ảnh hưởng, phần đã làm và next_safe_action.
4. Persist snapshot/history/handoff trước khi trả lời hỏi user. Không chỉ hỏi trong chat rồi mất blocker trên đĩa.
5. Không polling/time-out rồi coi là đồng ý. Restart/chat mới/context compaction không xóa latch. Khi đã hỏi, không tiếp tục mutation chờ đợi giả; kết thúc lượt.
6. Chỉ mở latch sau câu trả lời/ủy quyền mới trực tiếp và đủ rõ của user, được ghi decision/source/scope. Kiểm lại fingerprint/impact/manifest rồi mới resume. Nếu trả lời chưa giải quyết blocker thì hỏi lại phần còn thiếu, không tự đoán.

Thiếu reviewer thì WAITING_FOR_REVIEW/BLOCKED_REVIEW, không tự duyệt. Lỗi chưa được phép khắc phục thì STOPPED_FAILURE với evidence. Chủ động nhường phiên/context thì CHECKPOINTED, task INTERRUPTED hoặc giữ trạng thái dở được giải thích; đây không phải VERIFIED. Khi scope đã được giao hoàn tất với evidence hợp lệ thì COMPLETED, không mở rộng sang việc mới.

### 17.4. Ranh giới tự động và ngữ cảnh

File checkpoint giữ tiến độ **đã lưu**, không giữ mọi suy nghĩ hoặc phần chưa kịp ghi. Chạy liên tục trong một phiên không tự bảo đảm agent sẽ được khởi chạy lại sau khi app đóng, quota/context kết thúc hoặc máy ngủ. Khi công cụ có chế độ Goal, người dùng có thể dùng nó để duy trì mục tiêu qua nhiều lượt; Goal vẫn giữ cùng quyền và phải dừng khi cần quyết định, không được dùng để vượt stop latch. Không tạo lịch chạy/automation hoặc goal thật chỉ từ việc tài liệu này có prompt.

Nguồn chính thức tham khảo: [Long-running work](https://learn.chatgpt.com/docs/long-running-work), [Codex long-horizon loop](https://developers.openai.com/blog/run-long-horizon-tasks-with-codex). Giao thức state/impact cụ thể là quy ước của dự án, không phải tính năng có sẵn chỉ vì đã viết plan.

## 18. Prompt khởi chạy và tiếp tục

### 18.1. Prompt chạy liên tục có kiểm soát

Prompt dưới đây chỉ có hiệu lực khi người dùng thật gửi nó. Phạm vi là các task đã được giao và có manifest hợp lệ; không tự biến mọi baseline/OPEN thành đã duyệt.

```text
Hãy thực hiện liên tục các task trong phạm vi P0 đã được giao và có thẻ công việc được duyệt, theo plan.md hiện hành.

Đọc docs/task-status.json trước, rồi docs/handoff.md và checkpoint đang dở. Kiểm stop latch, quyền thực hiện, state revision và thực tế trên đĩa. Đọc common rules trong context mới và đúng requirement/task/spec/contract/source liên quan; không đọc lại toàn bộ source hoặc làm lại task VERIFIED còn hiệu lực.

Chạy tuần tự theo dependencies, một task con rõ ràng mỗi lần. Mỗi task phải đủ approved manifest, decision, impact analysis, input và kiểm chứng. Chỉ sửa allowlist, kiểm shared consumers và regression theo mục 16. Không tự thêm tính năng, chốt OPEN, sửa golden/contract hoặc mở rộng scope.

Tôi cho phép người điều phối chuẩn bị manifest/impact record cho task kỹ thuật đã rõ trong scope này và đưa reviewer độc lập kiểm tra trước executor. Không tự approve công việc của mình. Nếu không có reviewer cần thiết, hoặc thẻ đòi quyết định của tôi, hãy checkpoint và dừng; không tự chọn phương án.

Lưu checkpoint trước mutation, sau từng đơn vị có ý nghĩa, sau test/command và trước chuyển task hoặc kết thúc phiên. Coordinator cập nhật task-status/history/handoff đúng mục 15. Không tự ghi VERIFIED nếu chưa đủ evidence/review; không chạy lại install/migration/seed khi chưa biết side effect cũ.

Khi task đang được chọn chưa rõ, thiếu quyết định/manifest/contract bắt buộc, impact không rõ hoặc cần vượt phạm vi: lưu BLOCKED_DECISION và WAITING_FOR_USER với stop_latch=true, ghi câu hỏi và next_safe_action, dừng toàn lượt và hỏi tôi. Không chuyển sang task khác, không tự chọn thay và không coi im lặng là đồng ý.

Nếu thiếu reviewer hoặc môi trường, ghi đúng blocker và dừng; không giả PASS. Khi mọi điều kiện đủ thì hoàn tất task, cập nhật bằng chứng và tiếp tục task đủ điều kiện tiếp theo trong scope. Khi scope đã xong, checkpoint tổng kết và dừng.

Thiếu manifest cho task đã rõ thì chỉ chuẩn bị và lấy review độc lập theo quyền vừa giao; chưa review xong thì chưa triển khai. Nếu thiếu quyết định của tôi hoặc task không rõ thì dừng toàn lượt hỏi tôi. Trước T-06, thiếu helper/script dự kiến chưa được tạo không tự gây blocker nếu task có manual checks được review theo plan. Công cụ thật sự là prerequisite của task mà chưa có thì vẫn phải báo thiếu và dừng đúng scope.
```

### 18.2. Prompt tiếp tục sau đổi phiên hoặc hết ngữ cảnh

```text
Tiếp tục công việc từ docs/task-status.json, docs/handoff.md và checkpoint hiện hành theo plan.md, không khởi tạo lại dự án và không đọc toàn bộ source từ đầu.

Kiểm state/history/handoff revision, stop latch, quyền, worker cũ, fingerprints và bằng chứng. Đọc lại common rules cần thiết trong context mới và source đúng task đang dở. Không tin cờ đã đọc, lời báo cáo cũ hoặc file tồn tại như bằng chứng hoàn tất.

Nếu WAITING_FOR_USER hoặc có blocker chưa được tôi giải quyết, giữ nguyên latch, nêu câu hỏi còn thiếu và dừng; prompt tiếp tục này không tự đóng OPEN/approval. Nếu tôi đã trả lời quyết định liên quan, ghi nguồn và phạm vi, kiểm lại impact/manifest rồi mới tiếp tục.

Nếu được phép và đủ điều kiện, resume đúng next_safe_action; giữ task VERIFIED còn hiệu lực. Lưu trạng thái sau mỗi đơn vị và tiếp tục tuần tự trong scope theo mục 17. Gặp điều chưa rõ thì checkpoint và dừng toàn lượt hỏi tôi.
```

### 18.3. Prompt cho thêm hoặc sửa task/tài liệu

```text
Hãy xử lý thay đổi tôi vừa yêu cầu theo mục 16 của plan.md. Đọc state trước và lập change record: mục tiêu, quyền, đoạn/ID cần đổi, direct/reverse dependencies trên graph trước và sau, shared consumers, phạm vi file, bằng chứng có thể stale và kiểm tra trước/sau.

Chỉ hiện thực khi yêu cầu rõ, impact xác định và nằm trong phạm vi được giao. Không thay phần ngoài ảnh hưởng, tự sửa golden hoặc làm mất lịch sử task/evidence. Sau sửa so actual diff, cập nhật task revisions/status/checkpoints và revalidation cho đúng consumer bị ảnh hưởng; không reset mọi task do hash toàn plan đổi.

Nếu chưa xác định được impact hoặc cần quyết định của tôi: lưu blocker và checkpoint, dừng toàn lượt hỏi tôi trước khi sửa phần phụ thuộc. Không tự chọn phương án.
```

### 18.4. Nhật ký cập nhật v1.1

- Khởi tạo nơi lưu tiến độ thật và giao thức resume; không đánh task sản phẩm hoàn tất.
- Thêm impact/change control, fingerprint/evidence validity và cổng chống regression cho shared consumers.
- Thay quy tắc autorun bằng stop toàn lượt khi task được chọn chưa rõ; không skip blocker. Requirement v1.1 giữ nguyên, ưu tiên yêu cầu trực tiếp mới đã làm rõ tại mục 1.3.
- Bổ sung trách nhiệm T-01/T-05/T-06/T-63, giữ 63 task ID và dependency graph hiện tại. Các task khác kế thừa quy tắc điều phối, không đổi nghiệp vụ.
- Record thay đổi: `docs/changes/CHG-DOC-20261022-01.md`. Các script kiểm tra trạng thái và source sản phẩm vẫn chưa tồn tại.

**Kết thúc plan v1.1. Đã khởi tạo metadata tiến độ; chưa triển khai code hoặc cài đặt môi trường.**
