<img src="icon.png" width="96" align="right" alt="">

# Navigator for Xiaomi Band: chỉ đường Google Maps trên Xiaomi Smart Band 10

Navigator hiện chỉ dẫn rẽ từng bước của Google Maps lên **Xiaomi Smart Band 10** thành một màn hình dẫn đường cố định:
mũi tên, khoảng cách tới chỗ rẽ, tên đường, thời gian/quãng đường còn lại, giờ đến. Vòng rung trước mỗi chỗ rẽ.

*Google Maps turn-by-turn directions on the Xiaomi Smart Band 10, through Gadgetbridge. App UI in English and Vietnamese.*

🌐 Trang giới thiệu: **https://minhngoc2512.github.io/bandnav/** · 💬 Nhóm Telegram: **[t.me/miband_navigator](https://t.me/miband_navigator)** · ☕ [Ủng hộ tác giả](#ủng-hộ--buy-me-a-coffee)

## Tính năng

- Màn hình dẫn đường cập nhật liên tục trên vòng (không phải thông báo bật lên mỗi lần đổi chỉ dẫn).
- Rung 1/2/3 nhịp khi còn 200/100/50 m tới chỗ rẽ (chỉnh được), nhịp ngắn hoặc dài.
- Tuỳ chỉnh cỡ mũi tên và chữ, màu nhấn, ẩn/hiện từng dòng, giữ màn hình vòng sáng; có xem trước.
- Tự đóng app trên vòng khi tắt chỉ đường.
- Trình hướng dẫn thiết lập từng bước, tự làm hộ phần lớn các bước.

## Cài đặt

**Cần:** điện thoại Android 8 trở lên, Xiaomi Smart Band 10 đã từng ghép với Mi Fitness (để lấy auth key), Google Maps,
và Gadgetbridge bản dành riêng cho Navigator (app tự tải và cài ở bước 2).

