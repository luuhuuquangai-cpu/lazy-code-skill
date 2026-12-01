# Lazy Code Skill — bộ skill 4S cho agent

Bộ skill này gói chuẩn **4S** lại thành lệnh dùng được: 4S là chuẩn code cho người và agent
trong team. Thay đổi nhỏ nhất mà vẫn giải quyết trọn vấn đề. Phần code còn lại phải tìm được,
sửa được, và tự khai tên khi hỏng.

| Mã | Luật | Ý nghĩa |
|:---|:---|:---|
| `S1` | Sạch Việc | Mỗi file, mỗi hàm làm đúng một việc |
| `S2` | Sát Nơi | Code của một việc nằm ở một chỗ |
| `S3` | Suôn Dòng | Dữ liệu đi một chiều, tầng trong không import tầng ngoài |
| `S4` | Số Danh | Log lỗi và `catch` luôn kèm `[module.ham]` |

Giới hạn cứng: file ≤ 200 dòng, hàm ≤ 30 dòng. Mỗi repo có một `LEXICON.md` để người và
agent dùng chung một nghĩa cho mỗi từ — viết bằng lời đời thường, người không biết code
(quản lý, khách hàng, người mới) đọc cũng hiểu.

## Bắt đầu

**Chưa từng dùng agent:** mở [HUONG_DAN.md](HUONG_DAN.md) và làm theo từng bước, từ cài đặt đến
việc hằng ngày. Viết cho người không biết code, mỗi bước có sẵn câu để gõ và câu trả lời để gõ
lại. Đó là file duy nhất cần đọc để dùng được bộ skill này.

**Đã biết dùng:** cài bằng hai dòng lệnh, thêm một dòng vào `AGENTS.md`, xong.

```powershell
New-Item -ItemType Directory -Force "$env:USERPROFILE\.dsh\skills" | Out-Null
Copy-Item .dsh\skills\* "$env:USERPROFILE\.dsh\skills\" -Recurse -Force
```

```bash
mkdir -p ~/.dsh/skills && cp -r .dsh/skills/* ~/.dsh/skills/
```

Thêm dòng sau vào `AGENTS.md` ở gốc repo (cả team dùng chung), hoặc vào `~/.dsh/AGENTS.md` (mọi
dự án trên máy, cần cài skill toàn máy trước):

```
Bật skill 4s ở cấp full cho mọi task code.
```

Cài xong, gõ `/4s-help` trong ô chat: ra thẻ tra cứu là ăn.

## Skill

| Skill | Loại | Việc |
|:---|:---|:---|
| `4s` | chế độ, bật suốt session | Luật viết code. Cấp `lite`, `full` (mặc định), `ultra` |
| `4s-flow` | luồng hệ thống | Năm bước, hỏi dồn một chỗ, kỷ luật context, khi nào xoá context |
| `4s-interview` | quy trình trước khi sửa | Hỏi cho ra chuyện: vòng, cây quyết định, chốt nghĩa vào `LEXICON.md` |
| `4s-lexicon` | sửa `LEXICON.md` | Tạo và bảo trì từ điển dự án |
| `4s-review` | báo cáo một lần | Review một thay đổi |
| `4s-check` | báo cáo một lần | Kiểm cả repo, phép kiểm `C1`–`C8` |
| `4s-debt` | báo cáo một lần | Sổ nợ: gom các comment `shortcut:` |
| `4s-ui-debug` | quy trình | Bug UI: trình duyệt thật trước, code sau |
| `4s-help` | thẻ tra cứu | Cấp độ, lệnh, mã luật |

Mỗi skill nằm ở `.dsh/skills/<tên>/SKILL.md`. Mỗi file làm một việc và không quá 200 dòng.
Sửa một luật thì mở đúng file gốc của luật đó; các file khác chỉ trỏ về, không chép lại.

## Bắt đầu với một repo

`/4s-lexicon` một lần để có `LEXICON.md`, rồi `/4s-check` để biết đang lệch đâu, và `/4s-review`
trước mỗi lần merge. Trình tự và ví dụ từng bước: [HUONG_DAN.md](HUONG_DAN.md).

## Giấy phép

MIT. Xem [LICENSE](LICENSE).
