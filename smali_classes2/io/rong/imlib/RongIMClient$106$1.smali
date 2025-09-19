.class Lio/rong/imlib/RongIMClient$106$1;
.super Lio/rong/imlib/IStringCallback$Stub;
.source "RongIMClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient$106;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imlib/RongIMClient$106;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient$106;)V
    .locals 0

    .line 6059
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$106$1;->this$1:Lio/rong/imlib/RongIMClient$106;

    invoke-direct {p0}, Lio/rong/imlib/IStringCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 6063
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$106$1;->this$1:Lio/rong/imlib/RongIMClient$106;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$106;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 6065
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$106$1;->this$1:Lio/rong/imlib/RongIMClient$106;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$106;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object p1, p1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast p1, Lio/rong/imlib/RongIMClient$GetBlacklistCallback;

    invoke-virtual {p1, v0}, Lio/rong/imlib/RongIMClient$GetBlacklistCallback;->onCallback(Ljava/lang/Object;)V

    goto :goto_0

    .line 6067
    :cond_0
    iget-object v1, p0, Lio/rong/imlib/RongIMClient$106$1;->this$1:Lio/rong/imlib/RongIMClient$106;

    iget-object v1, v1, Lio/rong/imlib/RongIMClient$106;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v1, v1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v1, Lio/rong/imlib/RongIMClient$GetBlacklistCallback;

    const-string v2, "\n"

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lio/rong/imlib/RongIMClient$GetBlacklistCallback;->onCallback(Ljava/lang/Object;)V

    .line 6068
    :goto_0
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$106$1;->this$1:Lio/rong/imlib/RongIMClient$106;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$106;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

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

    .line 6075
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$106$1;->this$1:Lio/rong/imlib/RongIMClient$106;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$106;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 6076
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$106$1;->this$1:Lio/rong/imlib/RongIMClient$106;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$106;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v0, Lio/rong/imlib/RongIMClient$GetBlacklistCallback;

    invoke-virtual {v0, p1}, Lio/rong/imlib/RongIMClient$GetBlacklistCallback;->onFail(I)V

    .line 6077
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$106$1;->this$1:Lio/rong/imlib/RongIMClient$106;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$106;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    const/4 v0, 0x0

    iput-object v0, p1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    :cond_0
    return-void
.end method
