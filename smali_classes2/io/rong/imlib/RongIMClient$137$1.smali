.class Lio/rong/imlib/RongIMClient$137$1;
.super Lio/rong/imlib/ISetPushSettingCallback$Stub;
.source "RongIMClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient$137;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imlib/RongIMClient$137;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient$137;)V
    .locals 0

    .line 9881
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$137$1;->this$1:Lio/rong/imlib/RongIMClient$137;

    invoke-direct {p0}, Lio/rong/imlib/ISetPushSettingCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 9884
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$137$1;->this$1:Lio/rong/imlib/RongIMClient$137;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$137;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 9885
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$137$1;->this$1:Lio/rong/imlib/RongIMClient$137;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$137;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v0, Lio/rong/imlib/RongIMClient$OperationCallback;

    invoke-virtual {v0}, Lio/rong/imlib/RongIMClient$OperationCallback;->onCallback()V

    .line 9886
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$137$1;->this$1:Lio/rong/imlib/RongIMClient$137;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$137;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    const/4 v1, 0x0

    iput-object v1, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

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

    .line 9893
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$137$1;->this$1:Lio/rong/imlib/RongIMClient$137;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$137;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 9894
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$137$1;->this$1:Lio/rong/imlib/RongIMClient$137;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$137;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v0, Lio/rong/imlib/RongIMClient$OperationCallback;

    invoke-static {p1}, Lio/rong/imlib/RongIMClient$ErrorCode;->valueOf(I)Lio/rong/imlib/RongIMClient$ErrorCode;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/rong/imlib/RongIMClient$OperationCallback;->onFail(Lio/rong/imlib/RongIMClient$ErrorCode;)V

    .line 9895
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$137$1;->this$1:Lio/rong/imlib/RongIMClient$137;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$137;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    const/4 v0, 0x0

    iput-object v0, p1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    :cond_0
    return-void
.end method
