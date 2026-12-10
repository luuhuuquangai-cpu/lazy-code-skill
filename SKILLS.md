# Tra cứu — bộ skill 4S

Trang này để tra khi đã cài xong. Cài đặt và ví dụ dùng hằng ngày nằm ở [README.md](README.md).

## Bốn luật

> Bản sao gọn của `4s` mục 3, 4, 5. Sửa luật thì sửa ở đó, không sửa ở đây.

| Mã | Luật | Phép thử nhanh |
|:---|:---|:---|
| `S1` | **Sạch Việc**: mỗi file, mỗi hàm làm đúng một việc | File này có lý do thứ hai để phải sửa không? Có thì tách |
| `S2` | **Sát Nơi**: code của một việc nằm ở một chỗ | Muốn sửa việc này phải mở mấy chỗ? |
| `S3` | **Suôn Dòng**: dữ liệu đi một chiều, tầng trong không import tầng ngoài | Có import ngược tầng, import vòng, hay ghi/emit giữa dòng xử lý không? |
| `S4` | **Số Danh**: mọi log lỗi và `catch` kèm `[module.ham]` | Đọc dòng log có biết ngay file nào, hàm nào không? |

Giới hạn: file ≤ 300 dòng (`L300`), hàm ≤ 40 dòng (`L40`). Vượt giới hạn mà file vẫn làm đúng một
việc là chuyện bình thường — khai `SC` rồi đi tiếp. Vi phạm có chủ ý thì khai bằng comment
`// shortcut: [mã luật] <giới hạn đang chấp nhận>, <khi nào phải nâng cấp>`.

Tầng kiến trúc (mũi tên là "được phép import"):

```
UI → Controller → Use Case → Entity
Controller → Infrastructure (DB, API ngoài, cache) → Entity
```

## Ba cấp độ

> Bản sao gọn của `4s` mục 9. Sửa ở đó, không sửa ở đây.

| Cấp | Lệnh | Hành vi |
|:---|:---|:---|
| **lite** | `/4s lite` | Làm đúng yêu cầu, vi phạm 4S chỉ nêu ở cuối câu trả lời |
| **full** | `/4s` | Mặc định. Luật là luật cứng: vi phạm phải sửa hoặc khai `shortcut:` |
| **ultra** | `/4s ultra` | Như full, thêm phản biện yêu cầu trước khi làm, không tự khai `shortcut:` khi chưa được đồng ý |

Cấp giữ nguyên tới khi đổi hoặc hết session. Bốn cổng `LEX`, `ASK`, `FIX`, `RUN` áp dụng ở cả ba cấp.

## Commit

> Bản sao gọn của `4s` mục 11. Sửa ở đó, không sửa ở đây.

Xong việc là commit, ở cả ba cấp. Cuối mỗi câu trả lời có một dòng `Commit: <id> <mô tả>`.

| Trạng thái repo | Làm gì |
|:---|:---|
| Chưa có commit nào | Hỏi một lần, kèm số file và file đáng ngờ. Kiểm `git config user.email` trước khi hỏi |
| Đã có commit | Ghi tiếp, không hỏi lại |
| Người dùng nói "đừng commit" | Thôi commit tới hết phiên |

Một việc một commit. Chỉ `git add` đúng file của việc này — thấy thay đổi lạ trong cây làm việc thì
dừng và hỏi. Repo có test: đỏ thì không commit.

## Chín skill

| Skill | Loại | Việc |
|:---|:---|:---|
| `4s` | chế độ, bật suốt session | Luật viết code + luật commit. Cấp `lite`, `full` (mặc định), `ultra` |
| `4s-flow` | luồng hệ thống | Năm bước, hỏi dồn một chỗ, kỷ luật context, khi nào xoá context |
| `4s-interview` | quy trình trước khi sửa | Hỏi cho ra chuyện: vòng, cây quyết định, chốt nghĩa vào `LEXICON.md` |
| `4s-lexicon` | sửa `LEXICON.md` | Tạo và bảo trì từ điển dự án |
| `4s-review` | báo cáo một lần | Review một thay đổi |
| `4s-check` | báo cáo một lần | Kiểm cả repo, phép kiểm `C1`–`C8` |
| `4s-debt` | báo cáo một lần | Sổ nợ: gom các comment `shortcut:` |
| `4s-ui-debug` | quy trình | Bug UI: trình duyệt thật trước, code sau |
| `4s-help` | thẻ dẫn đường | Hỏi bạn đang ở đâu rồi chỉ đúng nhánh: mới bắt đầu / đã có dự án / chỉ cần tra |

Mỗi skill nằm ở `.dsh/skills/<tên>/SKILL.md`. Mỗi file làm một việc và không quá 300 dòng. Sửa một
luật thì mở đúng file gốc của luật đó; các file khác chỉ trỏ về, không chép lại.

## Mã khác

Không có bảng này thì các mã dưới đây không tra được ở đâu cả.

