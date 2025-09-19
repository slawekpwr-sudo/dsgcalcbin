.class public final Lcom/huawei/android/hms/agent/common/ApiClientMgr;
.super Ljava/lang/Object;
.source "ApiClientMgr.java"

# interfaces
.implements Lcom/huawei/hms/api/HuaweiApiClient$ConnectionCallbacks;
.implements Lcom/huawei/hms/api/HuaweiApiClient$OnConnectionFailedListener;
.implements Lcom/huawei/android/hms/agent/common/IActivityResumeCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/android/hms/agent/common/ApiClientMgr$EmptyConnectCallback;
    }
.end annotation


# static fields
.field private static final APICLIENT_CONNECT_TIMEOUT:I = 0x7530

.field private static final APICLIENT_LOCK:Ljava/lang/Object;

.field private static final APICLIENT_STARTACTIVITY_TIMEOUT:I = 0xbb8

.field private static final APICLIENT_STARTACTIVITY_TIMEOUT_HANDLE_MSG:I = 0x4

.field private static final APICLIENT_TIMEOUT_HANDLE_MSG:I = 0x3

.field private static final CALLBACK_LOCK:Ljava/lang/Object;

.field public static final INST:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

.field private static final MAX_RESOLVE_TIMES:I = 0x3

.field private static final PACKAGE_NAME_HIAPP:Ljava/lang/String; = "com.huawei.appmarket"

.field private static final STATIC_CALLBACK_LOCK:Ljava/lang/Object;

.field private static final UPDATE_OVER_ACTIVITY_CHECK_TIMEOUT:I = 0xbb8

.field private static final UPDATE_OVER_ACTIVITY_CHECK_TIMEOUT_HANDLE_MSG:I = 0x5


# instance fields
.field private allowResolveConnectError:Z

.field private apiClient:Lcom/huawei/hms/api/HuaweiApiClient;

.field private connCallbacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/android/hms/agent/common/IClientConnectCallback;",
            ">;"
        }
    .end annotation
.end field

.field private context:Landroid/content/Context;

.field private curAppPackageName:Ljava/lang/String;

.field private curLeftResolveTimes:I

.field private hasOverActivity:Z

.field private isResolving:Z

.field private resolveActivity:Lcom/huawei/hms/activity/BridgeActivity;

.field private staticCallbacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/android/hms/agent/common/IClientConnectCallback;",
            ">;"
        }
    .end annotation
.end field

.field private timeoutHandler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    new-instance v0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;

    invoke-direct {v0}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;-><init>()V

    sput-object v0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->INST:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

    .line 42
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->CALLBACK_LOCK:Ljava/lang/Object;

    .line 47
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->STATIC_CALLBACK_LOCK:Ljava/lang/Object;

    .line 52
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->APICLIENT_LOCK:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 194
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 107
    iput-boolean v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->allowResolveConnectError:Z

    .line 122
    iput-boolean v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->hasOverActivity:Z

    const/4 v0, 0x3

    .line 127
    iput v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->curLeftResolveTimes:I

    .line 132
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->connCallbacks:Ljava/util/List;

    .line 137
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->staticCallbacks:Ljava/util/List;

    .line 162
    new-instance v0, Landroid/os/Handler;

    new-instance v1, Lcom/huawei/android/hms/agent/common/ApiClientMgr$1;

    invoke-direct {v1, p0}, Lcom/huawei/android/hms/agent/common/ApiClientMgr$1;-><init>(Lcom/huawei/android/hms/agent/common/ApiClientMgr;)V

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->timeoutHandler:Landroid/os/Handler;

    return-void
.end method

