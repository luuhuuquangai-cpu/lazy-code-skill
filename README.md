# Lazy Code Skill

**Nội quy code cho agent: viết ít code nhất mà vẫn giải quyết trọn vấn đề. Code còn lại phải tìm
được, sửa được, và tự khai tên khi hỏng.**

Bộ **9 skill** đóng gói chuẩn **4S** — Sạch Việc, Sát Nơi, Suôn Dòng, Số Danh. Cài một lần, dùng
mỗi ngày. Trang này viết cho cả người không biết code.

**Dễ dùng đến mức chỉ cần nhớ ba câu** — không phải học cú pháp, không phải nhớ tên skill nào:

```
Không biết bắt đầu từ đâu     →  /4s-help
Nó hỏi mà bạn không muốn chọn →  cứ làm theo đề xuất
Nó chẩn đoán xong, đồng ý     →  sửa đi
```

## Chín skill, một chuỗi

Không phải chín thứ ngang hàng. Có **một luật nền chạy suốt**, **một bộ đếm bước**, và bảy công cụ
gắn vào đúng chỗ của chúng.

![Sơ đồ: 4s là luật nền, 4s-flow chia một việc thành năm bước, bốn skill còn lại là công cụ ngoài chuỗi](docs/so-do-4s.svg)

*`4s` chạy suốt mà bạn không phải gõ. `4s-flow` chia một việc thành năm bước, mỗi bước một skill.
Bốn skill dưới cùng là công cụ gọi khi cần, không nằm trên đường đi của một việc.*

Bản chữ, để chép vào ghi chú hoặc đọc ở nơi không xem được ảnh:

```
4s   luật nền, luôn bật — không gõ, không tắt
 │
 └─ 4s-flow   quyết định đang ở bước nào
     │
     ├─ bước 1  HỎI   →  4s-interview   hỏi dồn một lượt
     ├─ bước 2  CHỐT  →  4s-lexicon     ghi nghĩa vào LEXICON.md
     ├─ bước 3  LÀM   →  code theo S1–S4
     ├─ bước 4  KIỂM  →  4s-review      soát đúng phần vừa đổi
     └─ bước 5  GHI   →  4s-lexicon + commit (4s mục 11)

Ngoài chuỗi:  4s-check (cả repo) · 4s-debt (nợ) · 4s-ui-debug (bug UI) · 4s-help (tra)
```

### Đọc chuỗi này thế nào

**`4s` là thứ duy nhất chạy 100% thời gian.** Bạn không gõ nó, không tắt nó. Nó là bộ luật mà bảy
skill kia chỉ trỏ về — muốn sửa một luật thì mở đúng file gốc, không chép lại.

**`4s-flow` là bộ đếm bước.** Nó không sửa code, không sửa từ điển; nó chỉ nói đang ở bước nào và
được làm gì. Lú giữa phiên thì gõ nó.

**Năm bước là đường đi của một việc.** Hỏi trước, chốt nghĩa, rồi mới viết. Bước 3 không được bắt
đầu khi còn chỗ phải đoán — vì sửa khi chưa hiểu đúng yêu cầu là việc đắt nhất.

**Bốn skill ngoài chuỗi không phải bước nào cả.** Chúng là công cụ gọi khi cần, không nằm trên
đường đi của một việc.

### Khi nào gõ cái nào

| Skill | Gõ khi | Không gõ khi |
|:---|:---|:---|
| `4s` | không bao giờ — luôn bật | — |
| `4s-flow` | bắt đầu việc lớn, hoặc thấy lú | việc đã rõ, gói trong một file |
| `4s-interview` | yêu cầu mơ hồ, một từ hiểu hai kiểu | agent đã hỏi dồn xong |
| `4s-lexicon` | dự án chưa có `LEXICON.md` | từ điển đã khớp code |
| `4s-review` | trước mỗi merge | đang giữa việc |
| `4s-check` | nhận repo lạ, hoặc định kỳ | vừa sửa xong một chỗ — dùng `4s-review` |
| `4s-debt` | muốn biết đang nợ gì | — |
| `4s-ui-debug` | bug giao diện, vỡ layout | bug logic, bug dữ liệu |
| `4s-help` | lần đầu dùng, không biết bắt đầu từ đâu | đã quen rồi thì thừa |

