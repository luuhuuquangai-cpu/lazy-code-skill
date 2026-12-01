# Hướng dẫn dùng bộ 4S — từng bước, cho người mới

File này viết cho người **chưa từng dùng agent**. Cứ làm đúng thứ tự: mỗi bước ghi rõ bạn gõ gì,
màn hình hiện gì, không ra thì làm gì. Không cần biết code để đọc hết file này.

## Phần A — Ba thứ này là gì (đọc 1 phút)

| Thứ | Nói bằng lời thường | Ví như |
|:---|:---|:---|
| **Agent** | Chương trình chat với AI, nhưng làm được việc trên máy: mở file, sửa file, chạy lệnh | Người thợ |
| **Skill** | Tờ nội quy dán vào agent: làm nghề này thì theo cách này | Nội quy ở xưởng |
| **4S** | Bộ bốn luật code nằm trong tờ nội quy đó | Cách làm nghề |

Nhớ một câu: **agent là thợ, 4S là cách làm nghề.** Cài xong thì agent tự làm theo, bạn không phải
nhắc lại luật nào — chỉ cần nói mình muốn gì.

## Phần B — Cài một lần, dùng mãi

### Bước 1. Mở agent

Mở trình duyệt, vào địa chỉ agent đang chạy trên máy — bản đang dùng ở đây là
`http://127.0.0.1:3080`. Bạn thấy một trang có ô chat ở dưới cùng: **đó là chỗ duy nhất bạn cần
gõ.** Không mở được thì hỏi người đã cài máy này.

### Bước 2. Cài bộ skill (copy 2 dòng lệnh)

Bấm Start, gõ `powershell`, Enter. Dán hai dòng này, mỗi lần một dòng rồi Enter:

```powershell
New-Item -ItemType Directory -Force "$env:USERPROFILE\.dsh\skills" | Out-Null
Copy-Item "C:\Users\rtx1650\Desktop\skill 4s\.dsh\skills\*" "$env:USERPROFILE\.dsh\skills\" -Recurse -Force
```

Chạy im lặng là chạy đúng — không có chữ đỏ là được. Kiểm bằng lệnh này, phải ra 9 dòng: `4s`,
`4s-check`, `4s-debt`, `4s-flow`, `4s-help`, `4s-interview`, `4s-lexicon`, `4s-review`, `4s-ui-debug`.

```powershell
Get-ChildItem "$env:USERPROFILE\.dsh\skills" -Name
```

### Bước 3. Bật 4S mỗi lần mở agent

```powershell
notepad "$env:USERPROFILE\.dsh\AGENTS.md"
```

Thêm vào cuối file đúng một dòng, lưu, đóng Notepad:

```
Bật skill 4s ở cấp full cho mọi task code.
```

### Bước 4. Kiểm đã ăn chưa

Quay lại ô chat, gõ `/4s-help` rồi Enter. Ra một thẻ tra cứu (bảng cấp độ, bảng skill, bảng mã
luật) là **cài xong**. Không ra: đóng agent rồi mở lại — skill chỉ được đọc lúc khởi động — hoặc
làm lại Bước 2.

## Phần C — Dùng hằng ngày

Từ đây bạn chỉ làm một việc: **gõ điều mình muốn vào ô chat, bằng lời thường.** Sáu tình huống
dưới đây theo đúng thứ tự lần đầu dùng.

### C1. Ngày đầu trong dự án: tạo từ điển

Bắt buộc, làm một lần cho mỗi dự án. Chưa có từ điển thì 4S không cho agent code. Gõ:

```
/4s-lexicon
```

Agent đọc code, README, tên bảng rồi viết `LEXICON.md` ở gốc dự án; từ nào nó không suy ra được
thì hỏi bạn (trả lời theo C4). Trong file đó mỗi từ là một mục, gồm **nghĩa** một câu đời thường,
**ví dụ**, và **KHÔNG phải** (nó không phải cái gì) — người không biết code đọc cũng hiểu, nên đưa
cho quản lý hay khách hàng đọc được.

### C2. Việc hằng ngày: nhờ làm một chức năng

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

### C3. Việc nhỏ: sửa chữ, đổi màu

```
Đổi chữ nút "Gửi" thành "Lưu".
```

Lần này nó làm luôn, **không hỏi câu nào** — việc nhỏ (một file, không đổi hành vi, không có từ
mới, không đụng dữ liệu đã lưu). Đừng ngạc nhiên khi lần này nó không hỏi mà lần khác lại hỏi:
việc càng chạm nhiều nơi thì càng phải hỏi.

