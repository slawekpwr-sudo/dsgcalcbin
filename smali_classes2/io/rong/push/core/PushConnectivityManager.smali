.class public Lio/rong/push/core/PushConnectivityManager;
.super Lio/rong/push/common/stateMachine/StateMachine;
.source "PushConnectivityManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/push/core/PushConnectivityManager$ConnectedState;,
        Lio/rong/push/core/PushConnectivityManager$PingState;,
        Lio/rong/push/core/PushConnectivityManager$ConnectingState;,
        Lio/rong/push/core/PushConnectivityManager$DisconnectedState;,
        Lio/rong/push/core/PushConnectivityManager$Singleton;,
        Lio/rong/push/core/PushConnectivityManager$NetworkType;
    }
.end annotation


# static fields
.field private static final EVENT_CONNECT:I = 0x1

.field private static final EVENT_CONNECTED:I = 0x2

.field private static final EVENT_DISCONNECT:I = 0x3

.field private static final EVENT_DISCONNECTED:I = 0x4

.field private static final EVENT_HEART_BEAT:I = 0x5

.field private static final EVENT_PING_FAILURE:I = 0x6

.field private static final EVENT_PING_SUCCESS:I = 0x7

.field private static final EVENT_REGET_NAVI:I = 0xa

.field private static final EVENT_SEND_REGISTRATION_INFO:I = 0x9

.field private static final EVENT_USER_OPERATION:I = 0x8

.field private static final IP_EXPIRE_TIME:J = 0x6ddd00L

.field private static final TAG:Ljava/lang/String; = "PushConnectivityManager"


# instance fields
.field private ALARM_PING_REQUEST_CODE:I

.field private ALARM_REQUEST_CODE:I

.field private appKey:Ljava/lang/String;

.field private connectedState:Lio/rong/push/core/PushConnectivityManager$ConnectedState;

.field private connectingState:Lio/rong/push/core/PushConnectivityManager$ConnectingState;

.field private deviceId:Ljava/lang/String;

.field private disconnectedState:Lio/rong/push/core/PushConnectivityManager$DisconnectedState;

.field private enabledPushTypes:Ljava/lang/String;

.field private initialized:Z

.field private mContext:Landroid/content/Context;

.field private mNavigationRetryTimes:I

.field private mReconnectTimes:I

.field private networkType:Lio/rong/push/core/PushConnectivityManager$NetworkType;

.field pingState:Lio/rong/push/core/PushConnectivityManager$PingState;

.field private pushClient:Lio/rong/push/core/PushClient;

.field private serverDomain:Ljava/lang/String;


# direct methods
.method protected constructor <init>()V
    .locals 2

    const-string v0, "PushConnectivityManager"

    .line 86
    invoke-direct {p0, v0}, Lio/rong/push/common/stateMachine/StateMachine;-><init>(Ljava/lang/String;)V

    .line 66
    sget-object v0, Lio/rong/push/core/PushConnectivityManager$NetworkType;->NONE:Lio/rong/push/core/PushConnectivityManager$NetworkType;

    iput-object v0, p0, Lio/rong/push/core/PushConnectivityManager;->networkType:Lio/rong/push/core/PushConnectivityManager$NetworkType;

    const/4 v0, 0x0

    .line 67
    iput-boolean v0, p0, Lio/rong/push/core/PushConnectivityManager;->initialized:Z

    const/16 v0, 0x65

    .line 68
    iput v0, p0, Lio/rong/push/core/PushConnectivityManager;->ALARM_REQUEST_CODE:I

    const/16 v0, 0x66

    .line 69
    iput v0, p0, Lio/rong/push/core/PushConnectivityManager;->ALARM_PING_REQUEST_CODE:I

    const/4 v0, 0x1

    .line 70
    iput v0, p0, Lio/rong/push/core/PushConnectivityManager;->mNavigationRetryTimes:I

    .line 71
    iput v0, p0, Lio/rong/push/core/PushConnectivityManager;->mReconnectTimes:I

    .line 228
    new-instance v0, Lio/rong/push/core/PushConnectivityManager$DisconnectedState;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lio/rong/push/core/PushConnectivityManager$DisconnectedState;-><init>(Lio/rong/push/core/PushConnectivityManager;Lio/rong/push/core/PushConnectivityManager$1;)V

    iput-object v0, p0, Lio/rong/push/core/PushConnectivityManager;->disconnectedState:Lio/rong/push/core/PushConnectivityManager$DisconnectedState;

    .line 325
    new-instance v0, Lio/rong/push/core/PushConnectivityManager$ConnectingState;

    invoke-direct {v0, p0, v1}, Lio/rong/push/core/PushConnectivityManager$ConnectingState;-><init>(Lio/rong/push/core/PushConnectivityManager;Lio/rong/push/core/PushConnectivityManager$1;)V

    iput-object v0, p0, Lio/rong/push/core/PushConnectivityManager;->connectingState:Lio/rong/push/core/PushConnectivityManager$ConnectingState;

    .line 359
    new-instance v0, Lio/rong/push/core/PushConnectivityManager$PingState;

    invoke-direct {v0, p0, v1}, Lio/rong/push/core/PushConnectivityManager$PingState;-><init>(Lio/rong/push/core/PushConnectivityManager;Lio/rong/push/core/PushConnectivityManager$1;)V

    iput-object v0, p0, Lio/rong/push/core/PushConnectivityManager;->pingState:Lio/rong/push/core/PushConnectivityManager$PingState;

    .line 415
    new-instance v0, Lio/rong/push/core/PushConnectivityManager$ConnectedState;

    invoke-direct {v0, p0, v1}, Lio/rong/push/core/PushConnectivityManager$ConnectedState;-><init>(Lio/rong/push/core/PushConnectivityManager;Lio/rong/push/core/PushConnectivityManager$1;)V

    iput-object v0, p0, Lio/rong/push/core/PushConnectivityManager;->connectedState:Lio/rong/push/core/PushConnectivityManager$ConnectedState;

    return-void
