.class Lio/rong/imlib/RongIMClient$128$2;
.super Lio/rong/imlib/ISendMediaMessageCallback$Stub;
.source "RongIMClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient$128;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imlib/RongIMClient$128;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient$128;)V
    .locals 0

    .line 9190
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$128$2;->this$1:Lio/rong/imlib/RongIMClient$128;

    invoke-direct {p0}, Lio/rong/imlib/ISendMediaMessageCallback$Stub;-><init>()V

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

    .line 9193
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$128$2;->this$1:Lio/rong/imlib/RongIMClient$128;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$128;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 9194
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$128$2;->this$1:Lio/rong/imlib/RongIMClient$128;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$128;->this$0:Lio/rong/imlib/RongIMClient;

    new-instance v1, Lio/rong/imlib/RongIMClient$128$2$1;

    invoke-direct {v1, p0, p1}, Lio/rong/imlib/RongIMClient$128$2$1;-><init>(Lio/rong/imlib/RongIMClient$128$2;Lio/rong/imlib/model/Message;)V

    invoke-static {v0, v1}, Lio/rong/imlib/RongIMClient;->access$2800(Lio/rong/imlib/RongIMClient;Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public onCanceled(Lio/rong/imlib/model/Message;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 9243
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$128$2;->this$1:Lio/rong/imlib/RongIMClient$128;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$128;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 9244
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$128$2;->this$1:Lio/rong/imlib/RongIMClient$128;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$128;->this$0:Lio/rong/imlib/RongIMClient;

    new-instance v1, Lio/rong/imlib/RongIMClient$128$2$5;

    invoke-direct {v1, p0, p1}, Lio/rong/imlib/RongIMClient$128$2$5;-><init>(Lio/rong/imlib/RongIMClient$128$2;Lio/rong/imlib/model/Message;)V

    invoke-static {v0, v1}, Lio/rong/imlib/RongIMClient;->access$2800(Lio/rong/imlib/RongIMClient;Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public onError(Lio/rong/imlib/model/Message;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 9230
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$128$2;->this$1:Lio/rong/imlib/RongIMClient$128;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$128;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 9231
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$128$2;->this$1:Lio/rong/imlib/RongIMClient$128;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$128;->this$0:Lio/rong/imlib/RongIMClient;

    new-instance v1, Lio/rong/imlib/RongIMClient$128$2$4;

    invoke-direct {v1, p0, p1, p2}, Lio/rong/imlib/RongIMClient$128$2$4;-><init>(Lio/rong/imlib/RongIMClient$128$2;Lio/rong/imlib/model/Message;I)V

    invoke-static {v0, v1}, Lio/rong/imlib/RongIMClient;->access$2800(Lio/rong/imlib/RongIMClient;Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public onProgress(Lio/rong/imlib/model/Message;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 9205
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$128$2;->this$1:Lio/rong/imlib/RongIMClient$128;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$128;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 9206
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$128$2;->this$1:Lio/rong/imlib/RongIMClient$128;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$128;->this$0:Lio/rong/imlib/RongIMClient;

    new-instance v1, Lio/rong/imlib/RongIMClient$128$2$2;

    invoke-direct {v1, p0, p1, p2}, Lio/rong/imlib/RongIMClient$128$2$2;-><init>(Lio/rong/imlib/RongIMClient$128$2;Lio/rong/imlib/model/Message;I)V

    invoke-static {v0, v1}, Lio/rong/imlib/RongIMClient;->access$2800(Lio/rong/imlib/RongIMClient;Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Message;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 9217
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$128$2;->this$1:Lio/rong/imlib/RongIMClient$128;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$128;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 9218
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$128$2;->this$1:Lio/rong/imlib/RongIMClient$128;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$128;->this$0:Lio/rong/imlib/RongIMClient;

    new-instance v1, Lio/rong/imlib/RongIMClient$128$2$3;

    invoke-direct {v1, p0, p1}, Lio/rong/imlib/RongIMClient$128$2$3;-><init>(Lio/rong/imlib/RongIMClient$128$2;Lio/rong/imlib/model/Message;)V

    invoke-static {v0, v1}, Lio/rong/imlib/RongIMClient;->access$2800(Lio/rong/imlib/RongIMClient;Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method
