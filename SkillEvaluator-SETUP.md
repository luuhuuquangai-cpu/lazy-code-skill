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
Tier 2 cần embedding + chat key; Tier 3 cần provider và Docker — máy này chưa có Docker.

## Đã kiểm

`validate --tiers 1` trên `skills/skillevaluator`: **10/10 check pass**, 24 sub-check,
`SkillSpector 2.13.7 · Gitleaks 8.30.1`, exit 0, 15.6s.
Còn một cảnh báo harness: `openclaw` không nạp được vì SKILL.md dài 19.376 ký tự, vượt hạn
đọc của profile đó — thuộc về chính skill của NVIDIA, không phải lỗi cài đặt.