1. Tải **Navigator** ở trang [Releases](https://github.com/minhngoc2512/bandnav/releases) (`BandNav-x.y.z.apk`) và cài.
   Không cần tắt Play Protect: Chrome báo "Tệp có thể gây hại" → **Vẫn tải xuống**; Play Protect báo "Nên quét ứng dụng"
   → **Chi tiết khác → Cài đặt mà không quét** (hoặc Quét ứng dụng). Trên Xiaomi, HyperOS tắt **Tự khởi chạy** mỗi lần cập nhật:
   mở Navigator một lần sau khi cập nhật. Nếu đã [ghép đôi thiết lập tự động](#thiết-lập-tự-động-không-cần-shizuku), Navigator tự bật
   lại; nếu không, bấm nút ở bước Tự khởi chạy.
2. Mở Navigator. Nên [ghép đôi thiết lập tự động](#thiết-lập-tự-động-không-cần-shizuku) trước, rồi làm theo phần **Thiết lập**:
   1. **Cài Gadgetbridge**: app tự tải bản đã vá ([gb-2026.11.1-bandnav](https://github.com/minhngoc2512/bandnav/releases/tag/gb-2026.11.1-bandnav)).
      Nếu đang dùng Gadgetbridge của F-Droid: xuất dữ liệu (Data management → Export zip), gỡ, cài bản vá rồi nhập lại.
   2. **Lấy auth key** từ log của Mi Fitness (cần thiết lập tự động), hiện dạng che, có nút Sao chép.
   3. **Tắt Mi Fitness** (và trên máy Xiaomi: **dừng Xiaomi Interconnectivity**), vì chúng giữ kênh Bluetooth của vòng.
   4. **Ghép vòng trong Gadgetbridge** bằng auth key, rồi **chọn vòng** trong Navigator.
   5. Cho phép đọc thông báo; trong Gadgetbridge bật *Allow messages to watch apps*, *Bluetooth Intent API* (để Navigator
      kết nối lại vòng khi bị ngắt) và tắt chỉ đường Google Maps có sẵn.
   6. Trên máy Xiaomi: **cho phép Tự khởi chạy** cho Navigator và Gadgetbridge.
   7. **Cài app "Chỉ đường" lên vòng** (đóng gói sẵn trong Navigator), cho Navigator và Gadgetbridge chạy nền không hạn chế.
3. Bắt đầu chỉ đường trong Google Maps, vòng tự hiện màn hình dẫn đường.

### Thiết lập tự động (không cần Shizuku)

Ghép đôi một lần để Navigator tự làm hộ các bước thiết lập. Cần **Android 11 trở lên** và kết nối Wi-Fi (không cần Internet).

**Ghép đôi (làm một lần):**

1. Bật **Tuỳ chọn nhà phát triển**: Cài đặt → Giới thiệu điện thoại → chạm 7 lần vào phiên bản HĐH (Xiaomi: "Phiên bản HyperOS").
   Trên Xiaomi bật thêm **Gỡ lỗi USB (Cài đặt bảo mật)** trong Tuỳ chọn nhà phát triển (cần SIM và tài khoản Mi), thiếu
   mục này thì không cấp quyền được.
2. Trong Navigator, khung **Thiết lập tự động** → bấm **Ghép đôi**. Navigator hiện thông báo "Ghép đôi Navigator" và mở
   Tuỳ chọn nhà phát triển (Android 13+ sẽ hỏi quyền hiện thông báo: cho phép rồi bấm Ghép đôi lần nữa).
3. Bật **Gỡ lỗi không dây** (trên Xiaomi tên là **Gỡ lỗi qua Wi-Fi**), bấm vào tên mục đó, chọn
   **Ghép nối thiết bị bằng mã ghép nối**. Hộp thoại hiện mã 6 số.
4. Giữ nguyên hộp thoại, kéo thanh thông báo xuống, ở thông báo của Navigator bấm **Nhập mã**, gõ mã rồi bấm gửi.
   (Hộp thoại sẽ đóng nếu rời khỏi màn hình Cài đặt, nên phải nhập mã qua thông báo.)
5. Thông báo đổi thành "Đã ghép đôi Navigator"; trong danh sách thiết bị đã ghép nối có `BandNav@<tên máy>`.
   Quay lại Navigator: khung Thiết lập tự động báo đã ghép đôi, các bước có nhãn **Tự động** có nút làm hộ.

**Sau khi ghép đôi:** có thể tắt Gỡ lỗi USB và Gỡ lỗi không dây (nhiều app ngân hàng không chạy khi đang bật gỡ lỗi),
nhưng giữ **Tuỳ chọn nhà phát triển** bật. Nút **Huỷ ghép đôi** gỡ ghép đôi bất cứ lúc nào.

**Android 8–10:** dùng [Shizuku](https://shizuku.rikka.app/), bấm "Hoặc dùng Shizuku" trong khung Thiết lập tự động để xem cách bật.

### Khắc phục sự cố

- **Gadgetbridge treo ở "Connecting"**: Mi Fitness hoặc Xiaomi Interconnectivity (`mi_connect_service`) đang giữ kênh Bluetooth, xem bước 3.
- **Ghép đôi báo "Mã sai hoặc hộp thoại đã đóng"**: mở lại *Ghép nối thiết bị bằng mã ghép nối* (mỗi lần mở là mã mới) và
  nhập mã qua thông báo khi hộp thoại vẫn đang hiện. Báo "không thấy hộp thoại ghép nối": hộp thoại mã ghép nối phải đang
  mở, và máy phải đang kết nối Wi-Fi.
- **Thiết lập tự động báo "Cần kết nối Wi-Fi" / "Gỡ lỗi không dây đang tắt"**: kết nối Wi-Fi; kiểm tra Tuỳ chọn nhà phát
  triển còn bật (tắt nó thì Android tắt luôn Gỡ lỗi không dây).
- **Android không cho bật quyền đọc thông báo** (app cài từ file): Cài đặt → Ứng dụng → Navigator → ⋮ → Cho phép cài đặt bị hạn chế.
- **Vòng mất kết nối với Gadgetbridge**: Navigator hiện cảnh báo (trong app và thông báo khi đang chỉ đường), tự nhờ
  Gadgetbridge kết nối lại, và có nút **Kết nối lại**. Việc này cần bật *Bluetooth Intent API* trong Gadgetbridge
  (Cài đặt → Tuỳ chọn cho nhà phát triển → Intent API). Hoặc mở Gadgetbridge và chạm vào vòng.
- **Vòng không hiện gì khi chỉ đường**: trên máy Xiaomi kiểm tra **Tự khởi chạy** của Navigator (Bảo mật → Tự khởi chạy, hoặc
  bước "Cho phép Tự khởi chạy" trong app).
  Kiểm tra thêm *Allow messages to watch apps* trong Gadgetbridge và Gadgetbridge là bản đã vá.

## Thống kê sử dụng

Từ bản 0.6.0, app gửi thống kê sử dụng ẩn danh qua Firebase Analytics (Google): số lượt mở app, số lần chỉ đường và
thời lượng, phiên bản app, dòng máy, quốc gia. Không gửi lộ trình, vị trí chính xác, auth key hay ID quảng cáo.
Tắt được trong menu ⋮ → **Cài đặt** → *Gửi thống kê sử dụng ẩn danh*.

## Hỏi đáp, báo lỗi

Tham gia nhóm Telegram **[https://t.me/miband_navigator](https://t.me/miband_navigator)** để hỏi cách cài, báo lỗi, góp ý tính năng, hoặc mở
[Issues](https://github.com/minhngoc2512/bandnav/issues) trên GitHub.

*Questions and bug reports: join the Telegram group https://t.me/miband_navigator or open a GitHub issue.*

## Ủng hộ / Buy me a coffee

Navigator miễn phí và không có quảng cáo. Nếu app giúp ích cho bạn, có thể mời tác giả một ly cà phê: quét mã bằng MoMo
hoặc app ngân hàng bất kỳ (VietQR / Napas 247). Cảm ơn bạn! ☕

*Navigator is free and ad-free. If it helps you, you can buy the author a coffee: scan with MoMo or any Vietnamese banking
app (VietQR / Napas 247).*

<img src="assets/donate-momo.png" width="260" alt="Mã QR MoMo / VietQR ủng hộ tác giả">

## Giấy phép

**Navigator for Xiaomi Band** (trước đây là BandNav) và app "Chỉ đường" trên vòng: phần mềm miễn phí, © 2026 Minh Ngoc. Được tự do tải, cài và dùng; không được bán
lại. (Các bản đến 0.5.2 được phát hành theo AGPL-3.0.)

**Gadgetbridge đã vá** (`Gadgetbridge-*-bandnav.apk`): Gadgetbridge © các tác giả Gadgetbridge, giấy phép
[AGPL-3.0](gb-patch/LICENSE). Mã nguồn: [Gadgetbridge gốc](https://codeberg.org/Freeyourgadget/Gadgetbridge) +
[bản vá](gb-patch), cách dựng lại trong [`gb-patch/README.md`](gb-patch/README.md). Đây là bản không chính thức, không
được dự án Gadgetbridge hỗ trợ.

Navigator không liên kết với Xiaomi, Google hay dự án Gadgetbridge.
