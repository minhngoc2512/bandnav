<img src="icon.png" width="96" align="right" alt="">

# WristNav: chỉ đường Google Maps trên Xiaomi Smart Band 10

WristNav hiện chỉ dẫn rẽ từng bước của Google Maps lên **Xiaomi Smart Band 10** thành một màn hình dẫn đường cố định:
mũi tên, khoảng cách tới chỗ rẽ, tên đường, thời gian/quãng đường còn lại, giờ đến. Thiết bị rung trước mỗi chỗ rẽ.
Từ bản 0.8.7, WristNav (trước đây tên là **BandNav**) **đi qua Mi Fitness được**: Mi Fitness vẫn giữ thiết bị như thường. Vẫn có thể kết nối trực tiếp, không cần Gadgetbridge.
App có 30 ngôn ngữ và tự dùng ngôn ngữ của điện thoại; đổi được trong Cài đặt → Ngôn ngữ.

*Google Maps turn-by-turn directions on the Xiaomi Smart Band 10. WristNav (formerly BandNav) works through Mi Fitness since 0.8.7, or connects to the band directly; Gadgetbridge is optional. The app speaks 30 languages and follows the phone's language.*

🌐 Trang giới thiệu: **https://minhngoc2512.github.io/bandnav/** · 💬 Nhóm Telegram: **[t.me/miband_navigator](https://t.me/miband_navigator)** · ☕ [Ủng hộ tác giả](#ủng-hộ--buy-me-a-coffee)

