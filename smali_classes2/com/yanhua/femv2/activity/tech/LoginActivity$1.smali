.class Lcom/yanhua/femv2/activity/tech/LoginActivity$1;
.super Landroid/content/BroadcastReceiver;
.source "LoginActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/activity/tech/LoginActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/LoginActivity;)V
    .locals 0

    .line 113
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 6

    .line 116
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->access$000(Lcom/yanhua/femv2/activity/tech/LoginActivity;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 117
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const/4 v0, -0x1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v2, -0x7508b00f

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eq v1, v2, :cond_2

    const v2, -0x1ebd059

    if-eq v1, v2, :cond_1

    const v2, 0x7e294ae1

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "rong_cloud_login_failed_event"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const-string v1, "rong_cloud_token_err_event"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 v0, 0x2

    goto :goto_0

    :cond_2
    const-string v1, "rong_cloud_login_event"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 v0, 0x0

    :cond_3
    :goto_0
    if-eqz v0, :cond_4

    if-eq v0, v5, :cond_4

    if-eq v0, v4, :cond_4

    goto :goto_1

    .line 121
    :cond_4
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p1

    .line 122
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    const-string v0, "rong_cloud_login_event"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    .line 121
    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->setRongLogin(Z)V

    .line 123
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-static {p1, v3}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->access$002(Lcom/yanhua/femv2/activity/tech/LoginActivity;Z)Z

    .line 124
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-static {p1, v5}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->access$102(Lcom/yanhua/femv2/activity/tech/LoginActivity;Z)Z

    .line 125
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->access$200(Lcom/yanhua/femv2/activity/tech/LoginActivity;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 126
    :try_start_0
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->access$200(Lcom/yanhua/femv2/activity/tech/LoginActivity;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->notify()V

    .line 127
    monitor-exit p1

    goto :goto_1

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2

    :cond_5
    :goto_1
    return-void
.end method
