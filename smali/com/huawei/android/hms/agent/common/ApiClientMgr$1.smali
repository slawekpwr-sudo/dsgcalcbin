.class Lcom/huawei/android/hms/agent/common/ApiClientMgr$1;
.super Ljava/lang/Object;
.source "ApiClientMgr.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/android/hms/agent/common/ApiClientMgr;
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

    .line 162
    iput-object p1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr$1;->this$0:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 6

    .line 167
    invoke-static {}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->access$000()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 168
    :try_start_0
    iget-object v1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr$1;->this$0:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

    invoke-static {v1}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->access$100(Lcom/huawei/android/hms/agent/common/ApiClientMgr;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 169
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v0, -0x3ef

    if-eqz p1, :cond_1

    .line 171
    iget v4, p1, Landroid/os/Message;->what:I

    const/4 v5, 0x3

    if-ne v4, v5, :cond_1

    if-eqz v1, :cond_1

    const-string p1, "connect time out"

    .line 172
    invoke-static {p1}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->d(Ljava/lang/String;)V

    .line 173
    iget-object p1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr$1;->this$0:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

    invoke-static {p1}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->access$200(Lcom/huawei/android/hms/agent/common/ApiClientMgr;)Lcom/huawei/hms/api/HuaweiApiClient;

    .line 174
    iget-object p1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr$1;->this$0:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

    invoke-static {p1, v0}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->access$300(Lcom/huawei/android/hms/agent/common/ApiClientMgr;I)V

    return v3

    :cond_1
    if-eqz p1, :cond_2

    .line 176
    iget v4, p1, Landroid/os/Message;->what:I

    const/4 v5, 0x4

    if-ne v4, v5, :cond_2

    if-eqz v1, :cond_2

    const-string p1, "start activity time out"

    .line 177
    invoke-static {p1}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->d(Ljava/lang/String;)V

    .line 178
    iget-object p1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr$1;->this$0:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

    invoke-static {p1, v0}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->access$300(Lcom/huawei/android/hms/agent/common/ApiClientMgr;I)V

    return v3

    :cond_2
    if-eqz p1, :cond_4

    .line 180
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x5

    if-ne p1, v0, :cond_4

    if-eqz v1, :cond_4

    .line 181
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Discarded update dispose:hasOverActivity= resolveActivity="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr$1;->this$0:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

    invoke-static {v0}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->access$400(Lcom/huawei/android/hms/agent/common/ApiClientMgr;)Lcom/huawei/hms/activity/BridgeActivity;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/android/hms/agent/common/HMSAgentLog;->d(Ljava/lang/String;)V

    .line 182
    iget-object p1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr$1;->this$0:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

    invoke-static {p1}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->access$500(Lcom/huawei/android/hms/agent/common/ApiClientMgr;)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr$1;->this$0:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

    invoke-static {p1}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->access$400(Lcom/huawei/android/hms/agent/common/ApiClientMgr;)Lcom/huawei/hms/activity/BridgeActivity;

    move-result-object p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr$1;->this$0:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

    invoke-static {p1}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->access$400(Lcom/huawei/android/hms/agent/common/ApiClientMgr;)Lcom/huawei/hms/activity/BridgeActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/activity/BridgeActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_3

    .line 183
    iget-object p1, p0, Lcom/huawei/android/hms/agent/common/ApiClientMgr$1;->this$0:Lcom/huawei/android/hms/agent/common/ApiClientMgr;

    const/16 v0, 0xd

    invoke-virtual {p1, v0}, Lcom/huawei/android/hms/agent/common/ApiClientMgr;->onResolveErrorRst(I)V

    :cond_3
    return v3

    :cond_4
    return v2

    :catchall_0
    move-exception p1

    .line 169
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
