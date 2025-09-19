.class Lio/rong/imlib/RongIMClient$131$1;
.super Ljava/lang/Object;
.source "RongIMClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient$131;->onSuccess(Lio/rong/imlib/model/Message;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imlib/RongIMClient$131;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient$131;)V
    .locals 0

    .line 9424
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$131$1;->this$1:Lio/rong/imlib/RongIMClient$131;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 9428
    :try_start_0
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$131$1;->this$1:Lio/rong/imlib/RongIMClient$131;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$131;->val$messageList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imlib/model/Message;

    .line 9429
    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getReadReceiptInfo()Lio/rong/imlib/model/ReadReceiptInfo;

    move-result-object v2

    if-nez v2, :cond_0

    .line 9431
    new-instance v2, Lio/rong/imlib/model/ReadReceiptInfo;

    invoke-direct {v2}, Lio/rong/imlib/model/ReadReceiptInfo;-><init>()V

    .line 9432
    invoke-virtual {v1, v2}, Lio/rong/imlib/model/Message;->setReadReceiptInfo(Lio/rong/imlib/model/ReadReceiptInfo;)V

    :cond_0
    const/4 v3, 0x1

    .line 9434
    invoke-virtual {v2, v3}, Lio/rong/imlib/model/ReadReceiptInfo;->setHasRespond(Z)V

    .line 9435
    iget-object v3, p0, Lio/rong/imlib/RongIMClient$131$1;->this$1:Lio/rong/imlib/RongIMClient$131;

    iget-object v3, v3, Lio/rong/imlib/RongIMClient$131;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {v3}, Lio/rong/imlib/RongIMClient;->access$700(Lio/rong/imlib/RongIMClient;)Lio/rong/imlib/IHandler;

    move-result-object v3

    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getUId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2}, Lio/rong/imlib/model/ReadReceiptInfo;->toJSON()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v1, v2}, Lio/rong/imlib/IHandler;->updateReadReceiptRequestInfo(Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 9445
    :cond_1
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$131$1;->this$1:Lio/rong/imlib/RongIMClient$131;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$131;->val$callback:Lio/rong/imlib/RongIMClient$OperationCallback;

    if-eqz v0, :cond_2

    .line 9446
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$131$1;->this$1:Lio/rong/imlib/RongIMClient$131;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$131;->val$callback:Lio/rong/imlib/RongIMClient$OperationCallback;

    invoke-virtual {v0}, Lio/rong/imlib/RongIMClient$OperationCallback;->onCallback()V

    :cond_2
    return-void

    :catch_0
    move-exception v0

    .line 9438
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 9440
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$131$1;->this$1:Lio/rong/imlib/RongIMClient$131;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$131;->val$callback:Lio/rong/imlib/RongIMClient$OperationCallback;

    if-eqz v0, :cond_3

    .line 9441
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$131$1;->this$1:Lio/rong/imlib/RongIMClient$131;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$131;->val$callback:Lio/rong/imlib/RongIMClient$OperationCallback;

    sget-object v1, Lio/rong/imlib/RongIMClient$ErrorCode;->IPC_DISCONNECT:Lio/rong/imlib/RongIMClient$ErrorCode;

    invoke-virtual {v0, v1}, Lio/rong/imlib/RongIMClient$OperationCallback;->onFail(Lio/rong/imlib/RongIMClient$ErrorCode;)V

    :cond_3
    return-void
.end method