| Mã | Nghĩa | Bản gốc |
|:---|:---|:---|
| `LEX` | cổng từ điển: đọc `LEXICON.md` trước mọi task code | `4s` mục 0.1 |
| `ASK` | cổng hỏi lại: `ASK-1` nghĩa từ, `ASK-2` ranh giới hành vi, `ASK-3` phạm vi nơi sửa | `4s` mục 0.2, `4s-interview` mục 2 |
| `FIX` | cổng báo lỗi: chẩn đoán + đề xuất, chờ duyệt rồi mới sửa. Báo lỗi mà còn mơ hồ thì gộp: đọc code, rồi hỏi một câu có sẵn đề xuất cho từng cách hiểu | `4s` mục 0.3 |
| `RUN` | cổng lệnh có ghi: kể tên file nó chạm, có đường lui, không dùng lệnh ghi để trả lời câu hỏi | `4s` mục 0.4 |
| `FLOW` | luồng năm bước: HỎI → CHỐT → LÀM → KIỂM → GHI LẠI | `4s-flow` mục 1 |
| `GATE` | hỏi dồn một chỗ: mọi câu hỏi thuộc bước 1 | `4s-flow` mục 2 |
| `CTX` | kỷ luật context: vùng còn sáng ~150k token, năm lựa chọn ở ranh giới bước | `4s-flow` mục 3 |
| `SC` | vi phạm có khai báo bằng comment `shortcut:` | `4s` mục 5 |
| `CMT` | commit: hỏi một lần khi repo chưa có commit, đã có thì ghi tiếp, cuối câu trả lời báo commit id | `4s` mục 11 |
| `C1`–`C8` | tám phép kiểm của `/4s-check` | `4s-check` mục 2 |
| `M1`–`M3` | ba phép kiểm bản đồ việc trong `LEXICON.md` | `4s-lexicon` mục 10 |

## Gõ gì, ra gì

| Bạn muốn | Gõ | Nó có sửa code? |
|:---|:---|:---|
| Không biết bắt đầu từ đâu | `/4s-help` | không |
| Tạo, sửa từ điển dự án | `/4s-lexicon` | không (chỉ `LEXICON.md`) |
| Chốt nghĩa một từ đang hiểu hai kiểu | `/4s-interview` | không (trừ bản nháp ở nhánh riêng) |
| Kiểm cả repo đang lệch chuẩn ở đâu | `/4s-check` | không |
| Soát thay đổi trước khi commit | `/4s-review` | không |
| Xem còn nợ tạm gì | `/4s-debt` | không |
| Bug giao diện | `/4s-ui-debug` | chỉ sau khi bạn duyệt |
| Không biết đang ở bước nào | `/4s-flow` | không |
| Repo chưa từng có commit | nói `commit đi` | có, tạo commit đầu tiên |
| Không muốn nó commit nữa | nói `đừng commit` | không |
| Muốn nhẹ tay | `/4s lite` | — |
| Muốn gắt nhất | `/4s ultra` | — |
| Tắt 4S trong phiên này | nói `stop 4s` | — |

## Khi có chuyện

| Chuyện | Làm gì |
|:---|:---|
| Nó hỏi nhiều quá | Đó là hỏi dồn một chỗ, để khỏi sửa lại code vừa viết. Gõ `cứ làm theo đề xuất` |
| Nó cứ đòi tạo `LEXICON.md` | Đúng luật. Chạy `/4s-lexicon` một lần, sau đó nó thôi nhắc |
| Nó báo lỗi mà không sửa | Đúng luật. Gõ `sửa đi` để duyệt. Còn mơ hồ thì nó hỏi một câu kèm sẵn đề xuất cho từng cách hiểu, gõ `a` là xong |
| Nó sửa sai hướng | Gõ `dừng, mình muốn ...` rồi nói lại. Đừng để nó sửa tiếp trên nền cái sai |
| Nó commit mà mình không muốn | Gõ `đừng commit` — nó thôi tới hết phiên, mỗi lượt chỉ báo "chưa commit" |
| Trả lời lan man, quên việc cũ | Phiên đã dài. Gõ `/4s-flow` để nó nói nên làm gì tiếp, thường là mở phiên mới |
| Trả lời khó hiểu, nhiều mã luật | Đúng chỗ cần sửa: `4s` mục 8.1 là luật về cách giải thích. Mã luật phải đứng sau lời thường, mỗi thuật ngữ kèm một câu nói hậu quả thật |
| Gõ `/4s-help` không ra gì | Skill chỉ đọc lúc khởi động: đóng agent, mở lại. Vẫn không ra thì cài lại Bước 2 ở README |
| Muốn bỏ hẳn 4S | Nói `stop 4s`. Bật lại: `/4s` |

## Bắt đầu với một repo lạ

`/4s-lexicon` một lần để có `LEXICON.md`, rồi `/4s-check` để biết đang lệch đâu, và `/4s-review`
trước mỗi lần merge. Trình tự và ví dụ từng bước: [README.md](README.md).

## Cấu trúc repo

```
.dsh/skills/          chín skill, mỗi skill một thư mục
  4s/SKILL.md         bản gốc của bốn luật, giới hạn, nợ, bốn cổng
  4s-lexicon/         từ điển + LEXICON.template.md
  4s-flow/            luồng năm bước + KE_HOACH.template.md
  ...
README.md             hướng dẫn: vì sao, dành cho ai, cài, dùng hằng ngày
SKILLS.md             trang này
```

Hai file `.template.md` là thứ để **chép vào dự án của bạn**, không phải file của bộ skill:
`LEXICON.md` và `KE_HOACH.md` chỉ tồn tại trong repo dự án, ở gốc repo đó.

## Giấy phép

MIT. Xem [LICENSE](LICENSE).
