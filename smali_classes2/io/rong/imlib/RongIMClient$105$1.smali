.class Lio/rong/imlib/RongIMClient$105$1;
.super Lio/rong/imlib/IIntegerCallback$Stub;
.source "RongIMClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient$105;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imlib/RongIMClient$105;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient$105;)V
    .locals 0

    .line 6013
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$105$1;->this$1:Lio/rong/imlib/RongIMClient$105;

    invoke-direct {p0}, Lio/rong/imlib/IIntegerCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6016
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$105$1;->this$1:Lio/rong/imlib/RongIMClient$105;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$105;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 6017
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$105$1;->this$1:Lio/rong/imlib/RongIMClient$105;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$105;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v0, Lio/rong/imlib/RongIMClient$ResultCallback;

    invoke-static {p1}, Lio/rong/imlib/RongIMClient$BlacklistStatus;->setValue(I)Lio/rong/imlib/RongIMClient$BlacklistStatus;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/rong/imlib/RongIMClient$ResultCallback;->onCallback(Ljava/lang/Object;)V

    .line 6018
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$105$1;->this$1:Lio/rong/imlib/RongIMClient$105;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$105;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    const/4 v0, 0x0

    iput-object v0, p1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public onFailure(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6024
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$105$1;->this$1:Lio/rong/imlib/RongIMClient$105;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$105;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 6025
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$105$1;->this$1:Lio/rong/imlib/RongIMClient$105;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$105;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v0, Lio/rong/imlib/RongIMClient$ResultCallback;

    invoke-virtual {v0, p1}, Lio/rong/imlib/RongIMClient$ResultCallback;->onFail(I)V

    .line 6026
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$105$1;->this$1:Lio/rong/imlib/RongIMClient$105;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$105;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    const/4 v0, 0x0

    iput-object v0, p1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    :cond_0
    return-void
.end method
