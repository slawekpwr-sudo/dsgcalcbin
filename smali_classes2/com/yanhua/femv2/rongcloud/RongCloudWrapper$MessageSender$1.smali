.class Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender$1;
.super Lio/rong/imlib/RongIMClient$SendMessageCallback;
.source "RongCloudWrapper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender;

.field final synthetic val$rongMessage:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$RongMessage;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender;Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$RongMessage;)V
    .locals 0

    .line 377
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender$1;->this$1:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender;

    iput-object p2, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender$1;->val$rongMessage:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$RongMessage;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$SendMessageCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/Integer;Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 2

    .line 387
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender$1;->this$1:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender;

    iget-object v0, v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    invoke-static {v0}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->access$800(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 389
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender$1;->val$rongMessage:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$RongMessage;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$RongMessage;->messageId:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 395
    :catch_0
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender$1;->this$1:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender;

    iget-object p1, p1, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    const/4 v0, 0x6

    .line 396
    invoke-virtual {p2}, Lio/rong/imlib/RongIMClient$ErrorCode;->getMessage()Ljava/lang/String;

    move-result-object p2

    iget-object v1, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender$1;->val$rongMessage:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$RongMessage;

    iget-object v1, v1, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$RongMessage;->message:Lio/rong/imlib/model/Message;

    .line 395
    invoke-static {p1, v0, p2, v1}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->access$300(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;ILjava/lang/String;Lio/rong/imlib/model/Message;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/Integer;)V
    .locals 3

    const-string p1, ""

    const-string v0, "SendMessageCallback onSuccess"

    .line 380
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 381
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender$1;->this$1:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender;

    iget-object p1, p1, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender;->this$0:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender$1;->val$rongMessage:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$RongMessage;

    iget-object v0, v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$RongMessage;->message:Lio/rong/imlib/model/Message;

    const/4 v1, 0x6

    const/4 v2, 0x0

    invoke-static {p1, v1, v0, v2}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->access$200(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;ILjava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 377
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender$1;->onSuccess(Ljava/lang/Integer;)V

    return-void
.end method
