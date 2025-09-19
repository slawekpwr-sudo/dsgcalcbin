.class Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender;
.super Ljava/lang/Object;
.source "RongCloudWrapper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MessageSender"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;


# direct methods
.method private constructor <init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;)V
    .locals 0

    .line 361
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$1;)V
    .locals 0

    .line 361
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender;-><init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 370
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    invoke-static {v0}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->access$600(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1

    .line 372
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    invoke-static {v0}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->access$700(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;)Ljava/util/concurrent/BlockingDeque;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/BlockingDeque;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$RongMessage;

    if-eqz v0, :cond_0

    .line 374
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v1

    iget-object v2, v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$RongMessage;->message:Lio/rong/imlib/model/Message;

    iget-object v3, v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$RongMessage;->pushContent:Ljava/lang/String;

    iget-object v4, v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$RongMessage;->pushData:Ljava/lang/String;

    new-instance v5, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender$1;

    invoke-direct {v5, p0, v0}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender$1;-><init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender;Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$RongMessage;)V

    new-instance v6, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender$2;

    invoke-direct {v6, p0, v0}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender$2;-><init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender;Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$RongMessage;)V

    invoke-virtual/range {v1 .. v6}, Lio/rong/imkit/RongIM;->sendMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/RongIMClient$SendMessageCallback;Lio/rong/imlib/RongIMClient$ResultCallback;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    goto :goto_0

    :catch_1
    :cond_1
    return-void
.end method