📱 **iPhone (thử nghiệm): [tham gia trên TestFlight](https://testflight.apple.com/join/y1mHRAYb)**, xem [lưu ý và cách cài](#iphone-thử-nghiệm). *iPhone beta: [join on TestFlight](https://testflight.apple.com/join/y1mHRAYb).*

## Tính năng

- Màn hình dẫn đường cập nhật liên tục trên thiết bị (không phải thông báo bật lên mỗi lần đổi chỉ dẫn).
- Rung 1/2/3 nhịp khi còn 200/100/50 m tới chỗ rẽ (chỉnh được), nhịp ngắn hoặc dài.
- Tuỳ chỉnh cỡ mũi tên và chữ, màu nhấn, ẩn/hiện từng dòng, giữ màn hình sáng; hình xem trước đứng yên khi chỉnh.
- **Bản đồ trong app** (từ bản 0.8.0): tìm nơi đến, chọn một trong tối đa 3 cung đường cho xe máy hoặc ô tô rồi đi, không cần Google Maps.
  Thiết bị hiện mũi tên, hoặc thêm ảnh bản đồ gần chỗ rẽ. App không có dữ liệu kẹt xe.
- Tự mở khi bắt đầu chỉ đường, tự đóng khi tắt.
- Tự kết nối lại khi thiết bị ra khỏi tầm rồi quay về.
- **Hai cách kết nối**: qua Mi Fitness (Mi Fitness vẫn chạy bình thường) hoặc trực tiếp.
- Chế độ Trực tiếp có thêm: gửi thông báo của những app bạn chọn lên thiết bị, xem pin, số bước, kcal và nhịp tim trực tiếp
  (hai phần thông báo và số đo mặc định tắt; số đo không được lưu).
- Thiết lập chia thành từng việc, tự làm hộ phần lớn các bước.

<p>
<img src="assets/app-home.png" width="200" alt="Tab Chỉ đường">
<img src="assets/app-map.png" width="200" alt="Chọn cung đường trên bản đồ trong app">
<img src="assets/app-ride.png" width="200" alt="Đang chỉ đường bằng bản đồ trong app">
<img src="assets/app-screen.png" width="200" alt="Tuỳ chỉnh màn hình trên thiết bị">
<img src="assets/app-buzz.png" width="200" alt="Rung khi rẽ">
<img src="assets/app-device.png" width="200" alt="Thiết bị và cách kết nối">
</p>

*Ảnh minh hoạ, số liệu là ví dụ. Bản đồ: OpenFreeMap © OpenMapTiles, dữ liệu từ [OpenStreetMap](https://www.openstreetmap.org/copyright).*

## Cài đặt

**Cần:** điện thoại Android 8 trở lên, Google Maps, và Xiaomi Smart Band 10 đã ghép với Mi Fitness trên chính điện thoại này
(để lấy auth key).

1. Tải **WristNav** ở trang [Releases](https://github.com/minhngoc2512/bandnav/releases) (`WristNav-x.y.z.apk`) và cài.
   Không cần tắt Play Protect: Chrome báo "Tệp có thể gây hại" → **Vẫn tải xuống**; Play Protect báo "Nên quét ứng dụng"
   → **Chi tiết khác → Cài đặt mà không quét** (hoặc Quét ứng dụng).
2. Mở WristNav và làm lần lượt từng việc. Máy có Mi Fitness thì app chọn sẵn cách [đi qua Mi Fitness](#đi-qua-mi-fitness).
   Các việc dưới đây là của cách **kết nối trực tiếp**:
   1. **Chọn thiết bị** trong danh sách đã ghép đôi Bluetooth.
   2. **Lấy khoá xác thực** (auth key), một trong ba cách:
      - **Để WristNav tự tìm**: cần [thiết lập tự động](#thiết-lập-tự-động-không-cần-shizuku). Nên dùng trên máy Xiaomi.
      - **Lấy từ file log Mi Fitness**: không cần gỡ lỗi hay máy tính, xem [bên dưới](#lấy-khoá-từ-file-log-mi-fitness).
      - **Tôi đã có khoá**: dán 32 ký tự.
   3. **Kết nối và cài app lên thiết bị**: [tắt hẳn Mi Fitness](#tắt-hẳn-mi-fitness), kể cả chạy nền, vì nó giữ kết nối của thiết bị, rồi WristNav tự kết nối và cài app
      "Chỉ đường" lên thiết bị. Trên **máy Xiaomi, Redmi, POCO** còn **bắt buộc** gỡ dịch vụ
      [Xiaomi Interconnectivity](#máy-xiaomi-redmi-poco-gỡ-xiaomi-interconnectivity) (cần bật gỡ lỗi một lần).
      Máy hãng khác không có dịch vụ này nên không cần bật gỡ lỗi (chưa thử trên máy thật, mong bạn báo kết quả).
   4. **Cho phép chạy nền**: đọc thông báo, Tự khởi chạy (máy Xiaomi), không giới hạn pin.
3. Bắt đầu chỉ đường trong Google Maps, thiết bị tự hiện màn hình dẫn đường.

Khoá xác thực được mã hoá, chỉ lưu trên điện thoại và xoá được trong mục **Thiết bị → Khoá xác thực**. Đừng gửi khoá cho ai.

Trên Xiaomi, HyperOS tắt **Tự khởi chạy** mỗi lần cập nhật app: mở WristNav một lần sau khi cập nhật. Nếu đã ghép đôi thiết lập
tự động, WristNav tự bật lại; nếu không, bấm nút ở bước Tự khởi chạy.

### Đi qua Mi Fitness

Từ bản 0.8.7. Mi Fitness vẫn giữ kết nối và lo thông báo, dữ liệu vận động; WristNav chỉ gửi thêm chỉ đường. Đã thử trên Band 10.

1. **Chọn thiết bị**.
2. **Lấy khoá** từ [file log Mi Fitness](#lấy-khoá-từ-file-log-mi-fitness): file này có cả số của thiết bị mà WristNav cần, khoá gõ tay thì không có.
3. **Cài app lên thiết bị**: trong Thông tin ứng dụng của Mi Fitness → Quyền, không cho phép **Thiết bị ở gần**, quay lại WristNav bấm
   **Kết nối** rồi cài app. Máy Xiaomi, Redmi, POCO còn phải tắt [Xiaomi Interconnectivity](#máy-xiaomi-redmi-poco-gỡ-xiaomi-interconnectivity) trong lúc này.
4. **Trả thiết bị cho Mi Fitness**: cho phép lại **Thiết bị ở gần**, **Buộc dừng** Mi Fitness một lần, mở lại, chờ thiết bị kết nối rồi bấm **Kiểm tra**.
5. **Cho phép chạy nền**.

Tắt thông báo của Google Maps trong Mi Fitness, nếu không thiết bị rung hai lần mỗi chỗ rẽ.
Đang kết nối trực tiếp muốn đổi sang: **Thiết bị → Cách kết nối → Qua Mi Fitness**.

### Lấy khoá từ file log Mi Fitness

Đã thử với Mi Fitness 3.60.0i; bản khác có thể khác.

1. Mở Mi Fitness → **Hồ sơ → Giới thiệu ứng dụng này**, chạm vào logo 10 lần, bấm **OK**. Một file zip được lưu trong
   `Download/wearablelog`.
2. Trong WristNav, ở việc **Lấy khoá xác thực**, chọn **Lấy từ file log Mi Fitness → Chọn file** và chọn file zip mới nhất.
3. WristNav báo tìm thấy khoá → **Lưu và kết nối**.
4. **Xoá file zip**, vì trong đó có khoá. Không gửi file này cho ai. WristNav chỉ đọc file trên máy, không gửi đi.

### Tắt hẳn Mi Fitness

Chỉ cần khi **kết nối trực tiếp**. Làm **sau khi đã lấy khoá xác thực**. Chỉ vuốt tắt app là chưa đủ: Mi Fitness tự chạy lại và giữ thiết bị.

- **Đã bật thiết lập tự động**: bấm **Tắt** ở bước *Tắt Mi Fitness* trong WristNav. Không mất dữ liệu, bật lại được ở chính bước đó.
  Từ bản 0.7.2, ai đã làm tay trước đó vẫn bấm được **Tắt hẳn Mi Fitness** ở bước này.
- **Làm tay**: Cài đặt → Ứng dụng → Mi Fitness → **Buộc dừng**, tắt **Tự khởi chạy**, và trong phần Quyền không cho phép
  **Thiết bị ở gần** (nếu máy có các mục này). Vẫn không kết nối được thì gỡ Mi Fitness; gỡ sẽ xoá luôn log chứa khoá.

### Máy Xiaomi, Redmi, POCO: gỡ Xiaomi Interconnectivity

Bắt buộc khi kết nối thẳng. Máy có sẵn dịch vụ Xiaomi Interconnectivity (`mi_connect_service`); nó giành kênh kết nối nên WristNav
vừa nối được đã bị ngắt. Máy hãng khác không có dịch vụ này.

1. Ghép đôi [thiết lập tự động](#thiết-lập-tự-động-không-cần-shizuku), nhớ bật **Gỡ lỗi USB (Cài đặt bảo mật)**.
2. Trong WristNav, ở bước **Tắt Xiaomi Interconnectivity**, bấm **Gỡ… → Gỡ**. Xong có thể tắt gỡ lỗi.

Cần biết:
- **Buộc dừng** trong Cài đặt không đủ, dịch vụ sẽ tự chạy lại.
- Gỡ xong sẽ mất các tính năng liên kết của Xiaomi: Mi Share, chia sẻ điện thoại với máy tính/máy tính bảng, một số kiểu truyền
  màn hình. Khôi phục được trong WristNav.
- Cập nhật HyperOS có thể đưa dịch vụ trở lại. Nếu WristNav báo *Xiaomi Interconnectivity đang bật* thì gỡ lại lần nữa.

### Đang dùng WristNav với Gadgetbridge

Cập nhật lên 0.7.0 thì mọi thứ vẫn chạy qua Gadgetbridge như trước, không phải thiết lập lại.

Muốn chuyển sang kết nối trực tiếp:
1. Trong Gadgetbridge: ngắt thiết bị và tắt tự động kết nối lại (hoặc gỡ Gadgetbridge sau khi đã xuất dữ liệu). Chỉ một app giữ
   được thiết bị mỗi lúc.
2. Trong WristNav: **Thiết bị → Cách kết nối với thiết bị → Trực tiếp**, rồi làm các việc còn thiếu.
   Vẫn giữ Mi Fitness ở trạng thái tắt.

Chuyển lại bất cứ lúc nào, cũng ở mục đó. Khi kết nối trực tiếp, Gadgetbridge không đồng bộ được dữ liệu vận động và giấc ngủ;
WristNav chưa có phần lịch sử sức khoẻ.

Chế độ Gadgetbridge cần [bản Gadgetbridge đã vá](https://github.com/minhngoc2512/bandnav/releases/tag/gb-2026.11.1-bandnav)
(WristNav tự tải), bật *Allow messages to watch apps* và *Bluetooth Intent API* trong đó.

### Thiết lập tự động (không cần Shizuku)

Ghép đôi một lần để WristNav tự làm hộ các bước thiết lập. Cần **Android 11 trở lên** và kết nối Wi-Fi (không cần Internet).

**Ghép đôi (làm một lần):**

1. Bật **Tuỳ chọn nhà phát triển**: Cài đặt → Giới thiệu điện thoại → chạm 7 lần vào phiên bản HĐH (Xiaomi: "Phiên bản HyperOS").
   Trên Xiaomi bật thêm **Gỡ lỗi USB (Cài đặt bảo mật)** trong Tuỳ chọn nhà phát triển (cần SIM và tài khoản Mi), thiếu
   mục này thì không cấp quyền được.
2. Trong WristNav, ở việc **Lấy khoá xác thực** chọn **Để WristNav tự tìm** → bấm **Ghép đôi**. WristNav hiện thông báo "Ghép đôi WristNav" và mở
   Tuỳ chọn nhà phát triển (Android 13+ sẽ hỏi quyền hiện thông báo: cho phép rồi bấm Ghép đôi lần nữa).
3. Bật **Gỡ lỗi không dây** (trên Xiaomi tên là **Gỡ lỗi qua Wi-Fi**), bấm vào tên mục đó, chọn
   **Ghép nối thiết bị bằng mã ghép nối**. Hộp thoại hiện mã 6 số.
4. Giữ nguyên hộp thoại, kéo thanh thông báo xuống, ở thông báo của WristNav bấm **Nhập mã**, gõ mã rồi bấm gửi.
   (Hộp thoại sẽ đóng nếu rời khỏi màn hình Cài đặt, nên phải nhập mã qua thông báo.)
5. Thông báo đổi thành "Đã ghép đôi WristNav"; trong danh sách thiết bị đã ghép nối có `WristNav@<tên máy>`.
   Quay lại WristNav và làm tiếp: giờ app tự tìm khoá, tắt Mi Fitness và cấp quyền được.

**Sau khi ghép đôi:** có thể tắt Gỡ lỗi USB và Gỡ lỗi không dây (nhiều app ngân hàng không chạy khi đang bật gỡ lỗi),
nhưng giữ **Tuỳ chọn nhà phát triển** bật. Nút **Huỷ ghép đôi** gỡ ghép đôi bất cứ lúc nào.

**Android 8–10:** dùng [Shizuku](https://shizuku.rikka.app/), bấm "Hoặc dùng Shizuku" dưới phần hướng dẫn ghép đôi để xem cách bật.

### Khắc phục sự cố

- **"Chưa nối được với thiết bị"** hoặc kết nối rồi đứt liên tục: app khác đang giữ thiết bị. Trên máy Xiaomi thường là Xiaomi
  Interconnectivity (`mi_connect_service`): làm bước gỡ nó trong WristNav. Ngoài ra là Gadgetbridge (ngắt thiết bị, tắt tự kết
  nối lại) hoặc Mi Fitness (tắt hoặc gỡ, sau khi đã lấy khoá). Thiết bị ở quá xa cũng báo giống vậy.
- **"Sai khoá xác thực"**: ghép lại thiết bị với Mi Fitness sẽ tạo khoá mới. Lấy khoá mới trong **Thiết bị → Khoá xác thực**.
- **Gadgetbridge treo ở "Connecting"** (chế độ Gadgetbridge): Mi Fitness hoặc Xiaomi Interconnectivity đang giữ thiết bị.
- **Ghép đôi báo "Mã sai hoặc hộp thoại đã đóng"**: mở lại *Ghép nối thiết bị bằng mã ghép nối* (mỗi lần mở là mã mới) và
  nhập mã qua thông báo khi hộp thoại vẫn đang hiện. Báo "không thấy hộp thoại ghép nối": hộp thoại mã ghép nối phải đang
  mở, và máy phải đang kết nối Wi-Fi.
- **Thiết lập tự động báo "Cần kết nối Wi-Fi" / "Gỡ lỗi không dây đang tắt"**: kết nối Wi-Fi; kiểm tra Tuỳ chọn nhà phát
  triển còn bật (tắt nó thì Android tắt luôn Gỡ lỗi không dây).
- **Android không cho bật quyền đọc thông báo** (app cài từ file): Cài đặt → Ứng dụng → WristNav → ⋮ → Cho phép cài đặt bị hạn chế.
- **Không hiện gì khi chỉ đường**: phải nhấn **Bắt đầu** trong Google Maps, và thanh thông báo của điện thoại phải có thông báo
  chỉ đường của Maps. Bản 0.7.0 trở về trước không đọc được khi Maps bật *Cập nhật trực tiếp* (Live Updates): hãy cập nhật lên 0.7.1.
  Vẫn chưa được thì bấm **Hiện thử trên thiết bị** ở mục Chỉ đường. Trên máy Xiaomi kiểm tra **Tự khởi chạy** của
  WristNav. Ở chế độ Gadgetbridge kiểm tra thêm *Allow messages to watch apps* và Gadgetbridge là bản đã vá.
- **Báo lỗi**: gửi kèm **Thiết bị → Nhật ký kỹ thuật** (không chứa khoá, địa chỉ hay nội dung thông báo).

## iPhone (thử nghiệm)

**[Tham gia trên TestFlight](https://testflight.apple.com/join/y1mHRAYb)**. Cần iOS 16 trở lên và **Xiaomi Smart Band 10**; chưa hỗ trợ Band 9 và 9 Pro.

Khác với bản Android:
- Dẫn đường bằng **bản đồ trong app**. iOS không cho app khác đọc chỉ dẫn của Google Maps, nên không hiện được chỉ đường của Google Maps.
- Mới có tiếng Việt và tiếng Anh.

Cách cài:
1. Cài app [TestFlight](https://apps.apple.com/app/testflight/id899247664) của Apple, mở link ở trên, bấm **Chấp nhận** rồi **Cài đặt**.
2. Thiết bị phải đã ghép với Mi Fitness trên iPhone này. Vuốt tắt hẳn Mi Fitness, rồi **tắt Bluetooth** trong phần cài đặt của Mi Fitness ở app Cài đặt.
3. Mở WristNav, chọn thiết bị, rồi chọn thư mục **Trên iPhone → Mi Fitness** để đọc khoá. WristNav tự kết nối và cài app lên thiết bị.
4. Bấm **Xem thử trên thiết bị**. Khi thiết bị hiện chỉ đường, **bật lại Bluetooth** cho Mi Fitness.

Báo lỗi trong app: **Cài đặt → Gửi góp ý**.

*The iPhone beta needs iOS 16+ and a Smart Band 10 (Band 9 and 9 Pro are not supported yet). It navigates with the in-app map: iOS does not let apps read
Google Maps' directions. Before setting up, close Mi Fitness and turn off its Bluetooth permission; turn it back on once the band shows directions.*

## Thống kê sử dụng

Từ bản 0.6.0, app gửi thống kê sử dụng ẩn danh qua Firebase Analytics (Google): số lượt mở app, số lần chỉ đường và
thời lượng, phiên bản app, cách kết nối, bước thiết lập đã xong, dòng máy, quốc gia. Không gửi lộ trình, vị trí chính xác, auth key,
nội dung thông báo, số bước, nhịp tim hay ID quảng cáo.
Tắt được trong **Cài đặt** (biểu tượng ở góc tab Chỉ đường) → **Quyền riêng tư** → *Gửi thống kê sử dụng ẩn danh*.

## Vị trí và bản đồ trong app

Bản đồ trong app (từ bản 0.8.0) cần quyền vị trí. Khi bạn dùng nó, WristNav gửi vùng bản đồ đang xem tới OpenFreeMap, từ khoá tìm
kiếm kèm vị trí làm tròn khoảng 1 km tới Photon (komoot), điểm đi, điểm đến và loại xe tới Valhalla (FOSSGIS). Đây là các máy chủ công cộng dùng dữ liệu
OpenStreetMap. Không gửi tài khoản của bạn. Nơi gần đây chỉ lưu trên máy và xoá được. Nếu chỉ dùng Google Maps thì app không cần quyền vị trí.

*The in-app map (since 0.8.0) needs the location permission. While you use it, WristNav sends the map area to OpenFreeMap, search words with your
position rounded to about 1 km to Photon (komoot), and start, destination and vehicle to Valhalla (FOSSGIS). These are public servers using OpenStreetMap data.
Recent places stay on the phone. With Google Maps only, no location permission is needed.*

## Hỏi đáp, báo lỗi

Tham gia nhóm Telegram **[https://t.me/miband_navigator](https://t.me/miband_navigator)** để hỏi cách cài, báo lỗi, góp ý tính năng, hoặc mở
[Issues](https://github.com/minhngoc2512/bandnav/issues) trên GitHub.

*Questions and bug reports: join the Telegram group https://t.me/miband_navigator or open a GitHub issue.*

## Ủng hộ / Buy me a coffee

WristNav miễn phí và không có quảng cáo. Nếu app giúp ích cho bạn, có thể mời tác giả một ly cà phê: quét mã bằng MoMo
hoặc app ngân hàng bất kỳ (VietQR / Napas 247). Cảm ơn bạn! ☕

*WristNav is free and ad-free. If it helps you, you can buy the author a coffee: scan with MoMo or any Vietnamese banking
app (VietQR / Napas 247).*

<img src="assets/donate-momo.png" width="260" alt="Mã QR MoMo / VietQR ủng hộ tác giả">

## Giấy phép

**WristNav** (tới bản 0.8.5 tên là BandNav) và app "Chỉ đường" trên thiết bị: phần mềm miễn phí, © 2026 Minh Ngoc. Được tự do tải, cài và dùng; không được bán
lại. (Các bản đến 0.5.2 được phát hành theo AGPL-3.0.)

**Gadgetbridge đã vá** (`Gadgetbridge-*-bandnav.apk`): Gadgetbridge © các tác giả Gadgetbridge, giấy phép
[AGPL-3.0](gb-patch/LICENSE). Mã nguồn: [Gadgetbridge gốc](https://codeberg.org/Freeyourgadget/Gadgetbridge) +
[bản vá](gb-patch), cách dựng lại trong [`gb-patch/README.md`](gb-patch/README.md). Đây là bản không chính thức, không
được dự án Gadgetbridge hỗ trợ.

WristNav không liên kết với Xiaomi, Google hay dự án Gadgetbridge.