.end method

.method static synthetic access$100(Lio/rong/push/core/PushConnectivityManager;Landroid/os/Message;)V
    .locals 0

    .line 44
    invoke-virtual {p0, p1}, Lio/rong/push/core/PushConnectivityManager;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$1000(Lio/rong/push/core/PushConnectivityManager;)I
    .locals 0

    .line 44
    iget p0, p0, Lio/rong/push/core/PushConnectivityManager;->mReconnectTimes:I

    return p0
.end method

.method static synthetic access$1010(Lio/rong/push/core/PushConnectivityManager;)I
    .locals 2

    .line 44
    iget v0, p0, Lio/rong/push/core/PushConnectivityManager;->mReconnectTimes:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lio/rong/push/core/PushConnectivityManager;->mReconnectTimes:I

    return v0
.end method

.method static synthetic access$1200(Lio/rong/push/core/PushConnectivityManager;)Lio/rong/push/core/PushConnectivityManager$ConnectedState;
    .locals 0

    .line 44
    iget-object p0, p0, Lio/rong/push/core/PushConnectivityManager;->connectedState:Lio/rong/push/core/PushConnectivityManager$ConnectedState;

    return-object p0
.end method

.method static synthetic access$1300(Lio/rong/push/core/PushConnectivityManager;Lio/rong/push/common/stateMachine/IState;)V
    .locals 0

    .line 44
    invoke-virtual {p0, p1}, Lio/rong/push/core/PushConnectivityManager;->transitionTo(Lio/rong/push/common/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$1400(Lio/rong/push/core/PushConnectivityManager;Landroid/os/Message;)V
    .locals 0

    .line 44
    invoke-virtual {p0, p1}, Lio/rong/push/core/PushConnectivityManager;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$1500(Lio/rong/push/core/PushConnectivityManager;)Lio/rong/push/core/PushConnectivityManager$DisconnectedState;
    .locals 0

    .line 44
    iget-object p0, p0, Lio/rong/push/core/PushConnectivityManager;->disconnectedState:Lio/rong/push/core/PushConnectivityManager$DisconnectedState;

    return-object p0
.end method

.method static synthetic access$1600(Lio/rong/push/core/PushConnectivityManager;Lio/rong/push/common/stateMachine/IState;)V
    .locals 0

    .line 44
    invoke-virtual {p0, p1}, Lio/rong/push/core/PushConnectivityManager;->transitionTo(Lio/rong/push/common/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$1800(Lio/rong/push/core/PushConnectivityManager;Lio/rong/push/common/stateMachine/IState;)V
    .locals 0

    .line 44
    invoke-virtual {p0, p1}, Lio/rong/push/core/PushConnectivityManager;->transitionTo(Lio/rong/push/common/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$1900(Lio/rong/push/core/PushConnectivityManager;Lio/rong/push/common/stateMachine/IState;)V
    .locals 0

    .line 44
    invoke-virtual {p0, p1}, Lio/rong/push/core/PushConnectivityManager;->transitionTo(Lio/rong/push/common/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$200(Lio/rong/push/core/PushConnectivityManager;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lio/rong/push/core/PushConnectivityManager;->internalConnect()V

    return-void
.end method

.method static synthetic access$2000(Lio/rong/push/core/PushConnectivityManager;Lio/rong/push/common/stateMachine/IState;)V
    .locals 0

    .line 44
    invoke-virtual {p0, p1}, Lio/rong/push/core/PushConnectivityManager;->transitionTo(Lio/rong/push/common/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$2100(Lio/rong/push/core/PushConnectivityManager;Lio/rong/push/common/stateMachine/IState;)V
    .locals 0

    .line 44
    invoke-virtual {p0, p1}, Lio/rong/push/core/PushConnectivityManager;->transitionTo(Lio/rong/push/common/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$2200(Lio/rong/push/core/PushConnectivityManager;Lio/rong/push/common/stateMachine/IState;)V
    .locals 0

    .line 44
    invoke-virtual {p0, p1}, Lio/rong/push/core/PushConnectivityManager;->transitionTo(Lio/rong/push/common/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$2300(Lio/rong/push/core/PushConnectivityManager;Lio/rong/push/common/stateMachine/IState;)V
    .locals 0

    .line 44
    invoke-virtual {p0, p1}, Lio/rong/push/core/PushConnectivityManager;->transitionTo(Lio/rong/push/common/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$2400(Lio/rong/push/core/PushConnectivityManager;Landroid/os/Message;)V
    .locals 0

    .line 44
    invoke-virtual {p0, p1}, Lio/rong/push/core/PushConnectivityManager;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$2600(Lio/rong/push/core/PushConnectivityManager;Lio/rong/push/common/stateMachine/IState;)V
    .locals 0

    .line 44
    invoke-virtual {p0, p1}, Lio/rong/push/core/PushConnectivityManager;->transitionTo(Lio/rong/push/common/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$2700(Lio/rong/push/core/PushConnectivityManager;Lio/rong/push/common/stateMachine/IState;)V
    .locals 0

    .line 44
    invoke-virtual {p0, p1}, Lio/rong/push/core/PushConnectivityManager;->transitionTo(Lio/rong/push/common/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$2800(Lio/rong/push/core/PushConnectivityManager;Lio/rong/push/common/stateMachine/IState;)V
    .locals 0

    .line 44
    invoke-virtual {p0, p1}, Lio/rong/push/core/PushConnectivityManager;->transitionTo(Lio/rong/push/common/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$300(Lio/rong/push/core/PushConnectivityManager;)Lio/rong/push/core/PushConnectivityManager$ConnectingState;
    .locals 0

    .line 44
    iget-object p0, p0, Lio/rong/push/core/PushConnectivityManager;->connectingState:Lio/rong/push/core/PushConnectivityManager$ConnectingState;

    return-object p0
.end method

.method static synthetic access$400(Lio/rong/push/core/PushConnectivityManager;Lio/rong/push/common/stateMachine/IState;)V
    .locals 0

    .line 44
    invoke-virtual {p0, p1}, Lio/rong/push/core/PushConnectivityManager;->transitionTo(Lio/rong/push/common/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$500(Lio/rong/push/core/PushConnectivityManager;)Lio/rong/push/core/PushClient;
    .locals 0

    .line 44
    iget-object p0, p0, Lio/rong/push/core/PushConnectivityManager;->pushClient:Lio/rong/push/core/PushClient;

    return-object p0
.end method

.method static synthetic access$600(Lio/rong/push/core/PushConnectivityManager;)Ljava/lang/String;
    .locals 0

    .line 44
    iget-object p0, p0, Lio/rong/push/core/PushConnectivityManager;->enabledPushTypes:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$700(Lio/rong/push/core/PushConnectivityManager;)Landroid/content/Context;
    .locals 0

    .line 44
    iget-object p0, p0, Lio/rong/push/core/PushConnectivityManager;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$800(Lio/rong/push/core/PushConnectivityManager;)Ljava/lang/String;
    .locals 0

    .line 44
    iget-object p0, p0, Lio/rong/push/core/PushConnectivityManager;->appKey:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$900(Lio/rong/push/core/PushConnectivityManager;)Ljava/lang/String;
    .locals 0

    .line 44
    iget-object p0, p0, Lio/rong/push/core/PushConnectivityManager;->deviceId:Ljava/lang/String;

    return-object p0
.end method

.method public static getInstance()Lio/rong/push/core/PushConnectivityManager;
    .locals 1

    .line 82
    sget-object v0, Lio/rong/push/core/PushConnectivityManager$Singleton;->sInstance:Lio/rong/push/core/PushConnectivityManager;

    return-object v0
.end method

.method private getNavigationAddress()Ljava/lang/String;
    .locals 9

    .line 491
    iget-object v0, p0, Lio/rong/push/core/PushConnectivityManager;->mContext:Landroid/content/Context;

    const-string v1, "RongPush"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, ""

    const-string v2, "navigation_ip_value"

    .line 492
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "deviceId"

    .line 493
    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "navigation_time"

    const-wide/16 v4, -0x1

    .line 494
    invoke-interface {v0, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    .line 495
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 496
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getNavigationAddress. ip:"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v7, "PushConnectivityManager"

    invoke-static {v7, v0}, Lio/rong/push/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 497
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-wide/32 v7, 0x6ddd00

    add-long/2addr v3, v7

    cmp-long v0, v5, v3

    if-lez v0, :cond_1

    .line 498
    :cond_0
    invoke-direct {p0, v1}, Lio/rong/push/core/PushConnectivityManager;->getNavigationAddress(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_1
    return-object v2
.end method

.method private getNavigationAddress(Ljava/lang/String;)Ljava/lang/String;
    .locals 13

    const-string v0, "UTF-8"

    const-string v1, "PushConnectivityManager"

    const-string v2, ""

    const-wide/16 v3, 0x7d0

    const/16 v5, 0xa

    const/4 v6, 0x0

    const/4 v7, 0x1

    .line 510
    :try_start_0
    iget-object v8, p0, Lio/rong/push/core/PushConnectivityManager;->serverDomain:Ljava/lang/String;

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_0

    .line 511
    new-instance v8, Ljava/net/URL;

    iget-object v9, p0, Lio/rong/push/core/PushConnectivityManager;->serverDomain:Ljava/lang/String;

    invoke-direct {v8, v9}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    goto :goto_0

    .line 513
    :cond_0
    new-instance v8, Ljava/net/URL;

    const-string v9, "http://nav.cn.ronghub.com/navipush.json"

    invoke-direct {v8, v9}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 515
    :goto_0
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "navigation url : "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v1, v9}, Lio/rong/push/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 516
    invoke-virtual {v8}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v8

    check-cast v8, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/16 v9, 0x7530

    .line 517
    :try_start_1
    invoke-virtual {v8, v9}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 518
    invoke-virtual {v8, v9}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v9, 0x0

    .line 519
    invoke-virtual {v8, v9}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 520
    invoke-virtual {v8, v7}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    .line 521
    invoke-virtual {v8, v7}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    const-string v9, "POST"

    .line 522
    invoke-virtual {v8, v9}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const-string v9, "appId"

    .line 523
    iget-object v10, p0, Lio/rong/push/core/PushConnectivityManager;->appKey:Ljava/lang/String;

    invoke-virtual {v8, v9, v10}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 524
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v9

    .line 525
    new-instance v10, Ljava/io/BufferedWriter;

    new-instance v11, Ljava/io/OutputStreamWriter;

    invoke-direct {v11, v9, v0}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V

    invoke-direct {v10, v11}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    .line 526
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "deviceId="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 527
    invoke-virtual {v10, p1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 528
    invoke-virtual {v10}, Ljava/io/BufferedWriter;->flush()V

    .line 529
    invoke-virtual {v10}, Ljava/io/BufferedWriter;->close()V

    .line 530
    invoke-virtual {v9}, Ljava/io/OutputStream;->close()V

    .line 532
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->connect()V

    .line 534
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    const/16 v9, 0x64

    if-lt p1, v9, :cond_2

    const/16 v9, 0x12c

    if-gt p1, v9, :cond_2

    .line 536
    new-instance p1, Ljava/io/BufferedInputStream;

    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v9

    invoke-direct {p1, v9}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 537
    :try_start_2
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    const/16 v9, 0x100

    invoke-direct {v6, v9}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 539
    :goto_1
    invoke-virtual {p1}, Ljava/io/BufferedInputStream;->read()I

    move-result v9

    const/4 v10, -0x1

    if-eq v9, v10, :cond_1

    .line 540
    invoke-virtual {v6, v9}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_1

    .line 543
    :cond_1
    new-instance v9, Lorg/json/JSONObject;

    invoke-virtual {v6, v0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v9, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "code"

    .line 544
    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v6, "200"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "server"

    .line 546
    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 547
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getNavigationAddress.address:"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lio/rong/push/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 548
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    invoke-direct {p0, v2, v9, v10}, Lio/rong/push/core/PushConnectivityManager;->saveNavigationInfo(Ljava/lang/String;J)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    goto :goto_7

    .line 551
    :cond_2
    :try_start_3
    iget p1, p0, Lio/rong/push/core/PushConnectivityManager;->mNavigationRetryTimes:I

    if-lez p1, :cond_3

    .line 552
    invoke-virtual {p0}, Lio/rong/push/core/PushConnectivityManager;->getHandler()Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, v5, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 553
    iget p1, p0, Lio/rong/push/core/PushConnectivityManager;->mNavigationRetryTimes:I

    sub-int/2addr p1, v7

    iput p1, p0, Lio/rong/push/core/PushConnectivityManager;->mNavigationRetryTimes:I
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :cond_3
    move-object p1, v6

    :cond_4
    :goto_2
    if-eqz p1, :cond_5

    .line 566
    :try_start_4
    invoke-virtual {p1}, Ljava/io/BufferedInputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_3

    :catch_0
    nop

    :cond_5
    :goto_3
    if-eqz v8, :cond_8

    .line 570
    instance-of p1, v8, Ljava/net/HttpURLConnection;

    if-eqz p1, :cond_8

    .line 571
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_6

    :catchall_1
    move-exception p1

    goto :goto_8

    :catch_1
    move-object p1, v6

    :catch_2
    move-object v6, v8

    goto :goto_4

    :catchall_2
    move-exception p1

    move-object v8, v6

    goto :goto_8

    :catch_3
    move-object p1, v6

    :goto_4
    :try_start_5
    const-string v0, "Exception when get navigation address.Retry again."

    .line 557
    invoke-static {v1, v0}, Lio/rong/push/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 558
    invoke-virtual {p0}, Lio/rong/push/core/PushConnectivityManager;->getHandler()Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 559
    iget v0, p0, Lio/rong/push/core/PushConnectivityManager;->mNavigationRetryTimes:I

    if-lez v0, :cond_6

    .line 560
    invoke-virtual {p0}, Lio/rong/push/core/PushConnectivityManager;->getHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v5, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 561
    iget v0, p0, Lio/rong/push/core/PushConnectivityManager;->mNavigationRetryTimes:I

    sub-int/2addr v0, v7

    iput v0, p0, Lio/rong/push/core/PushConnectivityManager;->mNavigationRetryTimes:I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :cond_6
    if-eqz p1, :cond_7

    .line 566
    :try_start_6
    invoke-virtual {p1}, Ljava/io/BufferedInputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_4

    goto :goto_5

    :catch_4
    nop

    :cond_7
    :goto_5
    if-eqz v6, :cond_8

    .line 570
    instance-of p1, v6, Ljava/net/HttpURLConnection;

    if-eqz p1, :cond_8

    .line 571
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_8
    :goto_6
    return-object v2

    :catchall_3
    move-exception v0

    move-object v8, v6

    :goto_7
    move-object v6, p1

    move-object p1, v0

    :goto_8
    if-eqz v6, :cond_9

    .line 566
    :try_start_7
    invoke-virtual {v6}, Ljava/io/BufferedInputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_5

    goto :goto_9

    :catch_5
    nop

    :cond_9
    :goto_9
    if-eqz v8, :cond_a

    .line 570
    instance-of v0, v8, Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_a

    .line 571
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_a
    throw p1
.end method

.method private internalConnect()V
    .locals 5

    .line 262
    invoke-direct {p0}, Lio/rong/push/core/PushConnectivityManager;->getNavigationAddress()Ljava/lang/String;

    move-result-object v0

    .line 263
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    :try_start_0
    const-string v1, ":"

    .line 265
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 266
    array-length v1, v0

    const/4 v2, 0x1

    if-le v1, v2, :cond_0

    const/4 v1, 0x0

    aget-object v3, v0, v1

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    aget-object v3, v0, v2

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 267
    iget-object v3, p0, Lio/rong/push/core/PushConnectivityManager;->pushClient:Lio/rong/push/core/PushClient;

    aget-object v1, v0, v1

    aget-object v0, v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iget-object v2, p0, Lio/rong/push/core/PushConnectivityManager;->deviceId:Ljava/lang/String;

    new-instance v4, Lio/rong/push/core/PushConnectivityManager$2;

    invoke-direct {v4, p0}, Lio/rong/push/core/PushConnectivityManager$2;-><init>(Lio/rong/push/core/PushConnectivityManager;)V

    invoke-virtual {v3, v1, v0, v2, v4}, Lio/rong/push/core/PushClient;->connect(Ljava/lang/String;ILjava/lang/String;Lio/rong/push/core/PushClient$ConnectStatusCallback;)V

    goto :goto_0

    :cond_0
    const-string v0, "PushConnectivityManager"

    const-string v1, "Illegal ip address."

    .line 317
    invoke-static {v0, v1}, Lio/rong/push/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 320
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

.method private saveNavigationInfo(Ljava/lang/String;J)V
    .locals 3

    .line 579
    iget-object v0, p0, Lio/rong/push/core/PushConnectivityManager;->mContext:Landroid/content/Context;

    const-string v1, "RongPush"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 580
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "navigation_ip_value"

    .line 581
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string p1, "navigation_time"

    .line 582
    invoke-interface {v0, p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 583
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method private startPushTimer(Ljava/lang/String;Ljava/lang/String;IJ)V
    .locals 3

    .line 640
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lio/rong/push/core/PushConnectivityManager;->mContext:Landroid/content/Context;

    const-class v2, Lio/rong/push/PushReceiver;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "io.rong.push.intent.action.HEART_BEAT"

    .line 641
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 642
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 643
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 645
    :cond_0
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager;->mContext:Landroid/content/Context;

    const/high16 p2, 0x8000000

    invoke-static {p1, p3, v0, p2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    .line 646
    iget-object p2, p0, Lio/rong/push/core/PushConnectivityManager;->mContext:Landroid/content/Context;

    const-string p3, "alarm"

    invoke-virtual {p2, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/AlarmManager;

    .line 647
    invoke-virtual {p2, p1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    .line 649
    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x17

    const/4 v1, 0x2

    if-lt p3, v0, :cond_1

    .line 650
    invoke-virtual {p2, v1, p4, p5, p1}, Landroid/app/AlarmManager;->setExactAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    goto :goto_0

    .line 651
    :cond_1
    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x13

    if-lt p3, v0, :cond_2

    .line 652
    invoke-virtual {p2, v1, p4, p5, p1}, Landroid/app/AlarmManager;->setExact(IJLandroid/app/PendingIntent;)V

    goto :goto_0

    .line 654
    :cond_2
    invoke-virtual {p2, v1, p4, p5, p1}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    :goto_0
    return-void
.end method

.method private stopPushTimer(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 3

    .line 666
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lio/rong/push/core/PushConnectivityManager;->mContext:Landroid/content/Context;

    const-class v2, Lio/rong/push/PushReceiver;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "io.rong.push.intent.action.HEART_BEAT"

    .line 667
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 668
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 669
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 671
    :cond_0
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager;->mContext:Landroid/content/Context;

    const/high16 p2, 0x8000000

    invoke-static {p1, p3, v0, p2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    .line 672
    iget-object p2, p0, Lio/rong/push/core/PushConnectivityManager;->mContext:Landroid/content/Context;

    const-string p3, "alarm"

    invoke-virtual {p2, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/AlarmManager;

    .line 673
    invoke-virtual {p2, p1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    return-void
.end method


# virtual methods
.method public cancelHeartbeat()V
    .locals 2

    const-string v0, "PushConnectivityManager"

    const-string v1, "cancelHeartbeat"

    .line 680
    invoke-static {v0, v1}, Lio/rong/push/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 681
    invoke-virtual {p0}, Lio/rong/push/core/PushConnectivityManager;->isInitialized()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "cancelHeartbeat. does not init."

    .line 682
    invoke-static {v0, v1}, Lio/rong/push/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 685
    :cond_0
    iget v0, p0, Lio/rong/push/core/PushConnectivityManager;->ALARM_REQUEST_CODE:I

    const/4 v1, 0x0

    invoke-direct {p0, v1, v1, v0}, Lio/rong/push/core/PushConnectivityManager;->stopPushTimer(Ljava/lang/String;Ljava/lang/String;I)V

    .line 687
    invoke-virtual {p0}, Lio/rong/push/core/PushConnectivityManager;->stopPingTimer()V

    return-void
.end method

.method public connect()V
    .locals 2

    .line 177
    invoke-virtual {p0}, Lio/rong/push/core/PushConnectivityManager;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "PushConnectivityManager"

    const-string v1, "connect does not init."

    .line 178
    invoke-static {v0, v1}, Lio/rong/push/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 181
    :cond_0
    invoke-virtual {p0}, Lio/rong/push/core/PushConnectivityManager;->getHandler()Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public disconnect()V
    .locals 2

    .line 212
    invoke-virtual {p0}, Lio/rong/push/core/PushConnectivityManager;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "PushConnectivityManager"

    const-string v1, "disconnect does not init."

    .line 213
    invoke-static {v0, v1}, Lio/rong/push/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 216
    :cond_0
    invoke-virtual {p0}, Lio/rong/push/core/PushConnectivityManager;->cancelHeartbeat()V

    .line 217
    invoke-virtual {p0}, Lio/rong/push/core/PushConnectivityManager;->getHandler()Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public getNetworkType()Lio/rong/push/core/PushConnectivityManager$NetworkType;
    .locals 1

    .line 225
    iget-object v0, p0, Lio/rong/push/core/PushConnectivityManager;->networkType:Lio/rong/push/core/PushConnectivityManager$NetworkType;

    return-object v0
.end method

.method public init(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "init, initialized = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lio/rong/push/core/PushConnectivityManager;->initialized:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", deviceId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", appKey = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",enabledPushTypes:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PushConnectivityManager"

    invoke-static {v1, v0}, Lio/rong/push/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 95
    iput-object p1, p0, Lio/rong/push/core/PushConnectivityManager;->mContext:Landroid/content/Context;

    const/4 v0, 0x1

    .line 96
    iput-boolean v0, p0, Lio/rong/push/core/PushConnectivityManager;->initialized:Z

    .line 97
    iput-object p4, p0, Lio/rong/push/core/PushConnectivityManager;->enabledPushTypes:Ljava/lang/String;

    .line 98
    iput-object p3, p0, Lio/rong/push/core/PushConnectivityManager;->appKey:Ljava/lang/String;

    .line 99
    iput-object p2, p0, Lio/rong/push/core/PushConnectivityManager;->deviceId:Ljava/lang/String;

    .line 101
    new-instance p2, Lio/rong/push/core/PushClient;

    invoke-static {p1}, Lio/rong/imlib/common/DeviceUtils;->getPhoneInformation(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p3

    new-instance p4, Lio/rong/push/core/PushConnectivityManager$1;

    invoke-direct {p4, p0, p1}, Lio/rong/push/core/PushConnectivityManager$1;-><init>(Lio/rong/push/core/PushConnectivityManager;Landroid/content/Context;)V

    invoke-direct {p2, p1, p3, p4}, Lio/rong/push/core/PushClient;-><init>(Landroid/content/Context;Ljava/lang/String;Lio/rong/push/core/PushClient$ClientListener;)V

    iput-object p2, p0, Lio/rong/push/core/PushConnectivityManager;->pushClient:Lio/rong/push/core/PushClient;

    .line 158
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager;->disconnectedState:Lio/rong/push/core/PushConnectivityManager$DisconnectedState;

    invoke-virtual {p0, p1}, Lio/rong/push/core/PushConnectivityManager;->addState(Lio/rong/push/common/stateMachine/State;)V

    .line 159
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager;->connectingState:Lio/rong/push/core/PushConnectivityManager$ConnectingState;

    iget-object p2, p0, Lio/rong/push/core/PushConnectivityManager;->disconnectedState:Lio/rong/push/core/PushConnectivityManager$DisconnectedState;

    invoke-virtual {p0, p1, p2}, Lio/rong/push/core/PushConnectivityManager;->addState(Lio/rong/push/common/stateMachine/State;Lio/rong/push/common/stateMachine/State;)V

    .line 160
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager;->connectedState:Lio/rong/push/core/PushConnectivityManager$ConnectedState;

    iget-object p2, p0, Lio/rong/push/core/PushConnectivityManager;->disconnectedState:Lio/rong/push/core/PushConnectivityManager$DisconnectedState;

    invoke-virtual {p0, p1, p2}, Lio/rong/push/core/PushConnectivityManager;->addState(Lio/rong/push/common/stateMachine/State;Lio/rong/push/common/stateMachine/State;)V

    .line 161
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager;->pingState:Lio/rong/push/core/PushConnectivityManager$PingState;

    iget-object p2, p0, Lio/rong/push/core/PushConnectivityManager;->disconnectedState:Lio/rong/push/core/PushConnectivityManager$DisconnectedState;

    invoke-virtual {p0, p1, p2}, Lio/rong/push/core/PushConnectivityManager;->addState(Lio/rong/push/common/stateMachine/State;Lio/rong/push/common/stateMachine/State;)V

    .line 162
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager;->disconnectedState:Lio/rong/push/core/PushConnectivityManager$DisconnectedState;

    invoke-virtual {p0, p1}, Lio/rong/push/core/PushConnectivityManager;->setInitialState(Lio/rong/push/common/stateMachine/State;)V

    .line 164
    invoke-virtual {p0}, Lio/rong/push/core/PushConnectivityManager;->start()V

    return-void
.end method

.method public isInitialized()Z
    .locals 1

    .line 90
    iget-boolean v0, p0, Lio/rong/push/core/PushConnectivityManager;->initialized:Z

    return v0
.end method

.method public onPingTimeout()V
    .locals 2

    .line 193
    invoke-virtual {p0}, Lio/rong/push/core/PushConnectivityManager;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "PushConnectivityManager"

    const-string v1, "onPingTimeout: does not init."

    .line 194
    invoke-static {v0, v1}, Lio/rong/push/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 197
    :cond_0
    invoke-virtual {p0}, Lio/rong/push/core/PushConnectivityManager;->getHandler()Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public ping()V
    .locals 2

    .line 185
    invoke-virtual {p0}, Lio/rong/push/core/PushConnectivityManager;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "PushConnectivityManager"

    const-string v1, "ping: does not init."

    .line 186
    invoke-static {v0, v1}, Lio/rong/push/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 189
    :cond_0
    invoke-virtual {p0}, Lio/rong/push/core/PushConnectivityManager;->getHandler()Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public sendRegistrationIDToServer(Ljava/lang/String;)V
    .locals 2

    .line 201
    invoke-virtual {p0}, Lio/rong/push/core/PushConnectivityManager;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "PushConnectivityManager"

    const-string v0, "sendRegistrationIDToServer: does not init."

    .line 202
    invoke-static {p1, v0}, Lio/rong/push/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 205
    :cond_0
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    const/16 v1, 0x9

    .line 206
    iput v1, v0, Landroid/os/Message;->what:I

    .line 207
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 208
    invoke-virtual {p0}, Lio/rong/push/core/PushConnectivityManager;->getHandler()Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public setNetworkType(Lio/rong/push/core/PushConnectivityManager$NetworkType;)V
    .locals 0

    .line 221
    iput-object p1, p0, Lio/rong/push/core/PushConnectivityManager;->networkType:Lio/rong/push/core/PushConnectivityManager$NetworkType;

    return-void
.end method

.method public setNextHeartbeat()V
    .locals 10

    const-string v0, "PushConnectivityManager"

    const-string v1, "startHeartbeat"

    .line 620
    invoke-static {v0, v1}, Lio/rong/push/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 622
    invoke-virtual {p0}, Lio/rong/push/core/PushConnectivityManager;->isInitialized()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "setNextHeartbeat. does not init."

    .line 623
    invoke-static {v0, v1}, Lio/rong/push/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 627
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/32 v2, 0x3a980

    add-long v8, v0, v2

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 628
    iget v7, p0, Lio/rong/push/core/PushConnectivityManager;->ALARM_REQUEST_CODE:I

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lio/rong/push/core/PushConnectivityManager;->startPushTimer(Ljava/lang/String;Ljava/lang/String;IJ)V

    return-void
.end method

.method public setServerDomain(Ljava/lang/String;)V
    .locals 3

    .line 168
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setServerDomain "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PushConnectivityManager"

    invoke-static {v1, v0}, Lio/rong/push/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "http"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "%s/navipush.json"

    goto :goto_0

    :cond_0
    const-string v0, "http://%s/navipush.json"

    :goto_0
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 173
    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/push/core/PushConnectivityManager;->serverDomain:Ljava/lang/String;

    return-void
.end method

.method public startPingTimer()V
    .locals 10

    const-string v0, "PushConnectivityManager"

    const-string v1, "startPingTimer, 10s"

    .line 590
    invoke-static {v0, v1}, Lio/rong/push/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 592
    invoke-virtual {p0}, Lio/rong/push/core/PushConnectivityManager;->isInitialized()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "startPingTimer. does not init."

    .line 593
    invoke-static {v0, v1}, Lio/rong/push/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 597
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v2, 0x2710

    add-long v8, v0, v2

    .line 598
    iget v7, p0, Lio/rong/push/core/PushConnectivityManager;->ALARM_PING_REQUEST_CODE:I

    const-string v5, "PING"

    const-string v6, "PING"

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lio/rong/push/core/PushConnectivityManager;->startPushTimer(Ljava/lang/String;Ljava/lang/String;IJ)V

    return-void
.end method

.method public stopPingTimer()V
    .locals 2

    const-string v0, "PushConnectivityManager"

    const-string v1, "stopPingTimer"

    .line 605
    invoke-static {v0, v1}, Lio/rong/push/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 607
    invoke-virtual {p0}, Lio/rong/push/core/PushConnectivityManager;->isInitialized()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "stopPingTimer. does not init."

    .line 608
    invoke-static {v0, v1}, Lio/rong/push/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 612
    :cond_0
    iget v0, p0, Lio/rong/push/core/PushConnectivityManager;->ALARM_PING_REQUEST_CODE:I

    const-string v1, "PING"

    invoke-direct {p0, v1, v1, v0}, Lio/rong/push/core/PushConnectivityManager;->stopPushTimer(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public uninit()V
    .locals 1

    .line 691
    iget-object v0, p0, Lio/rong/push/core/PushConnectivityManager;->pushClient:Lio/rong/push/core/PushClient;

    if-eqz v0, :cond_0

    .line 692
    invoke-virtual {v0}, Lio/rong/push/core/PushClient;->uninit()V

    .line 694
    :cond_0
    invoke-virtual {p0}, Lio/rong/push/core/PushConnectivityManager;->cancelHeartbeat()V

    const/4 v0, 0x0

    .line 695
    iput-object v0, p0, Lio/rong/push/core/PushConnectivityManager;->serverDomain:Ljava/lang/String;

    const/4 v0, 0x0

    .line 696
    iput-boolean v0, p0, Lio/rong/push/core/PushConnectivityManager;->initialized:Z

    return-void
.end method
