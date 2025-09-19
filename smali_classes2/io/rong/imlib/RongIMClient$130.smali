.class Lio/rong/imlib/RongIMClient$130;
.super Ljava/lang/Object;
.source "RongIMClient.java"

# interfaces
.implements Lio/rong/imlib/IRongCallback$ISendMessageCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient;->sendReadReceiptRequest(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$OperationCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/RongIMClient;

.field final synthetic val$callback:Lio/rong/imlib/RongIMClient$OperationCallback;

.field final synthetic val$message:Lio/rong/imlib/model/Message;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient;Lio/rong/imlib/RongIMClient$OperationCallback;Lio/rong/imlib/model/Message;)V
    .locals 0

    .line 9351
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$130;->this$0:Lio/rong/imlib/RongIMClient;

    iput-object p2, p0, Lio/rong/imlib/RongIMClient$130;->val$callback:Lio/rong/imlib/RongIMClient$OperationCallback;

    iput-object p3, p0, Lio/rong/imlib/RongIMClient$130;->val$message:Lio/rong/imlib/model/Message;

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

    .line 9388
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$130;->val$callback:Lio/rong/imlib/RongIMClient$OperationCallback;

    if-eqz p1, :cond_0

    .line 9389
    invoke-virtual {p1, p2}, Lio/rong/imlib/RongIMClient$OperationCallback;->onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V

    :cond_0
    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Message;)V
    .locals 2

    .line 9359
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$130;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {p1}, Lio/rong/imlib/RongIMClient;->access$700(Lio/rong/imlib/RongIMClient;)Lio/rong/imlib/IHandler;

    move-result-object p1

    if-nez p1, :cond_1

    const-string p1, "RongIMClient"

    const-string v0, "sendReadReceiptRequest mLibHandler is null"

    .line 9360
    invoke-static {p1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 9361
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$130;->val$callback:Lio/rong/imlib/RongIMClient$OperationCallback;

    if-eqz p1, :cond_0

    .line 9362
    sget-object v0, Lio/rong/imlib/RongIMClient$ErrorCode;->IPC_DISCONNECT:Lio/rong/imlib/RongIMClient$ErrorCode;

    invoke-virtual {p1, v0}, Lio/rong/imlib/RongIMClient$OperationCallback;->onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V

    :cond_0
    return-void

    .line 9367
    :cond_1
    :try_start_0
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$130;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getReadReceiptInfo()Lio/rong/imlib/model/ReadReceiptInfo;

    move-result-object p1

    if-nez p1, :cond_2

    .line 9369
    new-instance p1, Lio/rong/imlib/model/ReadReceiptInfo;

    invoke-direct {p1}, Lio/rong/imlib/model/ReadReceiptInfo;-><init>()V

    .line 9370
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$130;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {v0, p1}, Lio/rong/imlib/model/Message;->setReadReceiptInfo(Lio/rong/imlib/model/ReadReceiptInfo;)V

    :cond_2
    const/4 v0, 0x1

    .line 9372
    invoke-virtual {p1, v0}, Lio/rong/imlib/model/ReadReceiptInfo;->setIsReadReceiptMessage(Z)V

    .line 9373
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$130;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {v0}, Lio/rong/imlib/RongIMClient;->access$700(Lio/rong/imlib/RongIMClient;)Lio/rong/imlib/IHandler;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imlib/RongIMClient$130;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getUId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lio/rong/imlib/model/ReadReceiptInfo;->toJSON()Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Lio/rong/imlib/IHandler;->updateReadReceiptRequestInfo(Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 9381
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$130;->val$callback:Lio/rong/imlib/RongIMClient$OperationCallback;

    if-eqz p1, :cond_3

    .line 9382
    invoke-virtual {p1}, Lio/rong/imlib/RongIMClient$OperationCallback;->onSuccess()V

    :cond_3
    return-void

    :catch_0
    move-exception p1

    .line 9375
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    .line 9376
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$130;->val$callback:Lio/rong/imlib/RongIMClient$OperationCallback;

    if-eqz p1, :cond_4

    .line 9377
    sget-object v0, Lio/rong/imlib/RongIMClient$ErrorCode;->IPC_DISCONNECT:Lio/rong/imlib/RongIMClient$ErrorCode;

    invoke-virtual {p1, v0}, Lio/rong/imlib/RongIMClient$OperationCallback;->onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V

    :cond_4
    return-void
.end method
