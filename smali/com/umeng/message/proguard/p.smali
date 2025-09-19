.class Lcom/umeng/message/proguard/p;
.super Ljava/lang/Object;
.source "UPushImpl.java"

# interfaces
.implements Lcom/umeng/message/api/UPushApi;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/umeng/message/proguard/p$a;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = ""


# instance fields
.field private b:Lcom/umeng/message/api/UPushMessageHandler;

.field private c:Lcom/umeng/message/api/UPushMessageHandler;

.field private d:Z

.field private e:Z

.field private f:Z

.field private g:Z

.field private volatile h:Lcom/umeng/message/api/UPushRegisterCallback;

.field private volatile i:Lcom/umeng/message/api/UPushSettingCallback;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    new-instance v0, Lcom/umeng/message/UmengMessageHandler;

    invoke-direct {v0}, Lcom/umeng/message/UmengMessageHandler;-><init>()V

    iput-object v0, p0, Lcom/umeng/message/proguard/p;->b:Lcom/umeng/message/api/UPushMessageHandler;

    .line 57
    new-instance v0, Lcom/umeng/message/UmengNotificationClickHandler;

    invoke-direct {v0}, Lcom/umeng/message/UmengNotificationClickHandler;-><init>()V

    iput-object v0, p0, Lcom/umeng/message/proguard/p;->c:Lcom/umeng/message/api/UPushMessageHandler;

    const/4 v0, 0x1

    .line 59
    iput-boolean v0, p0, Lcom/umeng/message/proguard/p;->d:Z

    const/4 v0, 0x0

    .line 60
    iput-boolean v0, p0, Lcom/umeng/message/proguard/p;->e:Z

    .line 61
    iput-boolean v0, p0, Lcom/umeng/message/proguard/p;->f:Z

    .line 62
    iput-boolean v0, p0, Lcom/umeng/message/proguard/p;->g:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/umeng/message/proguard/p$1;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/umeng/message/proguard/p;-><init>()V

    return-void
.end method

.method static a()Lcom/umeng/message/api/UPushApi;
    .locals 1

    .line 68
    invoke-static {}, Lcom/umeng/message/proguard/p$a;->a()Lcom/umeng/message/proguard/p;

    move-result-object v0

    return-object v0
.end method

.method static synthetic a(Lcom/umeng/message/proguard/p;Ljava/lang/String;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Lcom/umeng/message/proguard/p;->a(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/umeng/message/proguard/p;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1, p2}, Lcom/umeng/message/proguard/p;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/String;)V
    .locals 2

    .line 497
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 498
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "com.umeng.messge.registercallback.action"

    .line 499
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "registration_id"

    .line 500
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "status"

    const/4 v1, 0x1

    .line 501
    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 503
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object p1

    const-class v1, Lcom/umeng/message/UmengMessageCallbackHandlerService;

    invoke-static {p1, v1, v0}, Lcom/umeng/message/service/UMJobIntentService;->enqueueWork(Landroid/content/Context;Ljava/lang/Class;Landroid/content/Intent;)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 510
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 511
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "com.umeng.messge.registercallback.action"

    .line 512
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "status"

    const/4 v2, 0x0

    .line 513
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v1, "s"

    .line 514
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "s1"

    .line 515
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 517
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object p1

    const-class p2, Lcom/umeng/message/UmengMessageCallbackHandlerService;

    invoke-static {p1, p2, v0}, Lcom/umeng/message/service/UMJobIntentService;->enqueueWork(Landroid/content/Context;Ljava/lang/Class;Landroid/content/Intent;)V

    return-void
.end method

.method private b()Z
    .locals 1

    .line 342
    iget-boolean v0, p0, Lcom/umeng/message/proguard/p;->d:Z

    return v0
.end method

