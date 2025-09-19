.class Lio/rong/imlib/RongIMClient$39;
.super Lio/rong/imlib/ISubscribeUserStatusCallback$Stub;
.source "RongIMClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient;->setSubscribeStatusListener(Lio/rong/imlib/IRongCallback$ISetSubscribeStatusCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/RongIMClient;

.field final synthetic val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient;Lio/rong/imlib/ipc/IpcCallbackProxy;)V
    .locals 0

    .line 2403
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$39;->this$0:Lio/rong/imlib/RongIMClient;

    iput-object p2, p0, Lio/rong/imlib/RongIMClient$39;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    invoke-direct {p0}, Lio/rong/imlib/ISubscribeUserStatusCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onStatusReceived(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2406
    new-instance v0, Lio/rong/imlib/model/UserOnlineStatusInfoList;

    invoke-direct {v0, p2}, Lio/rong/imlib/model/UserOnlineStatusInfoList;-><init>(Ljava/lang/String;)V

    .line 2407
    iget-object p2, p0, Lio/rong/imlib/RongIMClient$39;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object p2, p2, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz p2, :cond_0

    .line 2408
    iget-object p2, p0, Lio/rong/imlib/RongIMClient$39;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object p2, p2, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast p2, Lio/rong/imlib/IRongCallback$ISetSubscribeStatusCallback;

    invoke-virtual {v0}, Lio/rong/imlib/model/UserOnlineStatusInfoList;->getList()Ljava/util/ArrayList;

    move-result-object v0

    invoke-interface {p2, p1, v0}, Lio/rong/imlib/IRongCallback$ISetSubscribeStatusCallback;->onStatusReceived(Ljava/lang/String;Ljava/util/ArrayList;)V

    :cond_0
    return-void
.end method
