.class Lcom/yanhua/femv2/activity/tech/ConversationActivity$8;
.super Ljava/lang/Object;
.source "ConversationActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/ConversationActivity;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)V
    .locals 0

    .line 400
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 403
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$700(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 404
    :goto_0
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$800(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    .line 406
    :try_start_1
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$700(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 408
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    .line 411
    :cond_0
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->access$900(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)V

    .line 412
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method
