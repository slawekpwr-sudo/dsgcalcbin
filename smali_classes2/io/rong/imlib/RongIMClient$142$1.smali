.class Lio/rong/imlib/RongIMClient$142$1;
.super Lio/rong/imlib/ILongCallback$Stub;
.source "RongIMClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient$142;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imlib/RongIMClient$142;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient$142;)V
    .locals 0

    .line 10043
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$142$1;->this$1:Lio/rong/imlib/RongIMClient$142;

    invoke-direct {p0}, Lio/rong/imlib/ILongCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(J)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 10046
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$142$1;->this$1:Lio/rong/imlib/RongIMClient$142;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$142;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 10047
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$142$1;->this$1:Lio/rong/imlib/RongIMClient$142;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$142;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v0, Lio/rong/imlib/RongIMClient$ResultCallback;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/rong/imlib/RongIMClient$ResultCallback;->onCallback(Ljava/lang/Object;)V

    .line 10048
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$142$1;->this$1:Lio/rong/imlib/RongIMClient$142;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$142;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    const/4 p2, 0x0

    iput-object p2, p1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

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

    .line 10054
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$142$1;->this$1:Lio/rong/imlib/RongIMClient$142;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$142;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 10055
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$142$1;->this$1:Lio/rong/imlib/RongIMClient$142;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$142;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v0, Lio/rong/imlib/RongIMClient$ResultCallback;

    invoke-static {p1}, Lio/rong/imlib/RongIMClient$ErrorCode;->valueOf(I)Lio/rong/imlib/RongIMClient$ErrorCode;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/rong/imlib/RongIMClient$ResultCallback;->onFail(Lio/rong/imlib/RongIMClient$ErrorCode;)V

    .line 10056
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$142$1;->this$1:Lio/rong/imlib/RongIMClient$142;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$142;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    const/4 v0, 0x0

    iput-object v0, p1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    :cond_0
    return-void
.end method
