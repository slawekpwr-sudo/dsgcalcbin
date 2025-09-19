.class public Lcom/umeng/message/PushAgent;
.super Ljava/lang/Object;
.source "PushAgent.java"


# static fields
.field public static DEBUG:Z = false

.field private static final TAG:Ljava/lang/String; = "PushAgent"

.field private static sAppLaunchBy:Z = false

.field private static volatile sInstance:Lcom/umeng/message/PushAgent;


# instance fields
.field private api:Lcom/umeng/message/api/UPushApi;

.field public isZyb:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 58
    invoke-static {v0}, Lanet/channel/util/ALog;->setPrintLog(Z)V

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 41
    iput-boolean v0, p0, Lcom/umeng/message/PushAgent;->isZyb:Z

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 41
    iput-boolean v0, p0, Lcom/umeng/message/PushAgent;->isZyb:Z

    .line 63
    :try_start_0
    invoke-static {p1}, Lcom/umeng/message/proguard/r;->a(Landroid/content/Context;)V

    .line 64
    invoke-static {}, Lcom/umeng/message/proguard/o;->a()Lcom/umeng/message/proguard/o;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Application;

    invoke-virtual {v1, p1}, Lcom/umeng/message/proguard/o;->a(Landroid/app/Application;)V

    .line 65
    invoke-static {}, Lcom/umeng/message/proguard/r;->a()Lcom/umeng/message/api/UPushApi;

    move-result-object p1

    iput-object p1, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "PushAgent\u521d\u59cb\u5316\u5931\u8d25"

    aput-object v3, v1, v2

    .line 67
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v0

    const-string p1, "PushAgent"

    invoke-static {p1, v1}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/umeng/message/PushAgent;
    .locals 2

    .line 75
    sget-object v0, Lcom/umeng/message/PushAgent;->sInstance:Lcom/umeng/message/PushAgent;

    if-nez v0, :cond_1

    .line 76
    const-class v0, Lcom/umeng/message/PushAgent;

    monitor-enter v0

    .line 77
    :try_start_0
    sget-object v1, Lcom/umeng/message/PushAgent;->sInstance:Lcom/umeng/message/PushAgent;

    if-nez v1, :cond_0

    .line 78
    new-instance v1, Lcom/umeng/message/PushAgent;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/umeng/message/PushAgent;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/umeng/message/PushAgent;->sInstance:Lcom/umeng/message/PushAgent;

    .line 80
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 82
    :cond_1
    :goto_0
    sget-object p0, Lcom/umeng/message/PushAgent;->sInstance:Lcom/umeng/message/PushAgent;

    return-object p0
.end method

.method public static isAppLaunchByMessage()Z
    .locals 1

    .line 245
    sget-boolean v0, Lcom/umeng/message/PushAgent;->sAppLaunchBy:Z

    return v0
.end method

.method public static setAppLaunchByMessage()V
    .locals 1

    const/4 v0, 0x1

    .line 241
    sput-boolean v0, Lcom/umeng/message/PushAgent;->sAppLaunchBy:Z

    return-void
.end method

.method private setDebugMode(Z)V
    .locals 0

    .line 210
    sput-boolean p1, Lcom/umeng/message/PushAgent;->DEBUG:Z

    .line 211
    invoke-static {p1}, Lcom/umeng/message/common/UPLog;->setEnable(Z)V

    .line 212
    invoke-static {p1}, Lcom/taobao/accs/utl/ALog;->setPrintLog(Z)V

    .line 213
    invoke-static {p1}, Lanet/channel/util/ALog;->setPrintLog(Z)V

    .line 214
    sput-boolean p1, Lorg/android/spdy/SpdyAgent;->enableDebug:Z

    return-void
.end method

.method public static setup(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 38
    invoke-static {p0, p1, p2}, Lcom/umeng/message/proguard/r;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public addAlias(Ljava/lang/String;Ljava/lang/String;Lcom/umeng/message/api/UPushAliasCallback;)V
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0, p1, p2, p3}, Lcom/umeng/message/api/UPushApi;->addAlias(Ljava/lang/String;Ljava/lang/String;Lcom/umeng/message/api/UPushAliasCallback;)V

    return-void
