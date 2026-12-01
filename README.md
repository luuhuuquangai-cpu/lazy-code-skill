# Lazy Code Skill

**Nội quy code cho agent: viết ít code nhất mà vẫn giải quyết trọn vấn đề. Code còn lại phải tìm
được, sửa được, và tự khai tên khi hỏng.**

Chuẩn **4S** đóng gói thành 9 skill: cài một lần, dùng mỗi ngày. Trang này viết cho cả người không
biết code: vì sao có bộ này, dành cho ai, cài thế nào, mỗi ngày gõ gì.

## Vì sao Lazy Code ra đời

Agent viết code rất nhanh. Nhanh không phải vấn đề. Vấn đề là agent **sai một cách tự tin**, và cái
sai chỉ lộ ra ba tuần sau, lúc không còn ai nhớ vì sao đoạn code đó tồn tại.

| Kiểu hỏng | Chuyện thật đã xảy ra | 4S chặn bằng |
|:---|:---|:---|
| Sửa khi chưa hiểu yêu cầu | Bạn nói "đồng bộ đơn hàng", agent hiểu một nghĩa, bạn hiểu nghĩa khác. Code xong mới thấy sai, làm lại từ đầu | Cổng `ASK` + `LEXICON.md`: hỏi dồn một chỗ trước khi viết, mỗi từ một nghĩa |
| Code mồ côi | Cần đổi một con số, phải mở bảy file vì cùng một luật được chép bảy lần. Sửa một chỗ, sáu chỗ kia vẫn còn luật cũ | `S1` Sạch Việc, `S2` Sát Nơi |
| Hỏng mà không biết hỏng ở đâu | Production báo lỗi, log ghi `Error: undefined`. Không biết file nào, hàm nào, ai gọi | `S4` Số Danh: mọi log và `catch` kèm `[module.ham]` |
| Nợ giấu mặt | Ai cũng biết chỗ đó sai chuẩn, không ai ghi lại. Sáu tháng sau không phân biệt được "cố ý" với "cẩu thả" | `SC`: vi phạm phải khai báo, gom bằng `/4s-debt` |

Ba câu tóm cả bộ:

1. **Code tốt nhất là code không phải viết.** Thang chọn: bỏ được thì bỏ → repo đã có thì dùng lại →
   thư viện chuẩn làm được thì dùng → một dòng hiểu ngay thì viết một dòng.
2. **Sửa khi chưa hiểu đúng yêu cầu là việc đắt nhất.** Nên có cổng hỏi trước khi code, và một từ
   điển để hai bên nói cùng một nghĩa.
3. **Lười với giải pháp, không lười với thay đổi.** Vẫn sửa đủ caller, test, fixture. Không cắt
   validate, xử lý lỗi, bảo mật, log.

## Dành cho ai

| Bạn là | Dùng để | Được gì |
|:---|:---|:---|
| **Người không biết code** (quản lý, khách hàng, người mới) | Đọc `LEXICON.md` của dự án: từ điển viết bằng lời đời thường, mỗi từ có nghĩa, ví dụ, và "KHÔNG phải cái gì" | Nói chuyện với agent bằng ngôn ngữ của mình, không phải học từ của dev |
| **Người mới dùng agent** | Cài 4 bước bên dưới, rồi gõ điều mình muốn bằng lời thường | Agent tự theo nội quy, không phải nhắc lại luật nào |
| **Dev dùng agent mỗi ngày** | Bật 4S làm mặc định cho mọi task code | Diff ngắn, code ở đúng một chỗ, log có tên, không phải dọn rác agent để lại |
| **Team, người review, người bảo trì dự án cũ** | `/4s-review` trước mỗi merge, `/4s-check` khi nhận repo lạ, `/4s-debt` xem chỗ nào cố ý lệch chuẩn | Một thước đo chung cho mọi người và mọi agent; nợ kỹ thuật có địa chỉ và có điều kiện trả |

**Không dành cho:** dự án làm một lần rồi bỏ (không cần từ điển, không cần nợ có khai báo), và việc
không phải code (viết văn, dịch, tóm tắt — 4S nói về cấu trúc code, không nói về nội dung).

## Cài một lần — 4 bước

### Bước 1. Tải bộ skill về máy

```powershell
git clone https://github.com/luuhuuquangai-cpu/lazy-code-skill.git
cd lazy-code-skill
```

Không có `git`: bấm **Code → Download ZIP**, giải nén, rồi mở PowerShell ngay trong thư mục đó.

### Bước 2. Chép skill vào chỗ agent đọc

Windows (PowerShell):

```powershell
New-Item -ItemType Directory -Force "$env:USERPROFILE\.dsh\skills" | Out-Null
Copy-Item .dsh\skills\* "$env:USERPROFILE\.dsh\skills\" -Recurse -Force
```

macOS, Linux:

```bash
mkdir -p ~/.dsh/skills && cp -r .dsh/skills/* ~/.dsh/skills/
```

Kiểm — phải ra đúng 9 dòng: `4s`, `4s-check`, `4s-debt`, `4s-flow`, `4s-help`, `4s-interview`,
`4s-lexicon`, `4s-review`, `4s-ui-debug`.

```powershell
Get-ChildItem "$env:USERPROFILE\.dsh\skills" -Name
```

### Bước 3. Bật 4S cho mọi task code

```powershell
notepad "$env:USERPROFILE\.dsh\AGENTS.md"
```

Thêm vào cuối file đúng một dòng, lưu, đóng Notepad:

```
Bật skill 4s ở cấp full cho mọi task code.
```

Chỉ muốn bật cho một dự án: thêm dòng đó vào `AGENTS.md` ở gốc dự án (cả team dùng chung).