.method private aSysnCallback(ILcom/huawei/android/hms/agent/common/IClientConnectCallback;)V
    .locals 1

    .line 409
    new-instance v0, Lcom/huawei/android/hms/agent/common/ApiClientMgr$3;

    invoke-direct {v0, p0, p1, p2}, Lcom/huawei/android/hms/agent/common/ApiClientMgr$3;-><init>(Lcom/huawei/android/hms/agent/common/ApiClientMgr;ILcom/huawei/android/hms/agent/common/IClientConnectCallback;)V

    .line 417
    invoke-virtual {v0}, Lcom/huawei/android/hms/agent/common/ApiClientMgr$3;->start()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/Object;
    .locals 1

    .line 27
    sget-object v0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->CALLBACK_LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$100(Lcom/huawei/android/hms/agent/common/ApiClientMgr;)Ljava/util/List;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->connCallbacks:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$200(Lcom/huawei/android/hms/agent/common/ApiClientMgr;)Lcom/huawei/hms/api/HuaweiApiClient;
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->resetApiClient()Lcom/huawei/hms/api/HuaweiApiClient;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lcom/huawei/android/hms/agent/common/ApiClientMgr;I)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->onConnectEnd(I)V

    return-void
.end method

.method static synthetic access$400(Lcom/huawei/android/hms/agent/common/ApiClientMgr;)Lcom/huawei/hms/activity/BridgeActivity;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->resolveActivity:Lcom/huawei/hms/activity/BridgeActivity;

    return-object p0
.end method

.method static synthetic access$500(Lcom/huawei/android/hms/agent/common/ApiClientMgr;)Z
    .locals 0

    .line 27
    iget-boolean p0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->hasOverActivity:Z

    return p0
.end method

.method static synthetic access$600(Lcom/huawei/android/hms/agent/common/ApiClientMgr;)Landroid/os/Handler;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->timeoutHandler:Landroid/os/Handler;

    return-object p0
.end method