.end method

.method public deleteAlias(Ljava/lang/String;Ljava/lang/String;Lcom/umeng/message/api/UPushAliasCallback;)V
    .locals 1

    .line 162
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0, p1, p2, p3}, Lcom/umeng/message/api/UPushApi;->deleteAlias(Ljava/lang/String;Ljava/lang/String;Lcom/umeng/message/api/UPushAliasCallback;)V

    return-void
.end method

.method public disable(Lcom/umeng/message/api/UPushSettingCallback;)V
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0, p1}, Lcom/umeng/message/api/UPushApi;->disable(Lcom/umeng/message/api/UPushSettingCallback;)V

    return-void
.end method

.method public enable(Lcom/umeng/message/api/UPushSettingCallback;)V
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0, p1}, Lcom/umeng/message/api/UPushApi;->enable(Lcom/umeng/message/api/UPushSettingCallback;)V

    return-void
.end method

.method public getCallback()Lcom/umeng/message/api/UPushSettingCallback;
    .locals 1

    .line 273
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0}, Lcom/umeng/message/api/UPushApi;->getCallback()Lcom/umeng/message/api/UPushSettingCallback;

    move-result-object v0

    return-object v0
.end method

.method public getDisplayNotificationNumber()I
    .locals 1

    .line 257
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0}, Lcom/umeng/message/api/UPushApi;->getDisplayNotificationNumber()I

    move-result v0

    return v0
.end method

.method public getMessageAppkey()Ljava/lang/String;
    .locals 1

    .line 176
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0}, Lcom/umeng/message/api/UPushApi;->getMessageAppkey()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMessageChannel()Ljava/lang/String;
    .locals 1

    .line 183
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0}, Lcom/umeng/message/api/UPushApi;->getMessageChannel()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMessageHandler()Lcom/umeng/message/api/UPushMessageHandler;
    .locals 1

    .line 110
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0}, Lcom/umeng/message/api/UPushApi;->getMessageHandler()Lcom/umeng/message/api/UPushMessageHandler;

    move-result-object v0

    return-object v0
.end method

.method public getMessageNotifyApi()Lcom/umeng/message/api/UPushMessageNotifyApi;
    .locals 1

    .line 360
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0}, Lcom/umeng/message/api/UPushApi;->getMessageNotifyApi()Lcom/umeng/message/api/UPushMessageNotifyApi;

    move-result-object v0

    return-object v0
.end method

.method public getMessageSecret()Ljava/lang/String;
    .locals 1

    .line 169
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0}, Lcom/umeng/message/api/UPushApi;->getMessageSecret()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMuteDurationSeconds()I
    .locals 1

    .line 281
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0}, Lcom/umeng/message/api/UPushApi;->getMuteDurationSeconds()I

    move-result v0

    return v0
.end method

.method public getNoDisturbEndHour()I
    .locals 1

    .line 233
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0}, Lcom/umeng/message/api/UPushApi;->getNoDisturbEndHour()I

    move-result v0

    return v0
.end method

.method public getNoDisturbEndMinute()I
    .locals 1

    .line 237
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0}, Lcom/umeng/message/api/UPushApi;->getNoDisturbEndMinute()I

    move-result v0

    return v0
.end method

.method public getNoDisturbStartHour()I
    .locals 1

    .line 225
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0}, Lcom/umeng/message/api/UPushApi;->getNoDisturbStartHour()I

    move-result v0

    return v0
.end method

.method public getNoDisturbStartMinute()I
    .locals 1

    .line 229
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0}, Lcom/umeng/message/api/UPushApi;->getNoDisturbStartMinute()I

    move-result v0

    return v0
.end method

.method public getNotificationChannelName()Ljava/lang/String;
    .locals 1

    .line 348
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0}, Lcom/umeng/message/api/UPushApi;->getNotificationChannelName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getNotificationClickHandler()Lcom/umeng/message/api/UPushMessageHandler;
    .locals 1

    .line 126
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0}, Lcom/umeng/message/api/UPushApi;->getNotificationClickHandler()Lcom/umeng/message/api/UPushMessageHandler;

    move-result-object v0

    return-object v0
