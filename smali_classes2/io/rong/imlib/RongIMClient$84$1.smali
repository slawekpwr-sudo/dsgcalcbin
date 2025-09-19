.class Lio/rong/imlib/RongIMClient$84$1;
.super Lio/rong/imlib/IDownloadMediaCallback$Stub;
.source "RongIMClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient$84;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imlib/RongIMClient$84;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient$84;)V
    .locals 0

    .line 4976
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$84$1;->this$1:Lio/rong/imlib/RongIMClient$84;

    invoke-direct {p0}, Lio/rong/imlib/IDownloadMediaCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4980
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$84$1;->this$1:Lio/rong/imlib/RongIMClient$84;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$84;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 4981
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$84$1;->this$1:Lio/rong/imlib/RongIMClient$84;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$84;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v0, Lio/rong/imlib/RongIMClient$DownloadMediaCallback;

    invoke-virtual {v0, p1}, Lio/rong/imlib/RongIMClient$DownloadMediaCallback;->onCallback(Ljava/lang/Object;)V

    .line 4982
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$84$1;->this$1:Lio/rong/imlib/RongIMClient$84;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$84;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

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

    .line 4988
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$84$1;->this$1:Lio/rong/imlib/RongIMClient$84;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$84;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 4989
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$84$1;->this$1:Lio/rong/imlib/RongIMClient$84;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$84;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v0, Lio/rong/imlib/RongIMClient$DownloadMediaCallback;

    invoke-static {p1}, Lio/rong/imlib/RongIMClient$ErrorCode;->valueOf(I)Lio/rong/imlib/RongIMClient$ErrorCode;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/rong/imlib/RongIMClient$DownloadMediaCallback;->onFail(Lio/rong/imlib/RongIMClient$ErrorCode;)V

    .line 4990
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$84$1;->this$1:Lio/rong/imlib/RongIMClient$84;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$84;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    const/4 v0, 0x0

    iput-object v0, p1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public onProgress(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4996
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$84$1;->this$1:Lio/rong/imlib/RongIMClient$84;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$84;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 4997
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$84$1;->this$1:Lio/rong/imlib/RongIMClient$84;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$84;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v0, Lio/rong/imlib/RongIMClient$DownloadMediaCallback;

    invoke-virtual {v0, p1}, Lio/rong/imlib/RongIMClient$DownloadMediaCallback;->onProgressCallback(I)V

    :cond_0
    return-void
.end method