.method private static disConnectClientDelay(Lcom/huawei/hms/api/HuaweiApiClient;I)V
    .locals 2

    .line 574
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/huawei/android/hms/agent/common/ApiClientMgr$4;

    invoke-direct {v1, p0}, Lcom/huawei/android/hms/agent/common/ApiClientMgr$4;-><init>(Lcom/huawei/hms/api/HuaweiApiClient;)V

    int-to-long p0, p1

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private onConnectEnd(I)V
    .locals 3

    .line 373
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "connect end:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->d(Ljava/lang/String;)V

    .line 375
    sget-object v0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->CALLBACK_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 377
    :try_start_0
    iget-object v1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->connCallbacks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/android/hms/agent/common/IClientConnectCallback;

    .line 378
    invoke-direct {p0, p1, v2}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->aSysnCallback(ILcom/huawei/android/hms/agent/common/IClientConnectCallback;)V

    goto :goto_0

    .line 380
    :cond_0
    iget-object v1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->connCallbacks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    const/4 v1, 0x0

    .line 383
    iput-boolean v1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->allowResolveConnectError:Z

    .line 384
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 386
    sget-object v1, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->STATIC_CALLBACK_LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 388
    :try_start_1
    iget-object v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->staticCallbacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/android/hms/agent/common/IClientConnectCallback;

    .line 389
    invoke-direct {p0, p1, v2}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->aSysnCallback(ILcom/huawei/android/hms/agent/common/IClientConnectCallback;)V

    goto :goto_1

    .line 391
    :cond_1
    iget-object v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->staticCallbacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 392
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 394
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "io.rong.push.intent.THIRD_PARTY_PUSH_STATE"

    .line 395
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "pushType"

    const-string v2, "HW"

    .line 396
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "action"

    const-string v2, "connect"

    .line 397
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    int-to-long v1, p1

    const-string p1, "resultCode"

    .line 398
    invoke-virtual {v0, p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 399
    iget-object p1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->context:Landroid/content/Context;

    invoke-virtual {p1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void

    :catchall_0
    move-exception p1

    .line 392
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1

    :catchall_1
    move-exception p1

    .line 384
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1
.end method

.method private resetApiClient()Lcom/huawei/hms/api/HuaweiApiClient;
    .locals 3

    .line 286
    sget-object v0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->APICLIENT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 287
    :try_start_0
    iget-object v1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->apiClient:Lcom/huawei/hms/api/HuaweiApiClient;

    if-eqz v1, :cond_0

    .line 289
    iget-object v1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->apiClient:Lcom/huawei/hms/api/HuaweiApiClient;

    const v2, 0xea60

    invoke-static {v1, v2}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->disConnectClientDelay(Lcom/huawei/hms/api/HuaweiApiClient;I)V

    :cond_0
    const-string v1, "reset client"

    .line 292
    invoke-static {v1}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->d(Ljava/lang/String;)V

    .line 296
    new-instance v1, Lcom/huawei/hms/api/HuaweiApiClient$Builder;

    iget-object v2, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/huawei/hms/api/HuaweiApiClient$Builder;-><init>(Landroid/content/Context;)V

    sget-object v2, Lcom/huawei/hms/support/api/push/HuaweiPush;->PUSH_API:Lcom/huawei/hms/api/Api;

    .line 297
    invoke-virtual {v1, v2}, Lcom/huawei/hms/api/HuaweiApiClient$Builder;->addApi(Lcom/huawei/hms/api/Api;)Lcom/huawei/hms/api/HuaweiApiClient$Builder;

    move-result-object v1

    sget-object v2, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->INST:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

    .line 298
    invoke-virtual {v1, v2}, Lcom/huawei/hms/api/HuaweiApiClient$Builder;->addConnectionCallbacks(Lcom/huawei/hms/api/HuaweiApiClient$ConnectionCallbacks;)Lcom/huawei/hms/api/HuaweiApiClient$Builder;

    move-result-object v1

    sget-object v2, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->INST:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

    .line 299
    invoke-virtual {v1, v2}, Lcom/huawei/hms/api/HuaweiApiClient$Builder;->addOnConnectionFailedListener(Lcom/huawei/hms/api/HuaweiApiClient$OnConnectionFailedListener;)Lcom/huawei/hms/api/HuaweiApiClient$Builder;

    move-result-object v1

    .line 300
    invoke-virtual {v1}, Lcom/huawei/hms/api/HuaweiApiClient$Builder;->build()Lcom/huawei/hms/api/HuaweiApiClient;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->apiClient:Lcom/huawei/hms/api/HuaweiApiClient;

    .line 301
    iget-object v1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->apiClient:Lcom/huawei/hms/api/HuaweiApiClient;

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    .line 302
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private startConnect()V
    .locals 1

    .line 347
    iget v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->curLeftResolveTimes:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->curLeftResolveTimes:I

    const-string v0, "start thread to connect"

    .line 349
    invoke-static {v0}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->d(Ljava/lang/String;)V

    .line 350
    new-instance v0, Lcom/huawei/android/hms/agent/common/ApiClientMgr$2;

    invoke-direct {v0, p0}, Lcom/huawei/android/hms/agent/common/ApiClientMgr$2;-><init>(Lcom/huawei/android/hms/agent/common/ApiClientMgr;)V

    .line 364
    invoke-virtual {v0}, Lcom/huawei/android/hms/agent/common/ApiClientMgr$2;->start()V

    return-void
.end method


# virtual methods
.method public connect(Lcom/huawei/android/hms/agent/common/IClientConnectCallback;Z)V
    .locals 4

    .line 312
    iget-object v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->context:Landroid/content/Context;

    if-nez v0, :cond_0

    const/16 p2, -0x3e8

    const/4 v0, 0x0

    .line 313
    invoke-interface {p1, p2, v0}, Lcom/huawei/android/hms/agent/common/IClientConnectCallback;->onConnect(ILcom/huawei/hms/api/HuaweiApiClient;)V

    return-void

    .line 316
    :cond_0
    invoke-virtual {p0}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->getApiClient()Lcom/huawei/hms/api/HuaweiApiClient;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 318
    invoke-virtual {v0}, Lcom/huawei/hms/api/HuaweiApiClient;->isConnected()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string p2, "client is valid"

    .line 319
    invoke-static {p2}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->d(Ljava/lang/String;)V

    .line 320
    invoke-interface {p1, v1, v0}, Lcom/huawei/android/hms/agent/common/IClientConnectCallback;->onConnect(ILcom/huawei/hms/api/HuaweiApiClient;)V

    return-void

    .line 324
    :cond_1
    sget-object v0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->CALLBACK_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 325
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "client is invalid\uff1asize="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->connCallbacks:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->d(Ljava/lang/String;)V

    .line 326
    iget-boolean v2, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->allowResolveConnectError:Z

    if-nez v2, :cond_2

    if-eqz p2, :cond_3

    :cond_2
    const/4 v1, 0x1

    :cond_3
    iput-boolean v1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->allowResolveConnectError:Z

    .line 327
    iget-object p2, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->connCallbacks:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_4

    .line 328
    iget-object p2, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->connCallbacks:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x3

    .line 331
    iput p1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->curLeftResolveTimes:I

    .line 333
    invoke-direct {p0}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->startConnect()V

    goto :goto_0

    .line 335
    :cond_4
    iget-object p2, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->connCallbacks:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 337
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public getApiClient()Lcom/huawei/hms/api/HuaweiApiClient;
    .locals 2

    .line 242
    sget-object v0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->APICLIENT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 243
    :try_start_0
    iget-object v1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->apiClient:Lcom/huawei/hms/api/HuaweiApiClient;

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    .line 244
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public init(Landroid/app/Application;)V
    .locals 1

    const-string v0, "init"

    .line 204
    invoke-static {v0}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->d(Ljava/lang/String;)V

    .line 207
    invoke-virtual {p1}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->context:Landroid/content/Context;

    .line 210
    invoke-virtual {p1}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->curAppPackageName:Ljava/lang/String;

    .line 213
    sget-object p1, Lcom/huawei/android/hms/agent/common/ActivityMgr;->INST:Lcom/huawei/android/hms/agent/common/ActivityMgr;

    invoke-virtual {p1, p0}, Lcom/huawei/android/hms/agent/common/ActivityMgr;->unRegisterActivitResumeEvent(Lcom/huawei/android/hms/agent/common/IActivityResumeCallback;)V

    .line 214
    sget-object p1, Lcom/huawei/android/hms/agent/common/ActivityMgr;->INST:Lcom/huawei/android/hms/agent/common/ActivityMgr;

    invoke-virtual {p1, p0}, Lcom/huawei/android/hms/agent/common/ActivityMgr;->registerActivitResumeEvent(Lcom/huawei/android/hms/agent/common/IActivityResumeCallback;)V

    return-void
.end method

.method public isConnect(Lcom/huawei/hms/api/HuaweiApiClient;)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 254
    invoke-virtual {p1}, Lcom/huawei/hms/api/HuaweiApiClient;->isConnected()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method onActivityLunched()V
    .locals 2

    const-string v0, "resolve onActivityLunched"

    .line 470
    invoke-static {v0}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->d(Ljava/lang/String;)V

    .line 472
    iget-object v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->timeoutHandler:Landroid/os/Handler;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    const/4 v0, 0x1

    .line 473
    iput-boolean v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->isResolving:Z

    return-void
.end method

.method public onActivityResume(Landroid/app/Activity;)V
    .locals 3

    .line 429
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "is resolving:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->isResolving:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->d(Ljava/lang/String;)V

    .line 430
    iget-boolean v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->isResolving:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->curAppPackageName:Ljava/lang/String;

    const-string v1, "com.huawei.appmarket"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 431
    instance-of v0, p1, Lcom/huawei/hms/activity/BridgeActivity;

    if-eqz v0, :cond_0

    .line 432
    check-cast p1, Lcom/huawei/hms/activity/BridgeActivity;

    iput-object p1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->resolveActivity:Lcom/huawei/hms/activity/BridgeActivity;

    const/4 p1, 0x0

    .line 433
    iput-boolean p1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->hasOverActivity:Z

    .line 434
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "received bridgeActivity:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->resolveActivity:Lcom/huawei/hms/activity/BridgeActivity;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->d(Ljava/lang/String;)V

    goto :goto_0

    .line 435
    :cond_0
    iget-object p1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->resolveActivity:Lcom/huawei/hms/activity/BridgeActivity;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/huawei/hms/activity/BridgeActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_1

    const/4 p1, 0x1

    .line 436
    iput-boolean p1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->hasOverActivity:Z

    .line 437
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "received other Activity:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->resolveActivity:Lcom/huawei/hms/activity/BridgeActivity;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->d(Ljava/lang/String;)V

    .line 439
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->timeoutHandler:Landroid/os/Handler;

    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 440
    iget-object p1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->timeoutHandler:Landroid/os/Handler;

    const-wide/16 v1, 0xbb8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_2
    return-void
.end method

.method public onConnected()V
    .locals 2

    const-string v0, "connect success"

    .line 481
    invoke-static {v0}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->d(Ljava/lang/String;)V

    .line 482
    iget-object v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->timeoutHandler:Landroid/os/Handler;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    const/4 v0, 0x0

    .line 483
    invoke-direct {p0, v0}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->onConnectEnd(I)V

    return-void
.end method

.method public onConnectionFailed(Lcom/huawei/hms/api/ConnectionResult;)V
    .locals 5

    .line 506
    iget-object v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->timeoutHandler:Landroid/os/Handler;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    if-nez p1, :cond_0

    const-string p1, "result is null"

    .line 509
    invoke-static {p1}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->e(Ljava/lang/String;)V

    const/16 p1, -0x3ea

    .line 510
    invoke-direct {p0, p1}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->onConnectEnd(I)V

    return-void

    .line 514
    :cond_0
    invoke-virtual {p1}, Lcom/huawei/hms/api/ConnectionResult;->getErrorCode()I

    move-result p1

    .line 515
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "errCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " allowResolve="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->allowResolveConnectError:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->d(Ljava/lang/String;)V

    .line 517
    invoke-static {}, Lcom/huawei/hms/api/HuaweiApiAvailability;->getInstance()Lcom/huawei/hms/api/HuaweiApiAvailability;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/hms/api/HuaweiApiAvailability;->isUserResolvableError(I)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->allowResolveConnectError:Z

    if-eqz v0, :cond_2

    .line 518
    sget-object v0, Lcom/huawei/android/hms/agent/common/ActivityMgr;->INST:Lcom/huawei/android/hms/agent/common/ActivityMgr;

    invoke-virtual {v0}, Lcom/huawei/android/hms/agent/common/ActivityMgr;->getLastActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 521
    :try_start_0
    iget-object v1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->timeoutHandler:Landroid/os/Handler;

    const/4 v2, 0x4

    const-wide/16 v3, 0xbb8

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 522
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/huawei/android/hms/agent/common/HMSAgentActivity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "HMSConnectionErrorCode"

    .line 523
    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 524
    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 527
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "start HMSAgentActivity exception:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->e(Ljava/lang/String;)V

    const/16 p1, -0x3ec

    .line 528
    invoke-direct {p0, p1}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->onConnectEnd(I)V

    return-void

    :cond_1
    const-string p1, "no activity"

    .line 533
    invoke-static {p1}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->d(Ljava/lang/String;)V

    const/16 p1, -0x3e9

    .line 534
    invoke-direct {p0, p1}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->onConnectEnd(I)V

    return-void

    .line 541
    :cond_2
    invoke-direct {p0, p1}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->onConnectEnd(I)V

    return-void
.end method

.method public onConnectionSuspended(I)V
    .locals 2

    const-string p1, "connect suspended"

    .line 495
    invoke-static {p1}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->d(Ljava/lang/String;)V

    .line 496
    new-instance p1, Lcom/huawei/android/hms/agent/common/ApiClientMgr$EmptyConnectCallback;

    const-string v0, "onConnectionSuspended try end:"

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, Lcom/huawei/android/hms/agent/common/ApiClientMgr$EmptyConnectCallback;-><init>(Ljava/lang/String;Lcom/huawei/android/hms/agent/common/ApiClientMgr$1;)V

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->connect(Lcom/huawei/android/hms/agent/common/IClientConnectCallback;Z)V

    return-void
.end method

.method onResolveErrorRst(I)V
    .locals 2

    .line 450
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "result="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->d(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 451
    iput-boolean v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->isResolving:Z

    const/4 v1, 0x0

    .line 452
    iput-object v1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->resolveActivity:Lcom/huawei/hms/activity/BridgeActivity;

    .line 453
    iput-boolean v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->hasOverActivity:Z

    if-nez p1, :cond_0

    .line 456
    invoke-virtual {p0}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->getApiClient()Lcom/huawei/hms/api/HuaweiApiClient;

    move-result-object v0

    .line 457
    invoke-virtual {v0}, Lcom/huawei/hms/api/HuaweiApiClient;->isConnecting()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/huawei/hms/api/HuaweiApiClient;->isConnected()Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->curLeftResolveTimes:I

    if-lez v0, :cond_0

    .line 458
    invoke-direct {p0}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->startConnect()V

    return-void

    .line 463
    :cond_0
    invoke-direct {p0, p1}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->onConnectEnd(I)V

    return-void
.end method

.method public registerClientConnect(Lcom/huawei/android/hms/agent/common/IClientConnectCallback;)V
    .locals 2

    .line 263
    sget-object v0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->STATIC_CALLBACK_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 264
    :try_start_0
    iget-object v1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->staticCallbacks:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 265
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public release()V
    .locals 2

    const-string v0, "release"

    .line 221
    invoke-static {v0}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->d(Ljava/lang/String;)V

    .line 222
    invoke-virtual {p0}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->getApiClient()Lcom/huawei/hms/api/HuaweiApiClient;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 224
    invoke-virtual {v0}, Lcom/huawei/hms/api/HuaweiApiClient;->disconnect()V

    .line 227
    :cond_0
    sget-object v0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->STATIC_CALLBACK_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 228
    :try_start_0
    iget-object v1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->staticCallbacks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 229
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 231
    sget-object v1, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->CALLBACK_LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 232
    :try_start_1
    iget-object v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->connCallbacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 233
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :catchall_1
    move-exception v1

    .line 229
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method

.method public removeClientConnectCallback(Lcom/huawei/android/hms/agent/common/IClientConnectCallback;)V
    .locals 2

    .line 274
    sget-object v0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->STATIC_CALLBACK_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 275
    :try_start_0
    iget-object v1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->staticCallbacks:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 276
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public resolveError(I)V
    .locals 5

    .line 550
    invoke-static {}, Lcom/huawei/hms/api/HuaweiApiAvailability;->getInstance()Lcom/huawei/hms/api/HuaweiApiAvailability;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/hms/api/HuaweiApiAvailability;->isUserResolvableError(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 551
    sget-object v0, Lcom/huawei/android/hms/agent/common/ActivityMgr;->INST:Lcom/huawei/android/hms/agent/common/ActivityMgr;

    invoke-virtual {v0}, Lcom/huawei/android/hms/agent/common/ActivityMgr;->getLastActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 554
    :try_start_0
    iget-object v1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->timeoutHandler:Landroid/os/Handler;

    const/4 v2, 0x4

    const-wide/16 v3, 0xbb8

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 555
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/huawei/android/hms/agent/common/HMSAgentActivity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "HMSConnectionErrorCode"

    .line 556
    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 557
    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 560
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "start HMSAgentActivity exception:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->e(Ljava/lang/String;)V

    const/16 p1, -0x3ec

    .line 561
    invoke-direct {p0, p1}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->onConnectEnd(I)V

    return-void

    :cond_0
    const-string p1, "no activity"

    .line 566
    invoke-static {p1}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->d(Ljava/lang/String;)V

    const/16 p1, -0x3e9

    .line 567
    invoke-direct {p0, p1}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->onConnectEnd(I)V

    :cond_1
    return-void
.end method
