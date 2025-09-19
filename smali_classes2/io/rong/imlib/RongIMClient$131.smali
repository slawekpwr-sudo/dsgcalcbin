.class Lio/rong/imlib/RongIMClient$131;
.super Ljava/lang/Object;
.source "RongIMClient.java"

# interfaces
.implements Lio/rong/imlib/IRongCallback$ISendMessageCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient;->sendReadReceiptResponse(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/util/List;Lio/rong/imlib/RongIMClient$OperationCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/RongIMClient;

.field final synthetic val$callback:Lio/rong/imlib/RongIMClient$OperationCallback;

.field final synthetic val$messageList:Ljava/util/List;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient;Lio/rong/imlib/RongIMClient$OperationCallback;Ljava/util/List;)V
    .locals 0

    .line 9410
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$131;->this$0:Lio/rong/imlib/RongIMClient;

    iput-object p2, p0, Lio/rong/imlib/RongIMClient$131;->val$callback:Lio/rong/imlib/RongIMClient$OperationCallback;

    iput-object p3, p0, Lio/rong/imlib/RongIMClient$131;->val$messageList:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAttached(Lio/rong/imlib/model/Message;)V
    .locals 0

    return-void
.end method

.method public onError(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    .line 9454
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$131;->val$callback:Lio/rong/imlib/RongIMClient$OperationCallback;

    if-eqz p1, :cond_0

    .line 9455
    invoke-virtual {p1, p2}, Lio/rong/imlib/RongIMClient$OperationCallback;->onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V

    :cond_0
    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Message;)V
    .locals 1

    .line 9418
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$131;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {p1}, Lio/rong/imlib/RongIMClient;->access$700(Lio/rong/imlib/RongIMClient;)Lio/rong/imlib/IHandler;

    move-result-object p1

    if-nez p1, :cond_1

    .line 9419
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$131;->val$callback:Lio/rong/imlib/RongIMClient$OperationCallback;

    if-eqz p1, :cond_0

    .line 9420
    sget-object v0, Lio/rong/imlib/RongIMClient$ErrorCode;->IPC_DISCONNECT:Lio/rong/imlib/RongIMClient$ErrorCode;

    invoke-virtual {p1, v0}, Lio/rong/imlib/RongIMClient$OperationCallback;->onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V

    :cond_0
    return-void

    .line 9424
    :cond_1
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$131;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {p1}, Lio/rong/imlib/RongIMClient;->access$2600(Lio/rong/imlib/RongIMClient;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lio/rong/imlib/RongIMClient$131$1;

    invoke-direct {v0, p0}, Lio/rong/imlib/RongIMClient$131$1;-><init>(Lio/rong/imlib/RongIMClient$131;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
