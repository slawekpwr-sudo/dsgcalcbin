.class public Lcom/huawei/android/hms/agent/push/GetTokenApi;
.super Lcom/huawei/android/hms/agent/common/BaseApiAgent;
.source "GetTokenApi.java"


# static fields
.field private static final MAX_RETRY_TIMES:I = 0x1


# instance fields
.field private handler:Lcom/huawei/android/hms/agent/push/handler/GetTokenHandler;

.field private retryTimes:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 19
    invoke-direct {p0}, Lcom/huawei/android/hms/agent/common/BaseApiAgent;-><init>()V

    const/4 v0, 0x1

    .line 34
    iput v0, p0, Lcom/huawei/android/hms/agent/push/GetTokenApi;->retryTimes:I

    return-void
.end method

.method static synthetic access$000(Lcom/huawei/android/hms/agent/push/GetTokenApi;)I
    .locals 0

    .line 19
    iget p0, p0, Lcom/huawei/android/hms/agent/push/GetTokenApi;->retryTimes:I

    return p0
.end method

.method static synthetic access$010(Lcom/huawei/android/hms/agent/push/GetTokenApi;)I
    .locals 2

    .line 19
    iget v0, p0, Lcom/huawei/android/hms/agent/push/GetTokenApi;->retryTimes:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lcom/huawei/android/hms/agent/push/GetTokenApi;->retryTimes:I

    return v0
.end method

.method static synthetic access$100(Lcom/huawei/android/hms/agent/push/GetTokenApi;)V
    .locals 0

    .line 19
    invoke-virtual {p0}, Lcom/huawei/android/hms/agent/push/GetTokenApi;->connect()V

    return-void
.end method


# virtual methods
.method public getToken(Lcom/huawei/android/hms/agent/push/handler/GetTokenHandler;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lcom/huawei/android/hms/agent/push/GetTokenApi;->handler:Lcom/huawei/android/hms/agent/push/handler/GetTokenHandler;

    const/4 p1, 0x1

    .line 104
    iput p1, p0, Lcom/huawei/android/hms/agent/push/GetTokenApi;->retryTimes:I

    .line 105
    invoke-virtual {p0}, Lcom/huawei/android/hms/agent/push/GetTokenApi;->connect()V

    return-void
.end method

.method public onConnect(ILcom/huawei/hms/api/HuaweiApiClient;)V
    .locals 1

    if-eqz p2, :cond_1

    .line 44
    sget-object v0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->INST:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

    invoke-virtual {v0, p2}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->isConnect(Lcom/huawei/hms/api/HuaweiApiClient;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 50
    :cond_0
    sget-object p1, Lcom/huawei/hms/support/api/push/HuaweiPush;->HuaweiPushApi:Lcom/huawei/hms/support/api/push/HuaweiPushApi;

    invoke-interface {p1, p2}, Lcom/huawei/hms/support/api/push/HuaweiPushApi;->getToken(Lcom/huawei/hms/support/api/client/ApiClient;)Lcom/huawei/hms/support/api/client/PendingResult;

    move-result-object p1

    .line 51
    new-instance p2, Lcom/huawei/android/hms/agent/push/GetTokenApi$1;

    invoke-direct {p2, p0}, Lcom/huawei/android/hms/agent/push/GetTokenApi$1;-><init>(Lcom/huawei/android/hms/agent/push/GetTokenApi;)V

    invoke-virtual {p1, p2}, Lcom/huawei/hms/support/api/client/PendingResult;->setResultCallback(Lcom/huawei/hms/support/api/client/ResultCallback;)V

    return-void

    :cond_1
    :goto_0
    const-string p2, "client not connted"

    .line 45
    invoke-static {p2}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->e(Ljava/lang/String;)V

    const/4 p2, 0x0

    .line 46
    invoke-virtual {p0, p1, p2}, Lcom/huawei/android/hms/agent/push/GetTokenApi;->onPushTokenResult(ILcom/huawei/hms/support/api/push/TokenResult;)V

    return-void
.end method

.method onPushTokenResult(ILcom/huawei/hms/support/api/push/TokenResult;)V
    .locals 2

    .line 89
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "callback="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/huawei/android/hms/agent/push/GetTokenApi;->handler:Lcom/huawei/android/hms/agent/push/handler/GetTokenHandler;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " retCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->d(Ljava/lang/String;)V

    .line 90
    iget-object v0, p0, Lcom/huawei/android/hms/agent/push/GetTokenApi;->handler:Lcom/huawei/android/hms/agent/push/handler/GetTokenHandler;

    if-eqz v0, :cond_0

    .line 91
    invoke-interface {v0, p1, p2}, Lcom/huawei/android/hms/agent/push/handler/GetTokenHandler;->onResult(ILcom/huawei/hms/support/api/push/TokenResult;)V

    const/4 p1, 0x0

    .line 92
    iput-object p1, p0, Lcom/huawei/android/hms/agent/push/GetTokenApi;->handler:Lcom/huawei/android/hms/agent/push/handler/GetTokenHandler;

    :cond_0
    const/4 p1, 0x1

    .line 94
    iput p1, p0, Lcom/huawei/android/hms/agent/push/GetTokenApi;->retryTimes:I

    return-void
.end method
