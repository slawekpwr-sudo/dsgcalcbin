.class Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$11;
.super Ljava/lang/Object;
.source "RongCloudWrapper.java"

# interfaces
.implements Lio/rong/imlib/RongIMClient$ConnectionStatusListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->afterRongCloudConnected()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;)V
    .locals 0

    .line 423
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$11;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged(Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;)V
    .locals 4

    .line 426
    sget-object v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$15;->$SwitchMap$io$rong$imlib$RongIMClient$ConnectionStatusListener$ConnectionStatus:[I

    invoke-virtual {p1}, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-eq v0, v1, :cond_2

    if-eq v0, v2, :cond_1

    const/4 p1, 0x3

    if-eq v0, p1, :cond_3

    const/4 p1, 0x4

    if-eq v0, p1, :cond_3

    const/4 p1, 0x5

    if-eq v0, p1, :cond_0

    goto :goto_0

    .line 446
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    new-instance v0, Landroid/content/Intent;

    const-string v1, "user_forced_offline_event"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/common/AppContext;->sendBroadcast(Landroid/content/Intent;)V

    goto :goto_0

    .line 432
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v3, "rong_cloud_logout_event"

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/common/AppContext;->sendBroadcast(Landroid/content/Intent;)V

    .line 433
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$11;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    invoke-virtual {p1}, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v2, p1}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->access$900(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;ILjava/lang/String;)V

    goto :goto_0

    .line 428
    :cond_2
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    new-instance v0, Landroid/content/Intent;

    const-string v1, "rong_cloud_login_event"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/common/AppContext;->sendBroadcast(Landroid/content/Intent;)V

    .line 429
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$11;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    const/4 v0, 0x0

    invoke-static {p1, v2, v0, v0}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->access$200(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;ILjava/lang/Object;Ljava/lang/Object;)V

    :cond_3
    :goto_0
    return-void
.end method
