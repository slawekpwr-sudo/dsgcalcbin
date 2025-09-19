.class Lio/rong/imlib/RongIMClient$107$1;
.super Lio/rong/imlib/IResultCallback$Stub;
.source "RongIMClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient$107;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imlib/RongIMClient$107;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient$107;)V
    .locals 0

    .line 6120
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$107$1;->this$1:Lio/rong/imlib/RongIMClient$107;

    invoke-direct {p0}, Lio/rong/imlib/IResultCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lio/rong/imlib/model/RemoteModelWrap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6125
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$107$1;->this$1:Lio/rong/imlib/RongIMClient$107;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$107;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lio/rong/imlib/model/RemoteModelWrap;->getContent()Landroid/os/Parcelable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 6126
    invoke-virtual {p1}, Lio/rong/imlib/model/RemoteModelWrap;->getContent()Landroid/os/Parcelable;

    move-result-object v0

    instance-of v0, v0, Lio/rong/imlib/model/PublicServiceProfileList;

    if-eqz v0, :cond_0

    .line 6127
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$107$1;->this$1:Lio/rong/imlib/RongIMClient$107;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$107;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v0, Lio/rong/imlib/RongIMClient$ResultCallback;

    invoke-virtual {p1}, Lio/rong/imlib/model/RemoteModelWrap;->getContent()Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/model/PublicServiceProfileList;

    invoke-virtual {v0, p1}, Lio/rong/imlib/RongIMClient$ResultCallback;->onCallback(Ljava/lang/Object;)V

    .line 6128
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$107$1;->this$1:Lio/rong/imlib/RongIMClient$107;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$107;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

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

    .line 6134
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$107$1;->this$1:Lio/rong/imlib/RongIMClient$107;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$107;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 6135
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$107$1;->this$1:Lio/rong/imlib/RongIMClient$107;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$107;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v0, Lio/rong/imlib/RongIMClient$ResultCallback;

    invoke-virtual {v0, p1}, Lio/rong/imlib/RongIMClient$ResultCallback;->onFail(I)V

    .line 6136
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$107$1;->this$1:Lio/rong/imlib/RongIMClient$107;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$107;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    const/4 v0, 0x0

    iput-object v0, p1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    :cond_0
    return-void
.end method
