# SkillEvaluator — cách chạy trên máy này

Bản clone: `SkillEvaluator/` (NVIDIA/SkillEvaluator, tag `v1.4.0`, commit `8256470`).
Thư mục đó là repo git riêng, đã thêm vào `.gitignore` của workspace nên không commit lẫn.

## Vì sao venv nằm ngoài workspace

Cả cây `C:\Users\rtx1650\Desktop\skill 4s` mang nhãn **Low Mandatory Level**.
`python.exe` tạo trong venv ở trong đó thừa hưởng nhãn thấp, và bị Windows chặn ghi
`%LOCALAPPDATA%` / `%APPDATA%`. Hệ quả: pip không cài được, SkillEvaluator không tạo được
khóa provenance, uv không tải được Python cho SkillSpector.

Vì vậy venv đặt tại `%LOCALAPPDATA%\skillevaluator-venv`, mã nguồn vẫn nằm trong workspace
ở dạng editable install.

## Cài lại từ đầu

```bat
python -m venv "%LOCALAPPDATA%\skillevaluator-venv"
"%LOCALAPPDATA%\skillevaluator-venv\Scripts\python.exe" -m pip install -e "C:\Users\rtx1650\Desktop\skill 4s\SkillEvaluator"
winget install --id Gitleaks.Gitleaks --accept-source-agreements --accept-package-agreements
```

`sev.cmd` tự thêm `%LOCALAPPDATA%\Microsoft\WinGet\Links` vào PATH, vì gitleaks cài qua winget
nằm ở đó và tiến trình mới không thấy nếu chưa mở lại shell.

## Lệnh

```bat
sev.cmd validate .\SkillEvaluator\skills\skillevaluator --tiers 1 -o "%USERPROFILE%\skillevaluator-reports"
sev.cmd harness-check .\SkillEvaluator\skills\skillevaluator
sev.cmd doctor --tier 1
```

Tier 1 cần: SkillSpector (tự tải wheel đã xác minh checksum, chạy qua `uv tool run`),
Gitleaks (winget), và Python 3.12–3.13 cho uv (tự tải).

## Tier 2

Cần gói `tier2` và một key NVIDIA Build. Key **không** ghi vào file nào trong repo;
đặt qua biến môi trường trong shell đang chạy:

```bat
set NVIDIA_API_KEY=nvapi-...
set SKILL_EVAL_LLM_PROVIDER=nv_build
set SKILL_EVAL_EMBEDDING_PROVIDER=nv_build
set SKILL_EVAL_EMBEDDING_MODEL=nvidia/nemotron-3.5-embed-1b
```

Dòng `EMBEDDING_MODEL` bắt buộc: model mặc định của bản 1.2.1 đã bị khai tử endpoint.

Kiểm trước khi chạy (gọi thật, không chỉ đọc cấu hình):

```bat
sev.cmd doctor --tier 2 --verify-models
```

```bat
REM chồng lấn giữa các skill — chỉ cần embedding
sev.cmd similarity-check .dsh\skills --type skill -o "%USERPROFILE%\tier2-4s"

REM lặp bên trong một skill — cần thêm chat
sev.cmd context-optimization-check .dsh\skills\4s -o "%USERPROFILE%\tier2-one"
```

`--type skill` bắt buộc với thư mục tên không chuẩn như `.dsh\skills`.
Ngưỡng mặc định: inter-skill 0.75, intra-skill 0.80. Hạ bằng `--threshold`.
Muốn xem toàn bộ điểm cặp, chạy `--threshold 0.0`; kết quả xuống mức `info`/`low`,
exit vẫn 0.

Tier 3 cần provider và Docker — máy này chưa có Docker.

## Đã kiểm

`validate --tiers 1` trên `skills/skillevaluator`: **10/10 check pass**, 24 sub-check,
`SkillSpector 2.13.7 · Gitleaks 8.30.1`, exit 0, 15.6s.
Còn một cảnh báo harness: `openclaw` không nạp được vì SKILL.md dài 19.376 ký tự, vượt hạn
đọc của profile đó — thuộc về chính skill của NVIDIA, không phải lỗi cài đặt.
