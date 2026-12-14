# Gadgetbridge 2026.11.1 + bản vá BandNav

Các lệnh chạy trong thư mục này.
APK đã vá: [release gb-2026.11.1-bandnav](https://github.com/minhngoc2512/bandnav/releases/tag/gb-2026.11.1-bandnav).

**Vấn đề:** Gadgetbridge (cả master 2026-12) chờ vòng báo `CMD_RPK_LAUNCHED` (20/6) trước **mỗi** tin gửi vào rpk.
Band 10 (và Band 9) chỉ gửi 20/6 khi app thật sự khởi động; app đang mở thì lệnh launch bị bỏ qua → tin kẹt mãi trong hàng đợi.

**Bản vá** (`XiaomiRpkService.smali.patch`, sửa smali bằng apktool, không cần build Gradle):
- ghi nhớ gói 20/6 thật cuối cùng của mỗi app (`bandnavLaunched`), xoá khi mất kết nối;
- `sendWearAppMessage`: nếu app đã từng báo launched → vẫn gửi launch (để mở lại nếu app đã đóng),
  rồi phát lại 20/6 đã nhớ vào `handleCommand` → tin được gửi ngay (log `BandNav: direct message to …`);
  giữ lại payload mới nhất trong hàng đợi để nếu app khởi động lại thì 20/6 thật sẽ giao lại.
- **dự phòng (Band 9 và Band 10):** mỗi khi tin phải chờ launch (chưa có 20/6, hoặc chưa có danh sách rpk),
  hẹn 4 giây; nếu tin vẫn còn trong hàng đợi (chưa có 20/6 thật) thì tự dựng 20/6 (id + sha từ danh sách rpk)
  và gửi luôn (log `BandNav: no launched reply from …, sending anyway`); danh sách rpk chưa về thì hẹn tiếp.
  Tin mới nhất vẫn được giữ lại cho 20/6 thật nếu app vừa khởi động. Lớp `XiaomiRpkService$BandnavFallback.smali`
  là Runnable gọi `bandnavFallback`.
  - Band 9 (fw 2.2.90) bỏ qua launch khi app đang mở, như Band 10 ([PR #7250](https://codeberg.org/Freeyourgadget/Gadgetbridge/pulls/7250));
    vòng chạy lâu ngày cũng có thể ngừng trả 20/6. Mi Fitness gửi tin mà không chờ.
  - Thử trên Band 10 (2026-12-14): sau khi Gadgetbridge khởi động lại, vòng tự gửi 20/6 lúc kết nối khi danh sách
    rpk chưa có, nên tin đầu tiên không được gửi ngay (không có 20/6 nào sau launch); bản này gửi nó sau 4 giây.

## Dựng lại
```bash
java -jar apktool.jar d --no-res -o gbpatch Gadgetbridge.apk          # bản F-Droid 2026.11.1
patch gbpatch/smali_classes2/nodomain/freeyourgadget/gadgetbridge/service/devices/xiaomi/services/XiaomiRpkService.smali < XiaomiRpkService.smali.patch
cp 'XiaomiRpkService$BandnavFallback.smali' gbpatch/smali_classes2/nodomain/freeyourgadget/gadgetbridge/service/devices/xiaomi/services/
java -jar apktool.jar b gbpatch -o unsigned.apk
zipalign -f -p 4 unsigned.apk aligned.apk
apksigner sign --ks <keystore của bạn> --out Gadgetbridge-2026.11.1-bandnav.apk aligned.apk
```

## Cài đặt
- Chữ ký khác bản F-Droid → phải gỡ bản cũ. Trước khi gỡ: Data management → **Export zip**, cài bản vá rồi
  Welcome → **Restore backup**. Vòng tự kết nối lại bằng auth key cũ.
- Không cập nhật từ F-Droid (khác chữ ký); bản vá mới được phát hành ở trang Releases.

Giấy phép: Gadgetbridge là AGPL-3.0; bản vá này cũng theo AGPL-3.0.