.end method

.method public getNotificationOnForeground()Z
    .locals 1

    .line 285
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0}, Lcom/umeng/message/api/UPushApi;->getNotificationOnForeground()Z

    move-result v0

    return v0
.end method

.method public getNotificationPlayLights()I
    .locals 1

    .line 317
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0}, Lcom/umeng/message/api/UPushApi;->getNotificationPlayLights()I

    move-result v0

    return v0
.end method

.method public getNotificationPlaySound()I
    .locals 1

    .line 325
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0}, Lcom/umeng/message/api/UPushApi;->getNotificationPlaySound()I

    move-result v0

    return v0
.end method

.method public getNotificationPlayVibrate()I
    .locals 1

    .line 309
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0}, Lcom/umeng/message/api/UPushApi;->getNotificationPlayVibrate()I

    move-result v0

    return v0
.end method

.method public getNotificationSilenceChannelName()Ljava/lang/String;
    .locals 1

    .line 356
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0}, Lcom/umeng/message/api/UPushApi;->getNotificationSilenceChannelName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPushIntentServiceClass()Ljava/lang/String;
    .locals 1

    .line 198
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0}, Lcom/umeng/message/api/UPushApi;->getPushIntentServiceClass()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRegisterCallback()Lcom/umeng/message/api/UPushRegisterCallback;
    .locals 1

    .line 265
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0}, Lcom/umeng/message/api/UPushApi;->getRegisterCallback()Lcom/umeng/message/api/UPushRegisterCallback;

    move-result-object v0

    return-object v0
.end method

.method public getRegistrationId()Ljava/lang/String;
    .locals 1

    .line 249
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0}, Lcom/umeng/message/api/UPushApi;->getRegistrationId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getResourcePackageName()Ljava/lang/String;
    .locals 1

    .line 293
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0}, Lcom/umeng/message/api/UPushApi;->getResourcePackageName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTagManager()Lcom/umeng/message/tag/TagManager;
    .locals 1

    .line 130
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0}, Lcom/umeng/message/api/UPushApi;->getTagManager()Lcom/umeng/message/tag/TagManager;

    move-result-object v0

    return-object v0
.end method

.method public isPushCheck()Z
    .locals 1

    .line 301
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0}, Lcom/umeng/message/api/UPushApi;->isPushCheck()Z

    move-result v0

    return v0
.end method

.method public keepLowPowerMode(Z)V
    .locals 1

    .line 333
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0, p1}, Lcom/umeng/message/api/UPushApi;->keepLowPowerMode(Z)V

    return-void
.end method

.method public onAppStart()V
    .locals 1

    .line 190
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0}, Lcom/umeng/message/api/UPushApi;->onAppStart()V

    return-void
.end method

.method public register(Lcom/umeng/message/api/UPushRegisterCallback;)V
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0, p1}, Lcom/umeng/message/api/UPushApi;->register(Lcom/umeng/message/api/UPushRegisterCallback;)V

    return-void
.end method

.method public setAccsHeartbeatEnable(Z)V
    .locals 1

    .line 206
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0, p1}, Lcom/umeng/message/api/UPushApi;->setAccsHeartbeatEnable(Z)V

    return-void
.end method

.method public setAlias(Ljava/lang/String;Ljava/lang/String;Lcom/umeng/message/api/UPushAliasCallback;)V
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0, p1, p2, p3}, Lcom/umeng/message/api/UPushApi;->setAlias(Ljava/lang/String;Ljava/lang/String;Lcom/umeng/message/api/UPushAliasCallback;)V

    return-void
.end method

.method public setCallback(Lcom/umeng/message/api/UPushSettingCallback;)V
    .locals 1

    .line 269
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0, p1}, Lcom/umeng/message/api/UPushApi;->setCallback(Lcom/umeng/message/api/UPushSettingCallback;)V

    return-void
.end method

.method public setDisplayNotificationNumber(I)V
    .locals 1

    .line 253
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0, p1}, Lcom/umeng/message/api/UPushApi;->setDisplayNotificationNumber(I)V

    return-void
.end method

