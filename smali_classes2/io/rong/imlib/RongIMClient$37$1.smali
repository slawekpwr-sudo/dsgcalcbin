.class Lio/rong/imlib/RongIMClient$37$1;
.super Lio/rong/imlib/IGetUserStatusCallback$Stub;
.source "RongIMClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient$37;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imlib/RongIMClient$37;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient$37;)V
    .locals 0

    .line 2334
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$37$1;->this$1:Lio/rong/imlib/RongIMClient$37;

    invoke-direct {p0}, Lio/rong/imlib/IGetUserStatusCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2337
    new-instance p2, Lio/rong/imlib/model/UserOnlineStatusInfoList;

    invoke-direct {p2, p1}, Lio/rong/imlib/model/UserOnlineStatusInfoList;-><init>(Ljava/lang/String;)V

    .line 2338
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$37$1;->this$1:Lio/rong/imlib/RongIMClient$37;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$37;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object p1, p1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast p1, Lio/rong/imlib/IRongCallback$IGetUserOnlineStatusCallback;

    invoke-virtual {p2}, Lio/rong/imlib/model/UserOnlineStatusInfoList;->getList()Ljava/util/ArrayList;

    move-result-object p2

    invoke-interface {p1, p2}, Lio/rong/imlib/IRongCallback$IGetUserOnlineStatusCallback;->onSuccess(Ljava/util/ArrayList;)V

    .line 2339
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$37$1;->this$1:Lio/rong/imlib/RongIMClient$37;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$37;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    const/4 p2, 0x0

    iput-object p2, p1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    return-void
.end method

.method public onFailure(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2344
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$37$1;->this$1:Lio/rong/imlib/RongIMClient$37;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$37;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v0, Lio/rong/imlib/IRongCallback$IGetUserOnlineStatusCallback;

    invoke-interface {v0, p1}, Lio/rong/imlib/IRongCallback$IGetUserOnlineStatusCallback;->onError(I)V

    .line 2345
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$37$1;->this$1:Lio/rong/imlib/RongIMClient$37;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$37;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    const/4 v0, 0x0

    iput-object v0, p1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    return-void
.end method
