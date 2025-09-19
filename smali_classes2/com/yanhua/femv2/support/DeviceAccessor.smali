.class public Lcom/yanhua/femv2/support/DeviceAccessor;
.super Ljava/lang/Object;
.source "DeviceAccessor.java"


# static fields
.field private static devRetInfo:[B

.field private static isNotify:Z

.field private static final lock:Ljava/lang/Object;

.field private static receiver:Landroid/content/BroadcastReceiver;

.field private static timer:Ljava/util/Timer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 24
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/support/DeviceAccessor;->lock:Ljava/lang/Object;

    .line 27
    new-instance v0, Lcom/yanhua/femv2/support/DeviceAccessor$1;

    invoke-direct {v0}, Lcom/yanhua/femv2/support/DeviceAccessor$1;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/support/DeviceAccessor;->receiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()[B
    .locals 1

    .line 20
    sget-object v0, Lcom/yanhua/femv2/support/DeviceAccessor;->devRetInfo:[B

    return-object v0
.end method

.method static synthetic access$002([B)[B
    .locals 0

    .line 20
    sput-object p0, Lcom/yanhua/femv2/support/DeviceAccessor;->devRetInfo:[B

    return-object p0
.end method

.method static synthetic access$100()Ljava/util/Timer;
    .locals 1

    .line 20
    sget-object v0, Lcom/yanhua/femv2/support/DeviceAccessor;->timer:Ljava/util/Timer;

    return-object v0
.end method

.method static synthetic access$202(Z)Z
    .locals 0

    .line 20
    sput-boolean p0, Lcom/yanhua/femv2/support/DeviceAccessor;->isNotify:Z

    return p0
.end method

.method static synthetic access$300()Ljava/lang/Object;
    .locals 1

    .line 20
    sget-object v0, Lcom/yanhua/femv2/support/DeviceAccessor;->lock:Ljava/lang/Object;

    return-object v0
.end method

.method public static getDevCaptcha(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 51
    invoke-static {p1}, Lcom/yanhua/femv2/utils/ToolsHexString;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object p1

    .line 52
    invoke-static {p0, p1}, Lcom/yanhua/femv2/support/DeviceAccessor;->sendReqDataToDev(Landroid/content/Context;[B)[B

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 55
    :cond_0
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, p0}, Ljava/lang/String;-><init>([B)V

    const-string p0, "#"

    .line 56
    invoke-virtual {p1, p0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x1

    .line 57
    aget-object p0, p0, p1

    const/4 p1, 0x0

    const/4 v0, 0x4

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getDevEncInfo(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 65
    invoke-static {p1}, Lcom/yanhua/femv2/support/DeviceAccessor;->getReqDevCodeSendStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 68
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/support/DeviceAccessor;->sendReqDataToDev(Landroid/content/Context;[B)[B

    move-result-object p0

    invoke-static {p0}, Lcom/yanhua/femv2/utils/ToolsHexString;->byteArrayToHexString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getReqDevCodeSendStr(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 78
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/DeviceManager;->getDeviceInfo()Lcom/yanhua/femv2/device/mode/DeviceInfo;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/4 v1, 0x5

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 p0, 0x1

    .line 81
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceID()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, p0

    const/4 p0, 0x2

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v1, p0

    const/4 p0, 0x3

    .line 82
    invoke-static {}, Lcom/yanhua/femv2/utils/ToolUtils;->getMacAddress()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, p0

    const/4 p0, 0x4

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, p0

    const-string p0, "%s#%s#%s#%s#%s"

    .line 81
    invoke-static {p0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static registerListener(Landroid/content/Context;)V
    .locals 2

    .line 132
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "udp_dev_get_code_event"

    .line 133
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 134
    sget-object v1, Lcom/yanhua/femv2/support/DeviceAccessor;->receiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private static sendReqDataToDev(Landroid/content/Context;[B)[B
    .locals 9

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 93
    :cond_0
    sput-object v0, Lcom/yanhua/femv2/support/DeviceAccessor;->devRetInfo:[B

    .line 94
    invoke-static {p0}, Lcom/yanhua/femv2/support/DeviceAccessor;->registerListener(Landroid/content/Context;)V

    .line 95
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->getDevCode([B)V

    .line 98
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 99
    new-instance p1, Ljava/util/Timer;

    invoke-direct {p1}, Ljava/util/Timer;-><init>()V

    sput-object p1, Lcom/yanhua/femv2/support/DeviceAccessor;->timer:Ljava/util/Timer;

    .line 100
    sget-object v3, Lcom/yanhua/femv2/support/DeviceAccessor;->timer:Ljava/util/Timer;

    new-instance v4, Lcom/yanhua/femv2/support/DeviceAccessor$2;

    invoke-direct {v4, v1, v2}, Lcom/yanhua/femv2/support/DeviceAccessor$2;-><init>(J)V

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x3e8

    invoke-virtual/range {v3 .. v8}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    .line 113
    sget-object p1, Lcom/yanhua/femv2/support/DeviceAccessor;->lock:Ljava/lang/Object;

    monitor-enter p1

    const/4 v1, 0x0

    .line 115
    :try_start_0
    sput-boolean v1, Lcom/yanhua/femv2/support/DeviceAccessor;->isNotify:Z

    .line 116
    :goto_0
    sget-boolean v1, Lcom/yanhua/femv2/support/DeviceAccessor;->isNotify:Z

    if-nez v1, :cond_1

    .line 117
    sget-object v1, Lcom/yanhua/femv2/support/DeviceAccessor;->lock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V

    goto :goto_0

    .line 119
    :cond_1
    sget-object v1, Lcom/yanhua/femv2/support/DeviceAccessor;->devRetInfo:[B

    if-eqz v1, :cond_2

    .line 120
    invoke-static {p0}, Lcom/yanhua/femv2/support/DeviceAccessor;->unRegisterListener(Landroid/content/Context;)V

    .line 121
    sget-object p0, Lcom/yanhua/femv2/support/DeviceAccessor;->devRetInfo:[B
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    monitor-exit p1

    return-object p0

    :catchall_0
    move-exception p0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 124
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 126
    :cond_2
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 127
    invoke-static {p0}, Lcom/yanhua/femv2/support/DeviceAccessor;->unRegisterListener(Landroid/content/Context;)V

    return-object v0

    .line 126
    :goto_1
    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method private static unRegisterListener(Landroid/content/Context;)V
    .locals 1

    .line 137
    sget-object v0, Lcom/yanhua/femv2/support/DeviceAccessor;->receiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method