.method public setEnableForeground(Landroid/content/Context;Z)V
    .locals 1

    .line 340
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0, p1, p2}, Lcom/umeng/message/api/UPushApi;->setEnableForeground(Landroid/content/Context;Z)V

    return-void
.end method

.method public setMessageHandler(Lcom/umeng/message/api/UPushMessageHandler;)V
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0, p1}, Lcom/umeng/message/api/UPushApi;->setMessageHandler(Lcom/umeng/message/api/UPushMessageHandler;)V

    return-void
.end method

.method public setMuteDurationSeconds(I)V
    .locals 1

    .line 277
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0, p1}, Lcom/umeng/message/api/UPushApi;->setMuteDurationSeconds(I)V

    return-void
.end method

.method public setNoDisturbMode(IIII)V
    .locals 1

    .line 221
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/umeng/message/api/UPushApi;->setNoDisturbMode(IIII)V

    return-void
.end method

.method public setNotificationChannelName(Ljava/lang/String;)V
    .locals 1

    .line 344
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0, p1}, Lcom/umeng/message/api/UPushApi;->setNotificationChannelName(Ljava/lang/String;)V

    return-void
.end method

.method public setNotificationClickHandler(Lcom/umeng/message/api/UPushMessageHandler;)V
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0, p1}, Lcom/umeng/message/api/UPushApi;->setNotificationClickHandler(Lcom/umeng/message/api/UPushMessageHandler;)V

    return-void
.end method

.method public setNotificationOnForeground(Z)V
    .locals 1

    .line 289
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0, p1}, Lcom/umeng/message/api/UPushApi;->setNotificationOnForeground(Z)V

    return-void
.end method

.method public setNotificationPlayLights(I)V
    .locals 1

    .line 321
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0, p1}, Lcom/umeng/message/api/UPushApi;->setNotificationPlayLights(I)V

    return-void
.end method

.method public setNotificationPlaySound(I)V
    .locals 1

    .line 329
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0, p1}, Lcom/umeng/message/api/UPushApi;->setNotificationPlaySound(I)V

    return-void
.end method

.method public setNotificationPlayVibrate(I)V
    .locals 1

    .line 313
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0, p1}, Lcom/umeng/message/api/UPushApi;->setNotificationPlayVibrate(I)V

    return-void
.end method

.method public setNotificationSilenceChannelName(Ljava/lang/String;)V
    .locals 1

    .line 352
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0, p1}, Lcom/umeng/message/api/UPushApi;->setNotificationSilenceChannelName(Ljava/lang/String;)V

    return-void
.end method

.method public setPackageListenerEnable(Z)V
    .locals 0

    .line 364
    invoke-static {p1}, Lcom/umeng/message/common/UPushReceiver;->a(Z)V

    return-void
.end method

.method public setPullUpEnable(Z)V
    .locals 1

    .line 202
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0, p1}, Lcom/umeng/message/api/UPushApi;->setPullUpEnable(Z)V

    return-void
.end method

.method public setPushCheck(Z)V
    .locals 1

    .line 305
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0, p1}, Lcom/umeng/message/api/UPushApi;->setPushCheck(Z)V

    return-void
.end method

.method public setPushIntentServiceClass(Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Lcom/umeng/message/UmengMessageService;",
            ">(",
            "Ljava/lang/Class<",
            "TU;>;)V"
        }
    .end annotation

    .line 194
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0, p1}, Lcom/umeng/message/api/UPushApi;->setPushIntentServiceClass(Ljava/lang/Class;)V

    return-void
.end method

.method public setRegisterCallback(Lcom/umeng/message/api/UPushRegisterCallback;)V
    .locals 1

    .line 261
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0, p1}, Lcom/umeng/message/api/UPushApi;->setRegisterCallback(Lcom/umeng/message/api/UPushRegisterCallback;)V

    return-void
.end method

.method public setResourcePackageName(Ljava/lang/String;)V
    .locals 1

    .line 297
    iget-object v0, p0, Lcom/umeng/message/PushAgent;->api:Lcom/umeng/message/api/UPushApi;

    invoke-interface {v0, p1}, Lcom/umeng/message/api/UPushApi;->setResourcePackageName(Ljava/lang/String;)V

    return-void
.end method
