.class Lio/rong/imlib/RongIMClient$75$1;
.super Lio/rong/imlib/ISendMessageCallback$Stub;
.source "RongIMClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient$75;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imlib/RongIMClient$75;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient$75;)V
    .locals 0

    .line 4296
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$75$1;->this$1:Lio/rong/imlib/RongIMClient$75;

    invoke-direct {p0}, Lio/rong/imlib/ISendMessageCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onAttached(Lio/rong/imlib/model/Message;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4300
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$75$1;->this$1:Lio/rong/imlib/RongIMClient$75;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$75;->val$ipcResultCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    const-string v0, "RongIMClient"

    const-string v1, "onAttached"

    .line 4301
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4302
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$75$1;->this$1:Lio/rong/imlib/RongIMClient$75;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$75;->val$ipcResultCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v0, Lio/rong/imlib/RongIMClient$ResultCallback;

    invoke-virtual {v0, p1}, Lio/rong/imlib/RongIMClient$ResultCallback;->onCallback(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public onError(Lio/rong/imlib/model/Message;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4318
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$75$1;->this$1:Lio/rong/imlib/RongIMClient$75;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$75;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 4319
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$75$1;->this$1:Lio/rong/imlib/RongIMClient$75;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$75;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v0, Lio/rong/imlib/RongIMClient$SendMessageCallback;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Lio/rong/imlib/RongIMClient$ErrorCode;->valueOf(I)Lio/rong/imlib/RongIMClient$ErrorCode;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lio/rong/imlib/RongIMClient$SendMessageCallback;->onFail(Ljava/lang/Integer;Lio/rong/imlib/RongIMClient$ErrorCode;)V

    .line 4320
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$75$1;->this$1:Lio/rong/imlib/RongIMClient$75;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$75;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    const/4 p2, 0x0

    iput-object p2, p1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Message;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4308
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$75$1;->this$1:Lio/rong/imlib/RongIMClient$75;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$75;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 4309
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$75$1;->this$1:Lio/rong/imlib/RongIMClient$75;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$75;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v0, Lio/rong/imlib/RongIMClient$SendMessageCallback;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/rong/imlib/RongIMClient$SendMessageCallback;->onCallback(Ljava/lang/Object;)V

    .line 4310
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$75$1;->this$1:Lio/rong/imlib/RongIMClient$75;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$75;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    const/4 v0, 0x0

    iput-object v0, p1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    .line 4313
    :cond_0
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$75$1;->this$1:Lio/rong/imlib/RongIMClient$75;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$75;->this$0:Lio/rong/imlib/RongIMClient;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lio/rong/imlib/RongIMClient;->access$402(Lio/rong/imlib/RongIMClient;I)I

    return-void
.end method
