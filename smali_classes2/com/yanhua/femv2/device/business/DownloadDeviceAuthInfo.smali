.class public Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo;
.super Ljava/lang/Object;
.source "DownloadDeviceAuthInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$DownloadDeviceAuthInfoListener;
    }
.end annotation


# static fields
.field public static final CODE_ERROR:I = -0x1

.field public static final CODE_OTHER:I = 0x1

.field public static final CODE_SUCCESS:I = 0x0

.field private static TAG:Ljava/lang/String; = "DownloadDeviceAuthInfo"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 32
    sget-object v0, Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(ILjava/lang/String;Ljava/util/List;Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$DownloadDeviceAuthInfoListener;)V
    .locals 0

    .line 32
    invoke-static {p0, p1, p2, p3}, Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo;->callback(ILjava/lang/String;Ljava/util/List;Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$DownloadDeviceAuthInfoListener;)V

    return-void
.end method

.method private static declared-synchronized callback(ILjava/lang/String;Ljava/util/List;Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$DownloadDeviceAuthInfoListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;",
            ">;",
            "Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$DownloadDeviceAuthInfoListener;",
            ")V"
        }
    .end annotation

    const-class v0, Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo;

    monitor-enter v0

    if-eqz p3, :cond_0

    .line 116
    :try_start_0
    invoke-interface {p3, p0, p1, p2}, Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$DownloadDeviceAuthInfoListener;->downloadDeviceAuthInfoResult(ILjava/lang/String;Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    .line 117
    :cond_0
    :goto_0
    monitor-exit v0

    return-void
.end method

.method public static declared-synchronized getAutoInfoListAsync(Ljava/lang/String;Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$DownloadDeviceAuthInfoListener;)V
    .locals 7

    const-class v0, Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo;

    monitor-enter v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-nez p0, :cond_0

    :try_start_0
    const-string p0, "Device info invalidate"

    .line 42
    invoke-static {v2, p0, v1, p1}, Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo;->callback(ILjava/lang/String;Ljava/util/List;Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$DownloadDeviceAuthInfoListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 43
    monitor-exit v0

    return-void

    .line 46
    :cond_0
    :try_start_1
    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getCCDP2server()Ljava/lang/String;

    move-result-object v3

    .line 47
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    const-string v5, "DataType"

    const-string v6, "0"

    .line 48
    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v5, "ServerType"

    const-string v6, "10"

    .line 49
    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    invoke-static {p0}, Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo;->getJSONObjectArgs(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-nez p0, :cond_1

    const-string p0, "Prepare args for server failed"

    .line 53
    invoke-static {v2, p0, v1, p1}, Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo;->callback(ILjava/lang/String;Ljava/util/List;Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$DownloadDeviceAuthInfoListener;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 54
    monitor-exit v0

    return-void

    :cond_1
    :try_start_2
    const-string v1, "DataPack"

    .line 56
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    const/4 v2, 0x0

    invoke-static {p0, v2}, Lcom/loopj/android/http/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v4, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    new-instance p0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {p0, v4}, Lcom/loopj/android/http/RequestParams;-><init>(Ljava/util/Map;)V

    .line 58
    new-instance v1, Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$1;

    invoke-direct {v1, p1}, Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$1;-><init>(Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$DownloadDeviceAuthInfoListener;)V

    invoke-static {v3, p0, v1}, Lcom/yanhua/femv2/net/http/HTTPClient;->post(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 102
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized getAutoInfoListSyn(Ljava/lang/String;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/util/Dictionary<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    const-class p0, Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo;

    monitor-enter p0

    .line 38
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private static declared-synchronized getJSONObjectArgs(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 3

    const-class v0, Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo;

    monitor-enter v0

    .line 104
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    const-string v2, "deviceId"

    .line 106
    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 111
    monitor-exit v0

    return-object v1

    :catch_0
    move-exception p0

    .line 108
    :try_start_2
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 p0, 0x0

    .line 109
    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method