### Thực tế bạn sẽ dùng cái nào

**Ba skill này gánh gần hết giá trị:** `4s` chạy ngầm mọi lúc mà bạn không phải làm gì,
`4s-review` là thứ bạn gõ nhiều thứ hai, `4s-lexicon` chạy một lần cho mỗi dự án. Sáu cái còn lại là
công cụ chuyên dụng — đúng việc thì gọi, không thì thôi.

Không cần nhớ chín cái tên. Chỉ cần nhớ **một lệnh `/4s-help`** khi không biết bắt đầu từ đâu.

## 30 giây hiểu bộ này

| Câu hỏi | Trả lời |
|:---|:---|
| **Nó là gì** | Một bộ nội quy để agent tự theo, không phải nhắc lại: viết ít code, code ở đúng một chỗ, log lỗi có tên |
| **Nó chặn cái gì** | Bốn kiểu hỏng hay gặp nhất của agent — [bảng ở mục Vì sao](#vì-sao-lazy-code-ra-đời) |
| **Nó tự commit không** | Có, và cuối mỗi câu trả lời báo commit id. Repo chưa từng có commit thì nó hỏi một câu trước |
| **Cài mất bao lâu** | 4 bước, khoảng 3 phút: chép một thư mục, thêm một dòng vào `AGENTS.md` |
| **Phải học gì** | Một lệnh: `/4s-help`. Nó hỏi bạn đang ở đâu rồi chỉ đúng đường |
| **Dùng thế nào** | Gõ điều bạn muốn bằng lời thường. Còn mơ hồ thì nó hỏi một lượt, bạn gõ `a, b` là nó làm |
| **Không dành cho** | Dự án làm một lần rồi bỏ, hoặc việc không phải code — lý do ở mục [Dành cho ai](#dành-cho-ai) |

Còn lại trang này: vì sao có bộ này, dành cho ai, cài thế nào, mỗi ngày gõ gì.

![Báo cáo /4s-check trên một project mẫu 6 file](docs/4s-check.png)

*Ảnh thật: chạy `/4s-check` trên một project Node.js 6 file không có `LEXICON.md`. Bảy phát hiện, mỗi
cái kèm file:dòng, cách sửa, và lý do phải sửa — đúng định dạng báo cáo của bộ skill.*

## Dễ dùng ở chỗ nào

Bảng này trả lời đúng những lo lắng hay gặp nhất của người mới:

| Điều bạn tưởng phải làm | Thực tế |
|:---|:---|
| Học thuộc 9 skill | Nhớ một lệnh: `/4s-help`. Nó hỏi bạn đang ở đâu rồi chỉ đúng đường |
| Nhớ cú pháp, viết đúng định dạng | Gõ như nói với đồng nghiệp: "thêm chức năng đổi mật khẩu" |
| Nghĩ câu trả lời cho từng câu nó hỏi | Mỗi câu kèm sẵn đề xuất. Không muốn chọn thì gõ `cứ làm theo đề xuất` |
| Cấu hình, sửa file config | Không. Cài là chép một thư mục, thêm một dòng vào `AGENTS.md` |
| Canh nó đừng sửa bừa | Không cần. Nó không tự sửa khi bạn chưa duyệt |
| Biết code mới dùng được | Không cần. `LEXICON.md` viết bằng lời đời thường, khách hàng đọc được |
| Đọc hết tài liệu trước đã | Không. Đọc mục "Cài một lần" rồi gõ việc bạn muốn làm |

Việc nhỏ — sửa một chữ, đổi một màu — thì nó làm luôn, không hỏi câu nào. Việc lớn thì nó hỏi dồn
một lượt rồi làm, để khỏi phải sửa lại code vừa viết.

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

## Tám từ sẽ gặp hoài

Không cần thuộc trước. Gặp ở đâu khó hiểu thì quay lại đây.

| Từ | Nghĩa đời thường |
|:---|:---|
| **agent** | Con AI bạn đang chat. Nó đọc được file trong máy bạn và sửa code |
| **skill** | Một file hướng dẫn để agent đọc rồi làm theo. "Cài skill" = chép file vào thư mục nó đọc lúc khởi động |
| **4S** | Bốn luật code: Sạch Việc, Sát Nơi, Suôn Dòng, Số Danh |
| **cấp full** | Mức kỷ luật mặc định: luật là luật cứng, vi phạm phải sửa hoặc khai báo. Hai cấp còn lại: `lite` (chỉ nhắc, không chặn), `ultra` (phản biện yêu cầu trước khi làm) |
| **LEXICON.md** | Từ điển của dự án: mỗi từ một nghĩa, viết bằng lời đời thường. Chưa có file này thì 4S không cho agent code |
| **AGENTS.md** | File luật chung của bạn, agent đọc mỗi lần khởi động. Thêm một dòng vào đây là bật 4S cho mọi task |
| **`shortcut:`** | Comment để lại khi cố ý vi phạm 4S, kèm điều kiện khi nào phải sửa. Gom hết lại bằng `/4s-debt` |
| **commit id** | Mã ngắn của một lần ghi lại thay đổi, ví dụ `a1b2c3d`. 4S tự tạo và báo ở cuối mỗi câu trả lời — muốn xem chi tiết thì gõ `git show a1b2c3d` |

## Cài một lần — 4 bước

Không cần biết code, không cần cài thêm phần mềm gì. Chép một thư mục, thêm một dòng, khoảng 3 phút
là xong — và chỉ làm một lần cho mỗi máy.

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

Mở agent, gõ `/4s-help` rồi Enter. Nó hỏi bạn đang ở đâu (mới bắt đầu / đã có dự án / chỉ cần tra
lệnh) — thấy câu hỏi đó là **cài xong**. Không ra: đóng agent rồi mở lại — skill chỉ được đọc lúc khởi
động — hoặc làm lại Bước 2.

## Dùng hằng ngày

Từ đây bạn chỉ làm một việc: **gõ điều mình muốn vào ô chat, bằng lời thường.** Không có lệnh nào
phải thuộc, không có định dạng nào phải đúng. Bảy tình huống dưới đây theo đúng thứ tự lần đầu dùng —
đọc lướt một lần là đủ, cần thì quay lại tra.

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

### 7. Trước khi merge

```
/4s-review
```

Nó báo cáo thay đổi, đánh số từng phát hiện: đây là gì, vấn đề gì, sửa thế nào, bỏ qua thì sau này ra
sao. Dòng cuối là kết luận `merge được` hoặc `sửa 1 và 3 trước` — muốn nó sửa thì gõ `sửa 1 và 3`.

### 8. Commit: nó tự làm, bạn chỉ đọc mã

Xong mỗi việc nó commit và báo ở dòng cuối:

```
Commit: a1b2c3d feat: thêm đổi mật khẩu cho trang tài khoản
```

Mã đó dùng được ngay: `git show a1b2c3d` để xem nó đổi cái gì, `git revert a1b2c3d` để hoàn tác.

Ba chuyện nên biết:

- **Repo chưa từng có commit** thì lần đầu nó hỏi một câu, kèm số file và file đáng ngờ như `.env`.
  Trả lời `có` một lần là xong, từ đó về sau nó không hỏi nữa.
- **Repo đã có commit** thì nó ghi tiếp, không hỏi.
- **Không muốn nó commit** thì gõ `đừng commit`. Nó thôi tới hết phiên.

Thấy file lạ trong thư mục mà bạn tự sửa tay, nó **dừng lại hỏi** thay vì gộp file đó vào commit của
nó — việc của bạn vẫn là việc của bạn.

## Đọc tiếp

Không cần đọc hết. Mới cài xong thì đọc mục "Dùng hằng ngày" ở trên là đủ dùng.

- Mọi lệnh, bảng skill, bốn luật, ba cấp độ, cách xử lý khi có chuyện: [SKILLS.md](SKILLS.md)
- Luật code đầy đủ: [.dsh/skills/4s/SKILL.md](.dsh/skills/4s/SKILL.md)
- Mẫu `LEXICON.md`: [.dsh/skills/4s-lexicon/LEXICON.template.md](.dsh/skills/4s-lexicon/LEXICON.template.md)
- Mẫu `KE_HOACH.md` (việc lớn quá một phiên): [.dsh/skills/4s-flow/KE_HOACH.template.md](.dsh/skills/4s-flow/KE_HOACH.template.md)
