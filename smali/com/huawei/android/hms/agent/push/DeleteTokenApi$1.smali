.class Lcom/huawei/android/hms/agent/push/DeleteTokenApi$1;
.super Ljava/lang/Thread;
.source "DeleteTokenApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/huawei/android/hms/agent/push/DeleteTokenApi;->onConnect(ILcom/huawei/hms/api/HuaweiApiClient;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/huawei/android/hms/agent/push/DeleteTokenApi;

.field final synthetic val$client:Lcom/huawei/hms/api/HuaweiApiClient;


# direct methods
.method constructor <init>(Lcom/huawei/android/hms/agent/push/DeleteTokenApi;Lcom/huawei/hms/api/HuaweiApiClient;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/huawei/android/hms/agent/push/DeleteTokenApi$1;->this$0:Lcom/huawei/android/hms/agent/push/DeleteTokenApi;

    iput-object p2, p0, Lcom/huawei/android/hms/agent/push/DeleteTokenApi$1;->val$client:Lcom/huawei/hms/api/HuaweiApiClient;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 34
    iget-object v0, p0, Lcom/huawei/android/hms/agent/push/DeleteTokenApi$1;->this$0:Lcom/huawei/android/hms/agent/push/DeleteTokenApi;

    invoke-static {v0}, Lcom/huawei/android/hms/agent/push/DeleteTokenApi;->access$000(Lcom/huawei/android/hms/agent/push/DeleteTokenApi;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 36
    :try_start_0
    iget-object v0, p0, Lcom/huawei/android/hms/agent/push/DeleteTokenApi$1;->val$client:Lcom/huawei/hms/api/HuaweiApiClient;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->INST:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

    iget-object v1, p0, Lcom/huawei/android/hms/agent/push/DeleteTokenApi$1;->val$client:Lcom/huawei/hms/api/HuaweiApiClient;

    invoke-virtual {v0, v1}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->isConnect(Lcom/huawei/hms/api/HuaweiApiClient;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 41
    :cond_0
    sget-object v0, Lcom/huawei/hms/support/api/push/HuaweiPush;->HuaweiPushApi:Lcom/huawei/hms/support/api/push/HuaweiPushApi;

    iget-object v1, p0, Lcom/huawei/android/hms/agent/push/DeleteTokenApi$1;->val$client:Lcom/huawei/hms/api/HuaweiApiClient;

    iget-object v2, p0, Lcom/huawei/android/hms/agent/push/DeleteTokenApi$1;->this$0:Lcom/huawei/android/hms/agent/push/DeleteTokenApi;

    invoke-static {v2}, Lcom/huawei/android/hms/agent/push/DeleteTokenApi;->access$000(Lcom/huawei/android/hms/agent/push/DeleteTokenApi;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/huawei/hms/support/api/push/HuaweiPushApi;->deleteToken(Lcom/huawei/hms/support/api/client/ApiClient;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    :goto_0
    const-string v0, "client not connted"

    .line 37
    invoke-static {v0}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->e(Ljava/lang/String;)V
    :try_end_0
    .catch Lcom/huawei/hms/support/api/push/PushException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 43
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "\u5220\u9664TOKEN\u5931\u8d25:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/huawei/hms/support/api/push/PushException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->e(Ljava/lang/String;)V

    :cond_2
    :goto_1
    return-void
.end method
