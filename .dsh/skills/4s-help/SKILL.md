---
name: 4s-help
description: >
  Thẻ dẫn đường cho bộ 4S: hỏi một câu để biết người dùng mới bắt đầu, đã có dự án, hay chỉ cần tra
  lệnh, rồi chỉ hiện đúng nhánh đó. Hiện một lần, không ghi file. Dùng cho /4s-help, "4s help",
  "4s dùng thế nào", "bắt đầu từ đâu", "dùng tính năng nào để check dự án".
---

# 4S Help

Thẻ này **dẫn đường**, không tra cứu. Tra bảng thì mở `SKILLS.md`.

## Việc đầu tiên: hỏi một câu

Hỏi đúng một câu kèm ba lựa chọn, rồi **chỉ hiện nhánh người dùng chọn**. Chưa trả lời thì dừng,
không in cả ba nhánh, không đoán.

> Bạn đang ở đâu?
> **a)** Mới bắt đầu, chưa có gì
> **b)** Đã có dự án đang chạy
> **c)** Chỉ cần tra một lệnh

## a) Mới bắt đầu

Đây là đường đi riêng cho người mới, **không phải** năm bước của `/4s-flow`. Không cần nhớ thứ tự.

| Lần lượt | Gõ | Ra gì |
|:---|:---|:---|
| đầu tiên | `/4s-lexicon` | `LEXICON.md` — từ điển dự án, viết bằng lời đời thường |
| hằng ngày | nói việc muốn làm bằng lời thường | agent hỏi dồn một lượt; gõ `cứ làm theo đề xuất` là nó làm |
| khi chưa rõ ý | `/4s-interview` | hỏi bạn cho ra chuyện trước khi viết code |
| trước khi commit | `/4s-review` | soát thay đổi |
| xong việc | không cần gõ gì | nó tự commit, cuối câu trả lời có dòng `Commit: <id> ...` |
| khi thấy lạc | `/4s-flow` | biết đang ở bước nào, nên hỏi hay nên làm |

Chưa cài bộ skill: bốn bước cài ở `README.md`, mục "Cài một lần".

## b) Đã có dự án

| Lần lượt | Gõ | Ra gì |
|:---|:---|:---|
| đầu tiên | `/4s-check` | báo cáo cả repo: phải sửa / nên sửa / nhỏ, đánh số |
| tiếp theo | nói `sửa 2 và 5` | agent sửa đúng những mục bạn chọn |
| trước mỗi merge | `/4s-review` | soát riêng phần vừa đổi |
| thỉnh thoảng | `/4s-debt` | xem còn nợ `shortcut:` gì |

Repo đã có commit: nó ghi tiếp sau mỗi việc, không hỏi. Repo chưa từng có commit: lần đầu nó hỏi một
câu kèm số file — trả lời một lần là xong, từ đó tự làm.

`/4s-check` không sửa code: nó báo cáo rồi dừng, sửa là lượt sau.

## c) Chỉ cần tra

| Muốn | Mở, gõ |
|:---|:---|
| Bảng đầy đủ: cấp độ, chín skill, mã `S1`–`S4`, mã khác, khi có chuyện | `SKILLS.md` |
| Đổi độ gắt | `/4s lite` · `/4s` · `/4s ultra` |
| Bug giao diện, vỡ layout | `/4s-ui-debug` |
| Tắt trong phiên này | nói `stop 4s` |
