.class Lio/rong/imlib/RongIMClient$96$1;
.super Lio/rong/imlib/IResultCallback$Stub;
.source "RongIMClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient$96;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imlib/RongIMClient$96;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient$96;)V
    .locals 0

    .line 5631
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$96$1;->this$1:Lio/rong/imlib/RongIMClient$96;

    invoke-direct {p0}, Lio/rong/imlib/IResultCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lio/rong/imlib/model/RemoteModelWrap;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 5636
    invoke-virtual {p1}, Lio/rong/imlib/model/RemoteModelWrap;->getContent()Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/model/ChatRoomInfo;

    .line 5637
    iget-object v1, p0, Lio/rong/imlib/RongIMClient$96$1;->this$1:Lio/rong/imlib/RongIMClient$96;

    iget-object v1, v1, Lio/rong/imlib/RongIMClient$96;->val$order:Lio/rong/imlib/model/ChatRoomInfo$ChatRoomMemberOrder;

    invoke-virtual {p1, v1}, Lio/rong/imlib/model/ChatRoomInfo;->setMemberOrder(Lio/rong/imlib/model/ChatRoomInfo$ChatRoomMemberOrder;)V

    goto :goto_0

    :cond_0
    move-object p1, v0

    .line 5639
    :goto_0
    iget-object v1, p0, Lio/rong/imlib/RongIMClient$96$1;->this$1:Lio/rong/imlib/RongIMClient$96;

    iget-object v1, v1, Lio/rong/imlib/RongIMClient$96;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v1, v1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v1, :cond_1

    .line 5640
    iget-object v1, p0, Lio/rong/imlib/RongIMClient$96$1;->this$1:Lio/rong/imlib/RongIMClient$96;

    iget-object v1, v1, Lio/rong/imlib/RongIMClient$96;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v1, v1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v1, Lio/rong/imlib/RongIMClient$ResultCallback;

    invoke-virtual {v1, p1}, Lio/rong/imlib/RongIMClient$ResultCallback;->onCallback(Ljava/lang/Object;)V

    .line 5641
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$96$1;->this$1:Lio/rong/imlib/RongIMClient$96;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$96;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iput-object v0, p1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    :cond_1
    return-void
.end method

.method public onFailure(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5647
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$96$1;->this$1:Lio/rong/imlib/RongIMClient$96;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$96;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 5648
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$96$1;->this$1:Lio/rong/imlib/RongIMClient$96;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$96;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v0, Lio/rong/imlib/RongIMClient$ResultCallback;

    invoke-virtual {v0, p1}, Lio/rong/imlib/RongIMClient$ResultCallback;->onFail(I)V

    .line 5649
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$96$1;->this$1:Lio/rong/imlib/RongIMClient$96;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$96;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    const/4 v0, 0x0

    iput-object v0, p1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    :cond_0
    return-void
.end method