### Bước 4. Kiểm đã ăn chưa

Mở agent, gõ `/4s-help` rồi Enter. Ra thẻ tra cứu (bảng cấp độ, bảng skill, bảng mã luật) là **cài
xong**. Không ra: đóng agent rồi mở lại — skill chỉ được đọc lúc khởi động — hoặc làm lại Bước 2.

## Dùng hằng ngày

Từ đây bạn chỉ làm một việc: **gõ điều mình muốn vào ô chat, bằng lời thường.** Bảy tình huống dưới đây theo đúng thứ tự lần đầu dùng.

### 1. Ngày đầu trong dự án: tạo từ điển

Bắt buộc, một lần cho mỗi dự án: chưa có từ điển thì 4S không cho agent code.

```
/4s-lexicon
```

Agent đọc code, README, tên bảng rồi viết `LEXICON.md` ở gốc dự án; từ nào không suy ra được thì nó
hỏi bạn (trả lời theo mục 4). Mỗi từ có **nghĩa**, **ví dụ**, và **KHÔNG phải** — khách hàng đọc được.

### 2. Việc hằng ngày: nhờ làm một chức năng

Gõ như nói với đồng nghiệp, không cần đúng định dạng:

```
Thêm chức năng đổi mật khẩu cho trang tài khoản.
```

Còn chỗ mơ hồ thì nó **hỏi một lượt** trước khi viết, mỗi câu kèm sẵn đề xuất:

```
❓ Câu 1 — Đổi mật khẩu xong có bắt đăng nhập lại không?
   a) Có, đăng xuất mọi thiết bị
   b) Không, giữ phiên đang dùng
   → Mình nghiêng (b): code hiện tại chưa có khái niệm phiên thiết bị. Gõ "b" là xong.

❓ Câu 2 — Có gửi email xác nhận không?
   a) Có   b) Làm sau
   → Mình nghiêng (b): repo chưa có chỗ gửi mail.

Còn 1 câu nữa, hỏi sau khi bạn trả lời.
```

Bạn gõ `b, b` là nó bắt đầu viết. Xong nó báo: sửa file nào, bỏ qua gì, rủi ro gì.

### 3. Việc nhỏ: sửa chữ, đổi màu

```
Đổi chữ nút "Gửi" thành "Lưu".
```

Lần này nó làm luôn, **không hỏi câu nào** — việc nhỏ là một file, không đổi hành vi, không có từ mới,
không đụng dữ liệu đã lưu. Lần khác nó hỏi vì việc đó chạm nhiều nơi hơn.

### 4. Cách trả lời khi nó hỏi (quan trọng nhất)

Không cần viết đoạn văn. Bốn cách, cách nào cũng đúng:

| Bạn muốn | Gõ đúng chữ này |
|:---|:---|
| Đồng ý hết đề xuất | `cứ làm theo đề xuất` |
| Chọn từng câu | `a, b, câu 3 thì a` |
| Không hiểu câu nào | `câu 2 nói lại, dễ hiểu hơn` |
| Muốn nó tự quyết | `làm đi, đừng hỏi` (nó vẫn báo đang hiểu theo nghĩa nào) |

Luật phải nhớ: **nó hỏi thì bạn trả lời; chưa trả lời thì nó không sửa gì.** Đây là cố ý — sửa khi
chưa hiểu đúng yêu cầu là việc đắt nhất.

### 5. Bạn thấy một lỗi

Gõ đúng hiện tượng, càng cụ thể càng tốt:

```
Bấm nút Lưu báo thành công, nhưng mở lại thì đơn hàng biến mất.
```

Lượt này nó **chưa sửa gì**, chỉ trình bày bốn thứ rồi dừng:

```
Mình chưa sửa gì. Đây là chẩn đoán:
1. Nguyên nhân: api/luu_don.js:57 ghi vào bộ nhớ tạm, không ghi DB.
2. Đề xuất sửa: gọi db.don_hang.tao(...) trong cùng transaction; ảnh hưởng 3 caller.
3. Từ điển: không phải lỗi nghĩa, "đơn hàng" đã rõ.
4. Chờ bạn duyệt: gõ "sửa đi" để mình làm.
```

Đọc xong gõ `sửa đi`, hoặc `không phải chỗ đó, tìm ở phần thanh toán`. Bạn quyết định, nó không tự sửa.

### 6. Lỗi giao diện: vỡ layout, nút không bấm được

```
/4s-ui-debug Trang tài khoản bị vỡ trên điện thoại.
```

Nó **mở trình duyệt thật**, xem trang đã hiện ra, đọc lỗi console, xem style thực tế, chụp ảnh — rồi
mới nói nguyên nhân kèm bằng chứng (dòng lỗi, tên rule CSS). Vẫn chờ bạn duyệt như mục 5.

### 7. Trước khi commit hoặc merge

```
/4s-review
```

Nó báo cáo thay đổi, đánh số từng phát hiện: đây là gì, vấn đề gì, sửa thế nào, bỏ qua thì sau này ra
sao. Dòng cuối là kết luận `merge được` hoặc `sửa 1 và 3 trước` — muốn nó sửa thì gõ `sửa 1 và 3`.

## Đọc tiếp

- Mọi lệnh, bảng skill, bốn luật, ba cấp độ, cách xử lý khi có chuyện: [SKILLS.md](SKILLS.md)
- Luật code đầy đủ: [.dsh/skills/4s/SKILL.md](.dsh/skills/4s/SKILL.md)
- Mẫu `LEXICON.md`: [.dsh/skills/4s-lexicon/LEXICON.template.md](.dsh/skills/4s-lexicon/LEXICON.template.md)
