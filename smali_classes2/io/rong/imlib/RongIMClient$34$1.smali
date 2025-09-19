.class Lio/rong/imlib/RongIMClient$34$1;
.super Lio/rong/imlib/IResultCallback$Stub;
.source "RongIMClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient$34;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imlib/RongIMClient$34;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient$34;)V
    .locals 0

    .line 2117
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$34$1;->this$1:Lio/rong/imlib/RongIMClient$34;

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

    .line 2122
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$34$1;->this$1:Lio/rong/imlib/RongIMClient$34;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$34;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 2123
    invoke-virtual {p1}, Lio/rong/imlib/model/RemoteModelWrap;->getContent()Landroid/os/Parcelable;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Lio/rong/imlib/model/RemoteModelWrap;->getContent()Landroid/os/Parcelable;

    move-result-object v1

    instance-of v1, v1, Lio/rong/imlib/model/RongListWrap;

    if-eqz v1, :cond_0

    .line 2124
    invoke-virtual {p1}, Lio/rong/imlib/model/RemoteModelWrap;->getContent()Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/model/RongListWrap;

    .line 2125
    iget-object v1, p0, Lio/rong/imlib/RongIMClient$34$1;->this$1:Lio/rong/imlib/RongIMClient$34;

    iget-object v1, v1, Lio/rong/imlib/RongIMClient$34;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v1, v1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v1, Lio/rong/imlib/RongIMClient$ResultCallback;

    invoke-virtual {p1}, Lio/rong/imlib/model/RongListWrap;->getList()Ljava/util/List;

    move-result-object p1

    invoke-virtual {v1, p1}, Lio/rong/imlib/RongIMClient$ResultCallback;->onCallback(Ljava/lang/Object;)V

    goto :goto_0

    .line 2127
    :cond_0
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$34$1;->this$1:Lio/rong/imlib/RongIMClient$34;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$34;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object p1, p1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast p1, Lio/rong/imlib/RongIMClient$ResultCallback;

    invoke-virtual {p1, v0}, Lio/rong/imlib/RongIMClient$ResultCallback;->onCallback(Ljava/lang/Object;)V

    .line 2129
    :goto_0
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$34$1;->this$1:Lio/rong/imlib/RongIMClient$34;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$34;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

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

    .line 2136
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$34$1;->this$1:Lio/rong/imlib/RongIMClient$34;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$34;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 2137
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$34$1;->this$1:Lio/rong/imlib/RongIMClient$34;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$34;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v0, Lio/rong/imlib/RongIMClient$ResultCallback;

    invoke-static {p1}, Lio/rong/imlib/RongIMClient$ErrorCode;->valueOf(I)Lio/rong/imlib/RongIMClient$ErrorCode;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/rong/imlib/RongIMClient$ResultCallback;->onFail(Lio/rong/imlib/RongIMClient$ErrorCode;)V

    .line 2138
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$34$1;->this$1:Lio/rong/imlib/RongIMClient$34;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$34;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    const/4 v0, 0x0

    iput-object v0, p1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    :cond_0
    return-void
.end method
