.class Lio/rong/imkit/plugin/location/LocationManager$LoopThread;
.super Ljava/lang/Thread;
.source "LocationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/plugin/location/LocationManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LoopThread"
.end annotation


# instance fields
.field private mLooping:Z

.field private mMilSec:I

.field final synthetic this$0:Lio/rong/imkit/plugin/location/LocationManager;


# direct methods
.method public constructor <init>(Lio/rong/imkit/plugin/location/LocationManager;I)V
    .locals 0

    .line 259
    iput-object p1, p0, Lio/rong/imkit/plugin/location/LocationManager$LoopThread;->this$0:Lio/rong/imkit/plugin/location/LocationManager;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    mul-int/lit16 p2, p2, 0x3e8

    .line 260
    iput p2, p0, Lio/rong/imkit/plugin/location/LocationManager$LoopThread;->mMilSec:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    const/4 v0, 0x1

    .line 269
    iput-boolean v0, p0, Lio/rong/imkit/plugin/location/LocationManager$LoopThread;->mLooping:Z

    .line 270
    :goto_0
    iget-boolean v1, p0, Lio/rong/imkit/plugin/location/LocationManager$LoopThread;->mLooping:Z

    if-eqz v1, :cond_3

    .line 271
    iget-object v1, p0, Lio/rong/imkit/plugin/location/LocationManager$LoopThread;->this$0:Lio/rong/imkit/plugin/location/LocationManager;

    invoke-static {v1}, Lio/rong/imkit/plugin/location/LocationManager;->access$900(Lio/rong/imkit/plugin/location/LocationManager;)Lcom/amap/api/netlocation/AMapNetworkLocationClient;

    move-result-object v1

    if-nez v1, :cond_0

    .line 272
    iget-object v1, p0, Lio/rong/imkit/plugin/location/LocationManager$LoopThread;->this$0:Lio/rong/imkit/plugin/location/LocationManager;

    new-instance v2, Lcom/amap/api/netlocation/AMapNetworkLocationClient;

    invoke-static {v1}, Lio/rong/imkit/plugin/location/LocationManager;->access$1000(Lio/rong/imkit/plugin/location/LocationManager;)Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/amap/api/netlocation/AMapNetworkLocationClient;-><init>(Landroid/content/Context;)V

    invoke-static {v1, v2}, Lio/rong/imkit/plugin/location/LocationManager;->access$902(Lio/rong/imkit/plugin/location/LocationManager;Lcom/amap/api/netlocation/AMapNetworkLocationClient;)Lcom/amap/api/netlocation/AMapNetworkLocationClient;

    .line 273
    iget-object v1, p0, Lio/rong/imkit/plugin/location/LocationManager$LoopThread;->this$0:Lio/rong/imkit/plugin/location/LocationManager;

    invoke-static {v1}, Lio/rong/imkit/plugin/location/LocationManager;->access$900(Lio/rong/imkit/plugin/location/LocationManager;)Lcom/amap/api/netlocation/AMapNetworkLocationClient;

    move-result-object v1

    const-string v2, "8bc77f14ab831d62baaf2ed17fb798a4"

    invoke-virtual {v1, v2}, Lcom/amap/api/netlocation/AMapNetworkLocationClient;->setApiKey(Ljava/lang/String;)V

    .line 275
    :cond_0
    iget-object v1, p0, Lio/rong/imkit/plugin/location/LocationManager$LoopThread;->this$0:Lio/rong/imkit/plugin/location/LocationManager;

    invoke-static {v1}, Lio/rong/imkit/plugin/location/LocationManager;->access$900(Lio/rong/imkit/plugin/location/LocationManager;)Lcom/amap/api/netlocation/AMapNetworkLocationClient;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/netlocation/AMapNetworkLocationClient;->getNetworkLocation()Ljava/lang/String;

    move-result-object v1

    .line 276
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "LoopThread location: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "LocationManager"

    invoke-static {v3, v2}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 277
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 278
    iget-object v2, p0, Lio/rong/imkit/plugin/location/LocationManager$LoopThread;->this$0:Lio/rong/imkit/plugin/location/LocationManager;

    invoke-static {v2}, Lio/rong/imkit/plugin/location/LocationManager;->access$1100(Lio/rong/imkit/plugin/location/LocationManager;)Lio/rong/imkit/plugin/location/AMapLocationParser;

    move-result-object v2

    invoke-virtual {v2, v1}, Lio/rong/imkit/plugin/location/AMapLocationParser;->parserApsJsonResp(Ljava/lang/String;)Lio/rong/imkit/plugin/location/AMapLocationInfo;

    move-result-object v1

    .line 280
    invoke-virtual {v1}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->getCoord()I

    move-result v2

    if-ne v2, v0, :cond_1

    .line 281
    sget-object v2, Lio/rong/imlib/location/RealTimeLocationType;->GCJ02:Lio/rong/imlib/location/RealTimeLocationType;

    goto :goto_1

    .line 283
    :cond_1
    sget-object v2, Lio/rong/imlib/location/RealTimeLocationType;->WGS84:Lio/rong/imlib/location/RealTimeLocationType;

    :goto_1
    move-object v10, v2

    .line 285
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v3

    iget-object v2, p0, Lio/rong/imkit/plugin/location/LocationManager$LoopThread;->this$0:Lio/rong/imkit/plugin/location/LocationManager;

    invoke-static {v2}, Lio/rong/imkit/plugin/location/LocationManager;->access$1200(Lio/rong/imkit/plugin/location/LocationManager;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v4

    iget-object v2, p0, Lio/rong/imkit/plugin/location/LocationManager$LoopThread;->this$0:Lio/rong/imkit/plugin/location/LocationManager;

    invoke-static {v2}, Lio/rong/imkit/plugin/location/LocationManager;->access$1300(Lio/rong/imkit/plugin/location/LocationManager;)Ljava/lang/String;

    move-result-object v5

    .line 286
    invoke-virtual {v1}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->getLat()D

    move-result-wide v6

    invoke-virtual {v1}, Lio/rong/imkit/plugin/location/AMapLocationInfo;->getLng()D

    move-result-wide v8

    .line 285
    invoke-virtual/range {v3 .. v10}, Lio/rong/imlib/RongIMClient;->updateRealTimeLocationStatus(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;DDLio/rong/imlib/location/RealTimeLocationType;)V

    .line 287
    iget-object v2, p0, Lio/rong/imkit/plugin/location/LocationManager$LoopThread;->this$0:Lio/rong/imkit/plugin/location/LocationManager;

    invoke-static {v2, v1}, Lio/rong/imkit/plugin/location/LocationManager;->access$1402(Lio/rong/imkit/plugin/location/LocationManager;Lio/rong/imkit/plugin/location/AMapLocationInfo;)Lio/rong/imkit/plugin/location/AMapLocationInfo;

    .line 290
    :cond_2
    :try_start_0
    iget v1, p0, Lio/rong/imkit/plugin/location/LocationManager$LoopThread;->mMilSec:I

    int-to-long v1, v1

    invoke-static {v1, v2}, Lio/rong/imkit/plugin/location/LocationManager$LoopThread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception v1

    .line 292
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto/16 :goto_0

    :cond_3
    return-void
.end method

.method public stopLooping()V
    .locals 1

    const/4 v0, 0x0

    .line 264
    iput-boolean v0, p0, Lio/rong/imkit/plugin/location/LocationManager$LoopThread;->mLooping:Z

    return-void
.end method
