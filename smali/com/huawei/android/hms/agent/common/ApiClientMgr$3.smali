.class Lcom/huawei/android/hms/agent/common/ApiClientMgr$3;
.super Ljava/lang/Thread;
.source "ApiClientMgr.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/huawei/android/hms/agent/common/ApiClientMgr;->aSysnCallback(ILcom/huawei/android/hms/agent/common/IClientConnectCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

.field final synthetic val$callback:Lcom/huawei/android/hms/agent/common/IClientConnectCallback;

.field final synthetic val$rstCode:I


# direct methods
.method constructor <init>(Lcom/huawei/android/hms/agent/common/ApiClientMgr;ILcom/huawei/android/hms/agent/common/IClientConnectCallback;)V
    .locals 0

    .line 409
    iput-object p1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr$3;->this$0:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

    iput p2, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr$3;->val$rstCode:I

    iput-object p3, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr$3;->val$callback:Lcom/huawei/android/hms/agent/common/IClientConnectCallback;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 412
    invoke-super {p0}, Ljava/lang/Thread;->run()V

    .line 413
    iget-object v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr$3;->this$0:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

    invoke-virtual {v0}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->getApiClient()Lcom/huawei/hms/api/HuaweiApiClient;

    move-result-object v0

    .line 414
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "callback connect: rst="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr$3;->val$rstCode:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " apiClient="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->d(Ljava/lang/String;)V

    .line 415
    iget-object v1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr$3;->val$callback:Lcom/huawei/android/hms/agent/common/IClientConnectCallback;

    iget v2, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr$3;->val$rstCode:I

    invoke-interface {v1, v2, v0}, Lcom/huawei/android/hms/agent/common/IClientConnectCallback;->onConnect(ILcom/huawei/hms/api/HuaweiApiClient;)V

    return-void
.end method
