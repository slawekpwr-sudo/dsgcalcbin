.class Lcom/huawei/android/hms/agent/push/GetTokenApi$1;
.super Ljava/lang/Object;
.source "GetTokenApi.java"

# interfaces
.implements Lcom/huawei/hms/support/api/client/ResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/huawei/android/hms/agent/push/GetTokenApi;->onConnect(ILcom/huawei/hms/api/HuaweiApiClient;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/hms/support/api/client/ResultCallback<",
        "Lcom/huawei/hms/support/api/push/TokenResult;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/huawei/android/hms/agent/push/GetTokenApi;


# direct methods
.method constructor <init>(Lcom/huawei/android/hms/agent/push/GetTokenApi;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/huawei/android/hms/agent/push/GetTokenApi$1;->this$0:Lcom/huawei/android/hms/agent/push/GetTokenApi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Lcom/huawei/hms/support/api/push/TokenResult;)V
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    const-string p1, "result is null"

    .line 55
    invoke-static {p1}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->e(Ljava/lang/String;)V

    .line 56
    iget-object p1, p0, Lcom/huawei/android/hms/agent/push/GetTokenApi$1;->this$0:Lcom/huawei/android/hms/agent/push/GetTokenApi;

    const/16 v1, -0x3ea

    invoke-virtual {p1, v1, v0}, Lcom/huawei/android/hms/agent/push/GetTokenApi;->onPushTokenResult(ILcom/huawei/hms/support/api/push/TokenResult;)V

    return-void

    .line 60
    :cond_0
    invoke-virtual {p1}, Lcom/huawei/hms/support/api/push/TokenResult;->getStatus()Lcom/huawei/hms/support/api/client/Status;

    move-result-object v1

    if-nez v1, :cond_1

    const-string p1, "status is null"

    .line 62
    invoke-static {p1}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->e(Ljava/lang/String;)V

    .line 63
    iget-object p1, p0, Lcom/huawei/android/hms/agent/push/GetTokenApi$1;->this$0:Lcom/huawei/android/hms/agent/push/GetTokenApi;

    const/16 v1, -0x3eb

    invoke-virtual {p1, v1, v0}, Lcom/huawei/android/hms/agent/push/GetTokenApi;->onPushTokenResult(ILcom/huawei/hms/support/api/push/TokenResult;)V

    return-void

    .line 67
    :cond_1
    invoke-virtual {v1}, Lcom/huawei/hms/support/api/client/Status;->getStatusCode()I

    move-result v0

    .line 68
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "rstCode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->d(Ljava/lang/String;)V

    const v1, 0x3611c81e

    if-eq v0, v1, :cond_2

    const v1, 0x3611c81b

    if-ne v0, v1, :cond_3

    .line 70
    :cond_2
    iget-object v1, p0, Lcom/huawei/android/hms/agent/push/GetTokenApi$1;->this$0:Lcom/huawei/android/hms/agent/push/GetTokenApi;

    .line 71
    invoke-static {v1}, Lcom/huawei/android/hms/agent/push/GetTokenApi;->access$000(Lcom/huawei/android/hms/agent/push/GetTokenApi;)I

    move-result v1

    if-lez v1, :cond_3

    .line 72
    iget-object p1, p0, Lcom/huawei/android/hms/agent/push/GetTokenApi$1;->this$0:Lcom/huawei/android/hms/agent/push/GetTokenApi;

    invoke-static {p1}, Lcom/huawei/android/hms/agent/push/GetTokenApi;->access$010(Lcom/huawei/android/hms/agent/push/GetTokenApi;)I

    .line 73
    iget-object p1, p0, Lcom/huawei/android/hms/agent/push/GetTokenApi$1;->this$0:Lcom/huawei/android/hms/agent/push/GetTokenApi;

    invoke-static {p1}, Lcom/huawei/android/hms/agent/push/GetTokenApi;->access$100(Lcom/huawei/android/hms/agent/push/GetTokenApi;)V

    goto :goto_0

    .line 75
    :cond_3
    iget-object v1, p0, Lcom/huawei/android/hms/agent/push/GetTokenApi$1;->this$0:Lcom/huawei/android/hms/agent/push/GetTokenApi;

    invoke-virtual {v1, v0, p1}, Lcom/huawei/android/hms/agent/push/GetTokenApi;->onPushTokenResult(ILcom/huawei/hms/support/api/push/TokenResult;)V

    :goto_0
    return-void
.end method

.method public bridge synthetic onResult(Ljava/lang/Object;)V
    .locals 0

    .line 51
    check-cast p1, Lcom/huawei/hms/support/api/push/TokenResult;

    invoke-virtual {p0, p1}, Lcom/huawei/android/hms/agent/push/GetTokenApi$1;->onResult(Lcom/huawei/hms/support/api/push/TokenResult;)V

    return-void
.end method
