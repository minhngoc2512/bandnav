.class public final Lnodomain/freeyourgadget/gadgetbridge/service/devices/xiaomi/services/XiaomiRpkService$BandnavFallback;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

# BandNav patch: delayed XiaomiRpkService.bandnavFallback(appId)

.field public final service:Lnodomain/freeyourgadget/gadgetbridge/service/devices/xiaomi/services/XiaomiRpkService;
.field public final appId:Ljava/lang/String;

.method public constructor <init>(Lnodomain/freeyourgadget/gadgetbridge/service/devices/xiaomi/services/XiaomiRpkService;Ljava/lang/String;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lnodomain/freeyourgadget/gadgetbridge/service/devices/xiaomi/services/XiaomiRpkService$BandnavFallback;->service:Lnodomain/freeyourgadget/gadgetbridge/service/devices/xiaomi/services/XiaomiRpkService;
    iput-object p2, p0, Lnodomain/freeyourgadget/gadgetbridge/service/devices/xiaomi/services/XiaomiRpkService$BandnavFallback;->appId:Ljava/lang/String;
    return-void
.end method

.method public final run()V
    .locals 2
    iget-object v0, p0, Lnodomain/freeyourgadget/gadgetbridge/service/devices/xiaomi/services/XiaomiRpkService$BandnavFallback;->service:Lnodomain/freeyourgadget/gadgetbridge/service/devices/xiaomi/services/XiaomiRpkService;
    iget-object v1, p0, Lnodomain/freeyourgadget/gadgetbridge/service/devices/xiaomi/services/XiaomiRpkService$BandnavFallback;->appId:Ljava/lang/String;
    invoke-virtual {v0, v1}, Lnodomain/freeyourgadget/gadgetbridge/service/devices/xiaomi/services/XiaomiRpkService;->bandnavFallback(Ljava/lang/String;)V
    return-void
.end method
