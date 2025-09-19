.class public Lcom/umeng/message/proguard/r;
.super Ljava/lang/Object;
.source "UPushSdk.java"


# static fields
.field private static a:Landroid/app/Application;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Lcom/umeng/message/api/UPushApi;
    .locals 1

    .line 83
    invoke-static {}, Lcom/umeng/message/proguard/p;->a()Lcom/umeng/message/api/UPushApi;

    move-result-object v0

    return-object v0
.end method

.method public static a(Landroid/content/Context;)V
    .locals 1

    if-eqz p0, :cond_1

    .line 77
    sget-object v0, Lcom/umeng/message/proguard/r;->a:Landroid/app/Application;

    if-nez v0, :cond_0

    .line 78
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    check-cast p0, Landroid/app/Application;

    sput-object p0, Lcom/umeng/message/proguard/r;->a:Landroid/app/Application;

    :cond_0
    return-void

    .line 75
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "context can\'t be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    const-string v0, "default"

    if-eqz p0, :cond_2

    .line 31
    :try_start_0
    invoke-static {p0}, Lcom/umeng/message/proguard/r;->a(Landroid/content/Context;)V

    .line 32
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 35
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 38
    sget-object v1, Lcom/umeng/message/proguard/r;->a:Landroid/app/Application;

    invoke-static {v1}, Lcom/umeng/message/proguard/l;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 40
    new-instance v2, Lcom/umeng/message/proguard/r$1;

    invoke-direct {v2, v1}, Lcom/umeng/message/proguard/r$1;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/taobao/accs/client/GlobalConfig;->setCurrProcessNameImpl(Lcom/taobao/accs/IProcessName;)V

    .line 47
    invoke-static {v1}, Lanet/channel/GlobalAppRuntimeInfo;->setCurrentProcess(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 49
    invoke-static {v1}, Lanet/channel/AwcnConfig;->setWifiInfoEnable(Z)V

    const/4 v2, 0x1

    .line 51
    invoke-static {v2}, Lanet/channel/strategy/dispatch/AmdcRuntimeInfo;->setForceHttps(Z)V

    const-string v3, "amdcopen.m.taobao.com"

    const-string v4, "amdc.wapa.taobao.com"

    const-string v5, "amdc.taobao.net"

    .line 52
    filled-new-array {v3, v4, v5}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lanet/channel/strategy/dispatch/DispatchConstants;->setAmdcServerDomain([Ljava/lang/String;)V

    const/4 v3, 0x3

    new-array v3, v3, [[Ljava/lang/String;

    const-string v4, "106.11.61.135"

    const-string v5, "106.11.61.137"

    .line 54
    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v1

    const/4 v1, 0x0

    aput-object v1, v3, v2

    const/4 v2, 0x2

    aput-object v1, v3, v2

    invoke-static {v3}, Lanet/channel/strategy/dispatch/DispatchConstants;->setAmdcServerFixIp([[Ljava/lang/String;)V

    .line 57
    new-instance v1, Lcom/taobao/accs/AccsClientConfig$Builder;

    invoke-direct {v1}, Lcom/taobao/accs/AccsClientConfig$Builder;-><init>()V

    .line 58
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "umeng:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/taobao/accs/AccsClientConfig$Builder;->setAppKey(Ljava/lang/String;)Lcom/taobao/accs/AccsClientConfig$Builder;

    .line 59
    invoke-virtual {v1, p2}, Lcom/taobao/accs/AccsClientConfig$Builder;->setAppSecret(Ljava/lang/String;)Lcom/taobao/accs/AccsClientConfig$Builder;

    const-string/jumbo p1, "umengacs.m.taobao.com"

    .line 60
    invoke-virtual {v1, p1}, Lcom/taobao/accs/AccsClientConfig$Builder;->setInappHost(Ljava/lang/String;)Lcom/taobao/accs/AccsClientConfig$Builder;

    move-result-object p1

    const/16 p2, 0xb

    .line 61
    invoke-virtual {p1, p2}, Lcom/taobao/accs/AccsClientConfig$Builder;->setInappPubKey(I)Lcom/taobao/accs/AccsClientConfig$Builder;

    move-result-object p1

    const-string/jumbo v2, "umengjmacs.m.taobao.com"

    .line 62
    invoke-virtual {p1, v2}, Lcom/taobao/accs/AccsClientConfig$Builder;->setChannelHost(Ljava/lang/String;)Lcom/taobao/accs/AccsClientConfig$Builder;

    move-result-object p1

    .line 63
    invoke-virtual {p1, p2}, Lcom/taobao/accs/AccsClientConfig$Builder;->setChannelPubKey(I)Lcom/taobao/accs/AccsClientConfig$Builder;

    .line 64
    invoke-virtual {v1, v0}, Lcom/taobao/accs/AccsClientConfig$Builder;->setTag(Ljava/lang/String;)Lcom/taobao/accs/AccsClientConfig$Builder;

    .line 65
    invoke-virtual {v1}, Lcom/taobao/accs/AccsClientConfig$Builder;->build()Lcom/taobao/accs/AccsClientConfig;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/taobao/accs/ACCSClient;->init(Landroid/content/Context;Lcom/taobao/accs/AccsClientConfig;)Ljava/lang/String;

    .line 66
    invoke-static {p0, v0}, Lcom/taobao/agoo/TaobaoRegister;->setAccsConfigTag(Landroid/content/Context;Ljava/lang/String;)V

    .line 67
    invoke-static {}, Lcom/umeng/message/proguard/o;->a()Lcom/umeng/message/proguard/o;

    move-result-object p0

    sget-object p1, Lcom/umeng/message/proguard/r;->a:Landroid/app/Application;

    invoke-virtual {p0, p1}, Lcom/umeng/message/proguard/o;->a(Landroid/app/Application;)V

    goto :goto_1

    .line 36
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "secret can\'t be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 33
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "appkey can\'t be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0

    .line 29
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "context can\'t be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 69
    :goto_0
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    return-void
.end method

.method public static b()Landroid/content/Context;
    .locals 2

    .line 87
    sget-object v0, Lcom/umeng/message/proguard/r;->a:Landroid/app/Application;

    if-eqz v0, :cond_0

    return-object v0

    .line 90
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "u-push context is null! make sure PushAgent.setup(...) be called in Application.onCreate()."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