.method private c()V
    .locals 10

    const-string v0, ""

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 385
    :try_start_0
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0xe

    if-ge v3, v4, :cond_0

    new-array v3, v1, [Ljava/lang/Object;

    const-string v4, "U-Push\u6700\u4f4e\u652f\u6301\u7684\u7cfb\u7edf\u7248\u672c\u4e3aAndroid 4.0"

    aput-object v4, v3, v2

    .line 386
    invoke-static {v0, v3}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 389
    :cond_0
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v3

    .line 390
    invoke-static {v3}, Lcom/umeng/message/proguard/l;->a(Landroid/content/Context;)Z

    move-result v4

    if-nez v4, :cond_1

    new-array v3, v1, [Ljava/lang/Object;

    const-string v4, "AndroidManifest\u6743\u9650\u6216\u53c2\u6570\u9519\u8bef"

    aput-object v4, v3, v2

    .line 391
    invoke-static {v0, v3}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 394
    :cond_1
    invoke-virtual {p0}, Lcom/umeng/message/proguard/p;->getMessageAppkey()Ljava/lang/String;

    move-result-object v4

    .line 395
    invoke-virtual {p0}, Lcom/umeng/message/proguard/p;->getMessageSecret()Ljava/lang/String;

    move-result-object v5

    .line 396
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_6

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_2

    goto/16 :goto_1

    .line 400
    :cond_2
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v6

    const-class v7, Lcom/umeng/message/UmengMessageCallbackHandlerService;

    invoke-static {v6, v7}, Lcom/umeng/message/proguard/l;->a(Landroid/content/Context;Ljava/lang/Class;)V

    .line 401
    sget-boolean v6, Lcom/umeng/message/PushAgent;->DEBUG:Z

    if-eqz v6, :cond_3

    .line 402
    invoke-static {v3}, Lcom/umeng/message/proguard/l;->d(Landroid/content/Context;)V

    .line 405
    :cond_3
    invoke-static {v2}, Lcom/taobao/accs/utl/ALog;->setUseTlog(Z)V

    .line 407
    invoke-static {v2}, Lanet/channel/util/ALog;->setUseTlog(Z)V

    .line 410
    invoke-static {v2}, Lanet/channel/AwcnConfig;->setAccsSessionCreateForbiddenInBg(Z)V

    .line 412
    invoke-static {v2}, Lanet/channel/AwcnConfig;->setWifiInfoEnable(Z)V

    .line 414
    invoke-static {v1}, Lanet/channel/strategy/dispatch/AmdcRuntimeInfo;->setForceHttps(Z)V

    .line 415
    invoke-static {v3}, Lcom/umeng/message/proguard/l;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    .line 417
    new-instance v7, Lcom/umeng/message/proguard/p$2;

    invoke-direct {v7, p0, v6}, Lcom/umeng/message/proguard/p$2;-><init>(Lcom/umeng/message/proguard/p;Ljava/lang/String;)V

    invoke-static {v7}, Lcom/taobao/accs/client/GlobalConfig;->setCurrProcessNameImpl(Lcom/taobao/accs/IProcessName;)V

    .line 424
    invoke-static {v6}, Lanet/channel/GlobalAppRuntimeInfo;->setCurrentProcess(Ljava/lang/String;)V

    .line 425
    invoke-static {v3, v2}, Lcom/taobao/accs/ACCSClient;->setEnvironment(Landroid/content/Context;I)V

    .line 426
    new-instance v6, Lcom/taobao/accs/AccsClientConfig$Builder;

    invoke-direct {v6}, Lcom/taobao/accs/AccsClientConfig$Builder;-><init>()V

    .line 427
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "umeng:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/taobao/accs/AccsClientConfig$Builder;->setAppKey(Ljava/lang/String;)Lcom/taobao/accs/AccsClientConfig$Builder;

    move-result-object v7

    .line 428
    invoke-virtual {v7, v5}, Lcom/taobao/accs/AccsClientConfig$Builder;->setAppSecret(Ljava/lang/String;)Lcom/taobao/accs/AccsClientConfig$Builder;

    move-result-object v7

    const-string/jumbo v8, "umengacs.m.taobao.com"

    .line 429
    invoke-virtual {v7, v8}, Lcom/taobao/accs/AccsClientConfig$Builder;->setInappHost(Ljava/lang/String;)Lcom/taobao/accs/AccsClientConfig$Builder;

    move-result-object v7

    const/16 v8, 0xb

    .line 430
    invoke-virtual {v7, v8}, Lcom/taobao/accs/AccsClientConfig$Builder;->setInappPubKey(I)Lcom/taobao/accs/AccsClientConfig$Builder;

    move-result-object v7

    const-string/jumbo v9, "umengjmacs.m.taobao.com"

    .line 431
    invoke-virtual {v7, v9}, Lcom/taobao/accs/AccsClientConfig$Builder;->setChannelHost(Ljava/lang/String;)Lcom/taobao/accs/AccsClientConfig$Builder;

    move-result-object v7

    .line 432
    invoke-virtual {v7, v8}, Lcom/taobao/accs/AccsClientConfig$Builder;->setChannelPubKey(I)Lcom/taobao/accs/AccsClientConfig$Builder;

    move-result-object v7

    iget-boolean v8, p0, Lcom/umeng/message/proguard/p;->d:Z

    .line 433
    invoke-virtual {v7, v8}, Lcom/taobao/accs/AccsClientConfig$Builder;->setKeepAlive(Z)Lcom/taobao/accs/AccsClientConfig$Builder;

    move-result-object v7

    .line 434
    invoke-virtual {v7, v2}, Lcom/taobao/accs/AccsClientConfig$Builder;->setAutoUnit(Z)Lcom/taobao/accs/AccsClientConfig$Builder;

    move-result-object v7

    const-string v8, "default"

    .line 435
    invoke-virtual {v7, v8}, Lcom/taobao/accs/AccsClientConfig$Builder;->setTag(Ljava/lang/String;)Lcom/taobao/accs/AccsClientConfig$Builder;

    move-result-object v7

    iget-boolean v8, p0, Lcom/umeng/message/proguard/p;->e:Z

    .line 436
    invoke-virtual {v7, v8}, Lcom/taobao/accs/AccsClientConfig$Builder;->setPullUpEnable(Z)Lcom/taobao/accs/AccsClientConfig$Builder;

    move-result-object v7

    iget-boolean v8, p0, Lcom/umeng/message/proguard/p;->f:Z

    .line 437
    invoke-virtual {v7, v8}, Lcom/taobao/accs/AccsClientConfig$Builder;->setAccsHeartbeatEnable(Z)Lcom/taobao/accs/AccsClientConfig$Builder;

    .line 438
    invoke-virtual {v6}, Lcom/taobao/accs/AccsClientConfig$Builder;->build()Lcom/taobao/accs/AccsClientConfig;

    move-result-object v6

    .line 439
    invoke-static {v3, v6}, Lcom/taobao/accs/ACCSClient;->init(Landroid/content/Context;Lcom/taobao/accs/AccsClientConfig;)Ljava/lang/String;

    const-string v6, "amdcopen.m.taobao.com"

    const-string v7, "amdc.wapa.taobao.com"

    const-string v8, "amdc.taobao.net"

    .line 441
    filled-new-array {v6, v7, v8}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lanet/channel/strategy/dispatch/DispatchConstants;->setAmdcServerDomain([Ljava/lang/String;)V

    const/4 v6, 0x3

    new-array v6, v6, [[Ljava/lang/String;

    const-string v7, "106.11.61.135"

    const-string v8, "106.11.61.137"

    .line 443
    filled-new-array {v7, v8}, [Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v2

    const/4 v7, 0x0

    aput-object v7, v6, v1

    const/4 v8, 0x2

    aput-object v7, v6, v8

    invoke-static {v6}, Lanet/channel/strategy/dispatch/DispatchConstants;->setAmdcServerFixIp([[Ljava/lang/String;)V

    .line 445
    invoke-static {}, Lcom/umeng/message/common/UmengMessageDeviceConfig;->isMi8()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 446
    const-class v6, Lcom/umeng/message/XiaomiIntentService;

    invoke-virtual {v6}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/taobao/agoo/TaobaoRegister;->setAgooMsgReceiveService(Ljava/lang/String;)V

    goto :goto_0

    .line 448
    :cond_4
    const-class v6, Lcom/umeng/message/UmengIntentService;

    invoke-virtual {v6}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/taobao/agoo/TaobaoRegister;->setAgooMsgReceiveService(Ljava/lang/String;)V

    .line 450
    :goto_0
    invoke-static {}, Lcom/umeng/message/proguard/o;->a()Lcom/umeng/message/proguard/o;

    move-result-object v6

    invoke-virtual {v6}, Lcom/umeng/message/proguard/o;->b()V

    .line 451
    new-instance v6, Lcom/umeng/message/proguard/p$3;

    invoke-direct {v6, p0, v4, v5, v3}, Lcom/umeng/message/proguard/p$3;-><init>(Lcom/umeng/message/proguard/p;Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)V

    invoke-static {v6}, Lcom/umeng/message/proguard/c;->b(Ljava/lang/Runnable;)V

    .line 475
    invoke-static {v3}, Lcom/umeng/message/proguard/l;->c(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 476
    invoke-static {}, Lcom/umeng/message/proguard/f;->a()V

    .line 479
    :cond_5
    invoke-static {}, Lcom/umeng/message/proguard/y;->a()Lcom/umeng/message/proguard/y;

    move-result-object v3

    invoke-virtual {v3}, Lcom/umeng/message/proguard/y;->c()V

    goto :goto_2

    :cond_6
    :goto_1
    new-array v3, v1, [Ljava/lang/Object;

    const-string v4, "Appkey\u548cMessageSecret\u5747\u4e0d\u80fd\u4e3a\u7a7a"

    aput-object v4, v3, v2

    .line 397
    invoke-static {v0, v3}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v3

    new-array v1, v1, [Ljava/lang/Object;

    .line 482
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "register error:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_2
    return-void
.end method

.method private d()V
    .locals 3

    .line 522
    :try_start_0
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/umeng/message/proguard/p$4;

    invoke-direct {v1, p0}, Lcom/umeng/message/proguard/p$4;-><init>(Lcom/umeng/message/proguard/p;)V

    invoke-static {v0, v1}, Lcom/taobao/agoo/TaobaoRegister;->bindAgoo(Landroid/content/Context;Lcom/taobao/agoo/ICallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "push enable failed."

    aput-object v2, v0, v1

    const-string v1, ""

    .line 548
    invoke-static {v1, v0}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method private e()V
    .locals 3

    .line 554
    :try_start_0
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/umeng/message/proguard/p$5;

    invoke-direct {v1, p0}, Lcom/umeng/message/proguard/p$5;-><init>(Lcom/umeng/message/proguard/p;)V

    invoke-static {v0, v1}, Lcom/taobao/agoo/TaobaoRegister;->unbindAgoo(Landroid/content/Context;Lcom/taobao/agoo/ICallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "push disable failed."

    aput-object v2, v0, v1

    const-string v1, ""

    .line 580
    invoke-static {v1, v0}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public addAlias(Ljava/lang/String;Ljava/lang/String;Lcom/umeng/message/api/UPushAliasCallback;)V
    .locals 1

    .line 169
    invoke-static {}, Lcom/umeng/message/UTrack;->getInstance()Lcom/umeng/message/UTrack;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/umeng/message/UTrack;->addAlias(Ljava/lang/String;Ljava/lang/String;Lcom/umeng/message/api/UPushAliasCallback;)V

    return-void
.end method

.method public deleteAlias(Ljava/lang/String;Ljava/lang/String;Lcom/umeng/message/api/UPushAliasCallback;)V
    .locals 1

    .line 179
    invoke-static {}, Lcom/umeng/message/UTrack;->getInstance()Lcom/umeng/message/UTrack;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/umeng/message/UTrack;->deleteAlias(Ljava/lang/String;Ljava/lang/String;Lcom/umeng/message/api/UPushAliasCallback;)V

    return-void
.end method

.method public disable(Lcom/umeng/message/api/UPushSettingCallback;)V
    .locals 0

    .line 97
    invoke-virtual {p0, p1}, Lcom/umeng/message/proguard/p;->setCallback(Lcom/umeng/message/api/UPushSettingCallback;)V

    .line 98
    invoke-direct {p0}, Lcom/umeng/message/proguard/p;->e()V

    return-void
.end method

.method public enable(Lcom/umeng/message/api/UPushSettingCallback;)V
    .locals 0

    .line 91
    invoke-virtual {p0, p1}, Lcom/umeng/message/proguard/p;->setCallback(Lcom/umeng/message/api/UPushSettingCallback;)V

    .line 92
    invoke-direct {p0}, Lcom/umeng/message/proguard/p;->d()V

    return-void
.end method

.method public getCallback()Lcom/umeng/message/api/UPushSettingCallback;
    .locals 1

    .line 110
    iget-object v0, p0, Lcom/umeng/message/proguard/p;->i:Lcom/umeng/message/api/UPushSettingCallback;

    return-object v0
.end method

.method public getDisplayNotificationNumber()I
    .locals 1

    .line 139
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/MessageSharedPrefs;->getDisplayNotificationNumber()I

    move-result v0

    return v0
.end method

.method public getMessageAppkey()Ljava/lang/String;
    .locals 1

    .line 184
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/MessageSharedPrefs;->getMessageAppKey()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMessageChannel()Ljava/lang/String;
    .locals 2

    .line 198
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/MessageSharedPrefs;->getMessageChannel()Ljava/lang/String;

    move-result-object v0

    .line 199
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 200
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/common/UmengMessageDeviceConfig;->getChannel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method public getMessageHandler()Lcom/umeng/message/api/UPushMessageHandler;
    .locals 1

    .line 149
    iget-object v0, p0, Lcom/umeng/message/proguard/p;->b:Lcom/umeng/message/api/UPushMessageHandler;

    return-object v0
.end method

.method public getMessageNotifyApi()Lcom/umeng/message/api/UPushMessageNotifyApi;
    .locals 1

    .line 586
    invoke-static {}, Lcom/umeng/message/proguard/y;->a()Lcom/umeng/message/proguard/y;

    move-result-object v0

    return-object v0
.end method

.method public getMessageSecret()Ljava/lang/String;
    .locals 2

    .line 189
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/MessageSharedPrefs;->getMessageAppSecret()Ljava/lang/String;

    move-result-object v0

    .line 190
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 191
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    const-string v1, "UMENG_MESSAGE_SECRET"

    invoke-static {v0, v1}, Lcom/umeng/message/common/UmengMessageDeviceConfig;->getMetaData(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method public getMuteDurationSeconds()I
    .locals 1

    .line 263
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/MessageSharedPrefs;->getMuteDuration()I

    move-result v0

    return v0
.end method

.method public getNoDisturbEndHour()I
    .locals 1

    .line 246
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/MessageSharedPrefs;->getNoDisturbEndHour()I

    move-result v0

    return v0
.end method

.method public getNoDisturbEndMinute()I
    .locals 1

    .line 251
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/MessageSharedPrefs;->getNoDisturbEndMinute()I

    move-result v0

    return v0
.end method

.method public getNoDisturbStartHour()I
    .locals 1

    .line 236
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/MessageSharedPrefs;->getNoDisturbStartHour()I

    move-result v0

    return v0
.end method

.method public getNoDisturbStartMinute()I
    .locals 1

    .line 241
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/MessageSharedPrefs;->getNoDisturbStartMinute()I

    move-result v0

    return v0
.end method

.method public getNotificationChannelName()Ljava/lang/String;
    .locals 2

    .line 359
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/MessageSharedPrefs;->getNotificationChannelName()Ljava/lang/String;

    move-result-object v0

    .line 360
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "Default"

    :cond_0
    return-object v0
.end method

.method public getNotificationClickHandler()Lcom/umeng/message/api/UPushMessageHandler;
    .locals 1

    .line 159
    iget-object v0, p0, Lcom/umeng/message/proguard/p;->c:Lcom/umeng/message/api/UPushMessageHandler;

    return-object v0
.end method

.method public getNotificationOnForeground()Z
    .locals 1

    .line 275
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/MessageSharedPrefs;->getNotificationOnForeground()Z

    move-result v0

    return v0
.end method

.method public getNotificationPlayLights()I
    .locals 1

    .line 321
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/MessageSharedPrefs;->getNotificationPlayLights()I

    move-result v0

    return v0
.end method

.method public getNotificationPlaySound()I
    .locals 1

    .line 333
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/MessageSharedPrefs;->getNotificationPlaySound()I

    move-result v0

    return v0
.end method

.method public getNotificationPlayVibrate()I
    .locals 1

    .line 309
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/MessageSharedPrefs;->getNotificationPlayVibrate()I

    move-result v0

    return v0
.end method

.method public getNotificationSilenceChannelName()Ljava/lang/String;
    .locals 2

    .line 375
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/MessageSharedPrefs;->getNotificationSilenceChannelName()Ljava/lang/String;

    move-result-object v0

    .line 376
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "Silence"

    :cond_0
    return-object v0
.end method

.method public getPushIntentServiceClass()Ljava/lang/String;
    .locals 1

    .line 214
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/MessageSharedPrefs;->getPushIntentServiceClass()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRegisterCallback()Lcom/umeng/message/api/UPushRegisterCallback;
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/umeng/message/proguard/p;->h:Lcom/umeng/message/api/UPushRegisterCallback;

    return-object v0
.end method

.method public getRegistrationId()Ljava/lang/String;
    .locals 1

    .line 127
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/MessageSharedPrefs;->getDeviceToken()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getResourcePackageName()Ljava/lang/String;
    .locals 1

    .line 280
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/MessageSharedPrefs;->getResourcePackageName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTagManager()Lcom/umeng/message/tag/TagManager;
    .locals 1

    .line 164
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/tag/TagManager;->getInstance(Landroid/content/Context;)Lcom/umeng/message/tag/TagManager;

    move-result-object v0

    return-object v0
.end method

.method public isPushCheck()Z
    .locals 1

    .line 297
    iget-boolean v0, p0, Lcom/umeng/message/proguard/p;->g:Z

    return v0
.end method

.method public keepLowPowerMode(Z)V
    .locals 0

    xor-int/lit8 p1, p1, 0x1

    .line 338
    iput-boolean p1, p0, Lcom/umeng/message/proguard/p;->d:Z

    return-void
.end method

.method public onAppStart()V
    .locals 1

    .line 115
    new-instance v0, Lcom/umeng/message/proguard/p$1;

    invoke-direct {v0, p0}, Lcom/umeng/message/proguard/p$1;-><init>(Lcom/umeng/message/proguard/p;)V

    .line 122
    invoke-static {v0}, Lcom/umeng/message/proguard/c;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public register(Lcom/umeng/message/api/UPushRegisterCallback;)V
    .locals 0

    .line 73
    invoke-virtual {p0, p1}, Lcom/umeng/message/proguard/p;->setRegisterCallback(Lcom/umeng/message/api/UPushRegisterCallback;)V

    .line 74
    invoke-direct {p0}, Lcom/umeng/message/proguard/p;->c()V

    return-void
.end method

.method public setAccsHeartbeatEnable(Z)V
    .locals 0

    .line 224
    iput-boolean p1, p0, Lcom/umeng/message/proguard/p;->f:Z

    return-void
.end method

.method public setAlias(Ljava/lang/String;Ljava/lang/String;Lcom/umeng/message/api/UPushAliasCallback;)V
    .locals 1

    .line 174
    invoke-static {}, Lcom/umeng/message/UTrack;->getInstance()Lcom/umeng/message/UTrack;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/umeng/message/UTrack;->setAlias(Ljava/lang/String;Ljava/lang/String;Lcom/umeng/message/api/UPushAliasCallback;)V

    return-void
.end method

.method public setCallback(Lcom/umeng/message/api/UPushSettingCallback;)V
    .locals 0

    .line 105
    iput-object p1, p0, Lcom/umeng/message/proguard/p;->i:Lcom/umeng/message/api/UPushSettingCallback;

    return-void
.end method

.method public setDisplayNotificationNumber(I)V
    .locals 1

    .line 132
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/proguard/l;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    const/16 v0, 0xa

    if-gt p1, v0, :cond_0

    .line 133
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/umeng/message/MessageSharedPrefs;->setDisplayNotificationNumber(I)V

    :cond_0
    return-void
.end method

.method public setEnableForeground(Landroid/content/Context;Z)V
    .locals 0

    .line 347
    invoke-static {p1, p2}, Lcom/taobao/accs/client/GlobalConfig;->setEnableForground(Landroid/content/Context;Z)V

    return-void
.end method

.method public setMessageHandler(Lcom/umeng/message/api/UPushMessageHandler;)V
    .locals 0

    .line 144
    iput-object p1, p0, Lcom/umeng/message/proguard/p;->b:Lcom/umeng/message/api/UPushMessageHandler;

    return-void
.end method

.method public setMuteDurationSeconds(I)V
    .locals 1

    .line 256
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/proguard/l;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 257
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/umeng/message/MessageSharedPrefs;->setMuteDuration(I)V

    :cond_0
    return-void
.end method

.method public setNoDisturbMode(IIII)V
    .locals 1

    .line 229
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/proguard/l;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 230
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/umeng/message/MessageSharedPrefs;->setNoDisturbMode(IIII)V

    :cond_0
    return-void
.end method

.method public setNotificationChannelName(Ljava/lang/String;)V
    .locals 1

    .line 352
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/proguard/l;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 353
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/umeng/message/MessageSharedPrefs;->setNotificationChannelName(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setNotificationClickHandler(Lcom/umeng/message/api/UPushMessageHandler;)V
    .locals 0

    .line 154
    iput-object p1, p0, Lcom/umeng/message/proguard/p;->c:Lcom/umeng/message/api/UPushMessageHandler;

    return-void
.end method

.method public setNotificationOnForeground(Z)V
    .locals 1

    .line 268
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/proguard/l;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 269
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/umeng/message/MessageSharedPrefs;->setNotificationOnForeground(Z)V

    :cond_0
    return-void
.end method

.method public setNotificationPlayLights(I)V
    .locals 1

    .line 314
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/proguard/l;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 315
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/umeng/message/MessageSharedPrefs;->setNotificationPlayLights(I)V

    :cond_0
    return-void
.end method

.method public setNotificationPlaySound(I)V
    .locals 1

    .line 326
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/proguard/l;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 327
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/umeng/message/MessageSharedPrefs;->setNotificationPlaySound(I)V

    :cond_0
    return-void
.end method

.method public setNotificationPlayVibrate(I)V
    .locals 1

    .line 302
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/proguard/l;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 303
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/umeng/message/MessageSharedPrefs;->setNotificationPlayVibrate(I)V

    :cond_0
    return-void
.end method

.method public setNotificationSilenceChannelName(Ljava/lang/String;)V
    .locals 1

    .line 368
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/proguard/l;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 369
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/umeng/message/MessageSharedPrefs;->setNotificationSilenceChannelName(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setPullUpEnable(Z)V
    .locals 0

    .line 219
    iput-boolean p1, p0, Lcom/umeng/message/proguard/p;->e:Z

    return-void
.end method

.method public setPushCheck(Z)V
    .locals 0

    .line 292
    iput-boolean p1, p0, Lcom/umeng/message/proguard/p;->g:Z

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

    .line 207
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/proguard/l;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 208
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/umeng/message/MessageSharedPrefs;->setPushIntentServiceClass(Ljava/lang/Class;)V

    :cond_0
    return-void
.end method

.method public setRegisterCallback(Lcom/umeng/message/api/UPushRegisterCallback;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/umeng/message/proguard/p;->h:Lcom/umeng/message/api/UPushRegisterCallback;

    return-void
.end method

.method public setResourcePackageName(Ljava/lang/String;)V
    .locals 1

    .line 285
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/proguard/l;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 286
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/umeng/message/MessageSharedPrefs;->setResourcePackageName(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
