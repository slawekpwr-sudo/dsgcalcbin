.class public final Lcom/huawei/android/hms/agent/HMSAgent;
.super Ljava/lang/Object;
.source "HMSAgent.java"

# interfaces
.implements Lcom/huawei/android/hms/agent/common/INoProguard;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/android/hms/agent/HMSAgent$Push;,
        Lcom/huawei/android/hms/agent/HMSAgent$AgentResultCode;
    }
.end annotation


# static fields
.field public static final CURVER:Ljava/lang/String; = "020503305"

.field private static final VER_020503001:Ljava/lang/String; = "020503001"

.field private static final VER_020503002:Ljava/lang/String; = "020503002"

.field private static final VER_020503003:Ljava/lang/String; = "020503003"

.field private static final VER_020503305:Ljava/lang/String; = "020503305"

.field private static context:Landroid/content/Context;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/content/Context;
    .locals 1

    .line 32
    sget-object v0, Lcom/huawei/android/hms/agent/HMSAgent;->context:Landroid/content/Context;

    return-object v0
.end method

.method public static checkUpdate(Landroid/app/Activity;)V
    .locals 2

    const-string v0, "start checkUpdate"

    .line 225
    invoke-static {v0}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->d(Ljava/lang/String;)V

    .line 226
    sget-object v0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->INST:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

    new-instance v1, Lcom/huawei/android/hms/agent/HMSAgent$2;

    invoke-direct {v1, p0}, Lcom/huawei/android/hms/agent/HMSAgent$2;-><init>(Landroid/app/Activity;)V

    const/4 p0, 0x1

    invoke-virtual {v0, v1, p0}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->connect(Lcom/huawei/android/hms/agent/common/IClientConnectCallback;Z)V

    return-void
.end method

.method public static connect(Landroid/app/Activity;Lcom/huawei/android/hms/agent/common/handler/ConnectHandler;)V
    .locals 1

    .line 209
    sget-object p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->INST:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

    new-instance v0, Lcom/huawei/android/hms/agent/HMSAgent$1;

    invoke-direct {v0, p1}, Lcom/huawei/android/hms/agent/HMSAgent$1;-><init>(Lcom/huawei/android/hms/agent/common/handler/ConnectHandler;)V

    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->connect(Lcom/huawei/android/hms/agent/common/IClientConnectCallback;Z)V

    return-void
.end method

.method public static destroy()V
    .locals 1

    .line 197
    sget-object v0, Lcom/huawei/android/hms/agent/common/ActivityMgr;->INST:Lcom/huawei/android/hms/agent/common/ActivityMgr;

    invoke-virtual {v0}, Lcom/huawei/android/hms/agent/common/ActivityMgr;->release()V

    .line 198
    sget-object v0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->INST:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

    invoke-virtual {v0}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->release()V

    return-void
.end method

.method public static init(Landroid/app/Activity;)Z
    .locals 1

    .line 131
    sput-object p0, Lcom/huawei/android/hms/agent/HMSAgent;->context:Landroid/content/Context;

    const/4 v0, 0x0

    .line 132
    invoke-static {v0, p0}, Lcom/huawei/android/hms/agent/HMSAgent;->init(Landroid/app/Application;Landroid/app/Activity;)Z

    move-result p0

    return p0
.end method

.method public static init(Landroid/app/Application;)Z
    .locals 1

    .line 142
    sput-object p0, Lcom/huawei/android/hms/agent/HMSAgent;->context:Landroid/content/Context;

    const/4 v0, 0x0

    .line 143
    invoke-static {p0, v0}, Lcom/huawei/android/hms/agent/HMSAgent;->init(Landroid/app/Application;Landroid/app/Activity;)Z

    move-result p0

    return p0
.end method

.method public static init(Landroid/app/Application;Landroid/app/Activity;)Z
    .locals 1

    const/4 v0, 0x0

    if-nez p0, :cond_0

    if-nez p1, :cond_0

    const-string p0, "the param of method HMSAgent.init can not be null !!!"

    .line 160
    invoke-static {p0}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->e(Ljava/lang/String;)V

    return v0

    :cond_0
    if-nez p0, :cond_1

    .line 166
    invoke-virtual {p1}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object p0

    :cond_1
    if-nez p0, :cond_2

    const-string p0, "the param of method HMSAgent.init app can not be null !!!"

    .line 171
    invoke-static {p0}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->e(Ljava/lang/String;)V

    return v0

    :cond_2
    if-eqz p1, :cond_3

    .line 176
    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 p1, 0x0

    :cond_3
    const-string v0, "init HMSAgent 020503305 with hmssdkver 20503305"

    .line 180
    invoke-static {v0}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->i(Ljava/lang/String;)V

    .line 183
    sget-object v0, Lcom/huawei/android/hms/agent/common/ActivityMgr;->INST:Lcom/huawei/android/hms/agent/common/ActivityMgr;

    invoke-virtual {v0, p0, p1}, Lcom/huawei/android/hms/agent/common/ActivityMgr;->init(Landroid/app/Application;Landroid/app/Activity;)V

    .line 186
    sget-object p1, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->INST:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

    invoke-virtual {p1, p0}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->init(Landroid/app/Application;)V

    .line 188
    sput-object p0, Lcom/huawei/android/hms/agent/HMSAgent;->context:Landroid/content/Context;

    const/4 p0, 0x1

    return p0
.end method

.method public static resolveError(J)V
    .locals 2

    .line 250
    sget-object v0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->INST:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

    new-instance v1, Lcom/huawei/android/hms/agent/HMSAgent$3;

    invoke-direct {v1}, Lcom/huawei/android/hms/agent/HMSAgent$3;-><init>()V

    invoke-virtual {v0, v1}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->registerClientConnect(Lcom/huawei/android/hms/agent/common/IClientConnectCallback;)V

    .line 269
    sget-object v0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->INST:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

    long-to-int p1, p0

    invoke-virtual {v0, p1}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->resolveError(I)V

    return-void
.end method
