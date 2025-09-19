.class Lcom/huawei/android/hms/agent/push/EnableReceiveNormalMsgApi$1;
.super Ljava/lang/Thread;
.source "EnableReceiveNormalMsgApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/huawei/android/hms/agent/push/EnableReceiveNormalMsgApi;->onConnect(ILcom/huawei/hms/api/HuaweiApiClient;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/huawei/android/hms/agent/push/EnableReceiveNormalMsgApi;

.field final synthetic val$client:Lcom/huawei/hms/api/HuaweiApiClient;


# direct methods
.method constructor <init>(Lcom/huawei/android/hms/agent/push/EnableReceiveNormalMsgApi;Lcom/huawei/hms/api/HuaweiApiClient;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/huawei/android/hms/agent/push/EnableReceiveNormalMsgApi$1;->this$0:Lcom/huawei/android/hms/agent/push/EnableReceiveNormalMsgApi;

    iput-object p2, p0, Lcom/huawei/android/hms/agent/push/EnableReceiveNormalMsgApi$1;->val$client:Lcom/huawei/hms/api/HuaweiApiClient;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 30
    iget-object v0, p0, Lcom/huawei/android/hms/agent/push/EnableReceiveNormalMsgApi$1;->val$client:Lcom/huawei/hms/api/HuaweiApiClient;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->INST:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

    iget-object v1, p0, Lcom/huawei/android/hms/agent/push/EnableReceiveNormalMsgApi$1;->val$client:Lcom/huawei/hms/api/HuaweiApiClient;

    invoke-virtual {v0, v1}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->isConnect(Lcom/huawei/hms/api/HuaweiApiClient;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 36
    :cond_0
    sget-object v0, Lcom/huawei/hms/support/api/push/HuaweiPush;->HuaweiPushApi:Lcom/huawei/hms/support/api/push/HuaweiPushApi;

    iget-object v1, p0, Lcom/huawei/android/hms/agent/push/EnableReceiveNormalMsgApi$1;->val$client:Lcom/huawei/hms/api/HuaweiApiClient;

    iget-object v2, p0, Lcom/huawei/android/hms/agent/push/EnableReceiveNormalMsgApi$1;->this$0:Lcom/huawei/android/hms/agent/push/EnableReceiveNormalMsgApi;

    iget-boolean v2, v2, Lcom/huawei/android/hms/agent/push/EnableReceiveNormalMsgApi;->enable:Z

    invoke-interface {v0, v1, v2}, Lcom/huawei/hms/support/api/push/HuaweiPushApi;->enableReceiveNormalMsg(Lcom/huawei/hms/support/api/client/ApiClient;Z)V

    return-void

    :cond_1
    :goto_0
    const-string v0, "client not connted"

    .line 31
    invoke-static {v0}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->e(Ljava/lang/String;)V

    return-void
.end method
