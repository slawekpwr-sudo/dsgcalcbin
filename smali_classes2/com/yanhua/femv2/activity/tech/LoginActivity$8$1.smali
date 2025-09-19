.class Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/LoginActivity$8;->onResult(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$8;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/LoginActivity$8;)V
    .locals 0

    .line 528
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 531
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$8;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->access$002(Lcom/yanhua/femv2/activity/tech/LoginActivity;Z)Z

    .line 532
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$8;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->access$102(Lcom/yanhua/femv2/activity/tech/LoginActivity;Z)Z

    .line 533
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$8;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->access$100(Lcom/yanhua/femv2/activity/tech/LoginActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 534
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$8;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->access$200(Lcom/yanhua/femv2/activity/tech/LoginActivity;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 536
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$8;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/LoginActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->access$200(Lcom/yanhua/femv2/activity/tech/LoginActivity;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    goto :goto_2

    :catch_0
    move-exception v1

    .line 538
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 540
    :goto_1
    monitor-exit v0

    goto :goto_0

    :goto_2
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1

    .line 542
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$8;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    new-instance v1, Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1$1;-><init>(Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
