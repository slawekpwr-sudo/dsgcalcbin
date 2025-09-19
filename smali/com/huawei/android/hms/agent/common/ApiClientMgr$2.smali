.class Lcom/huawei/android/hms/agent/common/ApiClientMgr$2;
.super Ljava/lang/Thread;
.source "ApiClientMgr.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/huawei/android/hms/agent/common/ApiClientMgr;->startConnect()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/huawei/android/hms/agent/common/ApiClientMgr;


# direct methods
.method constructor <init>(Lcom/huawei/android/hms/agent/common/ApiClientMgr;)V
    .locals 0

    .line 350
    iput-object p1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr$2;->this$0:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 353
    invoke-super {p0}, Ljava/lang/Thread;->run()V

    .line 354
    iget-object v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr$2;->this$0:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

    invoke-virtual {v0}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->getApiClient()Lcom/huawei/hms/api/HuaweiApiClient;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "create client"

    .line 356
    invoke-static {v0}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->d(Ljava/lang/String;)V

    .line 357
    iget-object v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr$2;->this$0:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

    invoke-static {v0}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->access$200(Lcom/huawei/android/hms/agent/common/ApiClientMgr;)Lcom/huawei/hms/api/HuaweiApiClient;

    move-result-object v0

    :cond_0
    const-string v1, "connect"

    .line 360
    invoke-static {v1}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->d(Ljava/lang/String;)V

    .line 361
    iget-object v1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr$2;->this$0:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

    invoke-static {v1}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->access$600(Lcom/huawei/android/hms/agent/common/ApiClientMgr;)Landroid/os/Handler;

    move-result-object v1

    const/4 v2, 0x3

    const-wide/16 v3, 0x7530

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 362
    invoke-virtual {v0}, Lcom/huawei/hms/api/HuaweiApiClient;->connect()V

    return-void
.end method
