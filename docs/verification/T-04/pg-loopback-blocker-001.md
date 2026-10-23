# PostgreSQL first-start loopback decision

Status: BLOCKED_DECISION / WAITING_FOR_USER; installer not executed.

The plan requires PostgreSQL to listen only on loopback. Official EDB installer branch18 source at pinned commit082f1a98d562fc2c32b8b39d828027c1a0adf92e sets listen_addresses='*' in initcluster.ps1 and starts its Windows service in pgserver.xml.in. Exact bundled behavior of the acquired installer remains unproven; no server has been started by this work.

Evidence: pg-loopback-source-preflight-001.json (pinned source URLs/content fingerprints/line numbers). Acquired signed installer18.6-5 remains unchanged and T04.6 VERIFIED1. UAC capability already proven; do not ask again for the old method/UAC choice.

Question: Bạn có cho phép bộ cài chính thức khởi động tạm với cấu hình lắng nghe mọi địa chỉ rồi khóa về loopback ngay sau đó, hay giữ yêu cầu chỉ loopback ngay từ lần khởi động đầu và duyệt một quy trình cài khác?

Neither option is selected here. Existing installer/UAC authorization is not permission for a temporary networking exception, alternate deployment/portable, firewall changes or patching vendor code. No installer help/install/migration/seed/DB/service/config command has run.

Next safe action: Wait for a specific human decision on the first-start constraint. Then prepare and independently review one exact installation/procedure unit with fresh conflicts and secret handling before any installer execution. Preserve installer bytes and all previous evidence; never redownload/reinstall blindly.