### C4. Cách trả lời khi nó hỏi (quan trọng nhất)

Không cần viết đoạn văn. Bốn cách, cách nào cũng đúng:

| Bạn muốn | Gõ đúng chữ này |
|:---|:---|
| Đồng ý hết đề xuất | `cứ làm theo đề xuất` |
| Chọn từng câu | `a, b, câu 3 thì a` |
| Không hiểu câu nào | `câu 2 nói lại, dễ hiểu hơn` |
| Muốn nó tự quyết | `làm đi, đừng hỏi` (nó vẫn báo đang hiểu theo nghĩa nào) |

Luật phải nhớ: **nó hỏi thì bạn trả lời; chưa trả lời thì nó không sửa gì.** Đây là cố ý — sửa
khi chưa hiểu đúng yêu cầu là việc đắt nhất.

### C5. Bạn thấy một lỗi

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

Đọc xong, gõ `sửa đi` — hoặc `không phải chỗ đó, tìm ở phần thanh toán`. Bạn quyết định, nó không
tự sửa.

### C6. Lỗi giao diện: vỡ layout, nút không bấm được

```
/4s-ui-debug Trang tài khoản bị vỡ trên điện thoại.
```

Nó **mở trình duyệt thật**, xem trang đã hiện ra, đọc lỗi console, xem style thực tế, chụp ảnh —
rồi mới nói nguyên nhân kèm bằng chứng (dòng lỗi, tên rule CSS). Vẫn chờ bạn duyệt như C5. Sửa
xong nó mở lại trình duyệt kiểm lần hai mới báo xong.

### C7. Trước khi commit hoặc merge

```
/4s-review
```

Nó báo cáo những gì vừa thay đổi, đánh số từng phát hiện, mỗi cái nói rõ: đây là gì, vấn đề gì,
sửa thế nào, bỏ qua thì sau này ra sao. Dòng cuối là kết luận `merge được` hoặc `sửa 1 và 3
trước`. Muốn nó sửa thì gõ `sửa 1 và 3`.

## Phần D — Gõ gì, ra gì

| Bạn muốn | Gõ | Nó có sửa code? |
|:---|:---|:---|
| Xem lại toàn bộ lệnh | `/4s-help` | không |
| Tạo, sửa từ điển dự án | `/4s-lexicon` | không (chỉ `LEXICON.md`) |
| Chốt nghĩa một từ đang hiểu hai kiểu | `/4s-interview` | không (trừ bản nháp ở nhánh riêng) |
| Kiểm cả repo đang lệch chuẩn ở đâu | `/4s-check` | không |
| Soát thay đổi trước khi commit | `/4s-review` | không |
| Xem còn nợ tạm gì | `/4s-debt` | không |
| Bug giao diện | `/4s-ui-debug` | chỉ sau khi bạn duyệt |
| Không biết đang ở bước nào | `/4s-flow` | không |
| Muốn nhẹ tay | `/4s lite` | — |
| Muốn gắt nhất | `/4s ultra` | — |
| Tắt 4S trong phiên này | nói `stop 4s` | — |

## Phần E — Khi có chuyện

| Chuyện | Làm gì |
|:---|:---|
| Nó hỏi nhiều quá | Đó là hỏi dồn một chỗ, để khỏi sửa lại code vừa viết. Gõ `cứ làm theo đề xuất`. |
| Nó cứ đòi tạo `LEXICON.md` | Đúng luật. Chạy `/4s-lexicon` một lần, sau đó nó thôi nhắc. |
| Nó báo lỗi mà không sửa | Đúng luật. Gõ `sửa đi` để duyệt. |
| Nó sửa sai hướng | Gõ `dừng, mình muốn ...` rồi nói lại. Đừng để nó sửa tiếp trên nền cái sai. |
| Trả lời lan man, quên việc cũ | Phiên đã dài. Gõ `/4s-flow` để nó nói nên làm gì tiếp, thường là mở phiên mới. |
| Muốn bỏ hẳn 4S | Nói `stop 4s`. Bật lại: `/4s`. |

## Phần F — Đọc tiếp

- Bảng skill, cài đặt, giấy phép: [README.md](README.md)
- Luật code đầy đủ: [.dsh/skills/4s/SKILL.md](.dsh/skills/4s/SKILL.md)
- Luồng năm bước và khi nào xoá context: [.dsh/skills/4s-flow/SKILL.md](.dsh/skills/4s-flow/SKILL.md)
- Mẫu `LEXICON.md`: [.dsh/skills/4s-lexicon/LEXICON.template.md](.dsh/skills/4s-lexicon/LEXICON.template.md)
