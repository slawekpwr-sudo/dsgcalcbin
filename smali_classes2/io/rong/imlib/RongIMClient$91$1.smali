.class Lio/rong/imlib/RongIMClient$91$1;
.super Lio/rong/imlib/ILongCallback$Stub;
.source "RongIMClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient$91;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imlib/RongIMClient$91;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient$91;)V
    .locals 0

    .line 5363
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$91$1;->this$1:Lio/rong/imlib/RongIMClient$91;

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

    .line 5366
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$91$1;->this$1:Lio/rong/imlib/RongIMClient$91;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$91;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 5367
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$91$1;->this$1:Lio/rong/imlib/RongIMClient$91;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$91;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v0, Lio/rong/imlib/RongIMClient$ResultCallback;

    long-to-int p2, p1

    invoke-static {p2}, Lio/rong/imlib/model/Conversation$ConversationNotificationStatus;->setValue(I)Lio/rong/imlib/model/Conversation$ConversationNotificationStatus;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/rong/imlib/RongIMClient$ResultCallback;->onCallback(Ljava/lang/Object;)V

    .line 5368
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$91$1;->this$1:Lio/rong/imlib/RongIMClient$91;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$91;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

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

    .line 5374
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$91$1;->this$1:Lio/rong/imlib/RongIMClient$91;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$91;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 5375
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$91$1;->this$1:Lio/rong/imlib/RongIMClient$91;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$91;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v0, Lio/rong/imlib/RongIMClient$ResultCallback;

    invoke-static {p1}, Lio/rong/imlib/RongIMClient$ErrorCode;->valueOf(I)Lio/rong/imlib/RongIMClient$ErrorCode;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/rong/imlib/RongIMClient$ResultCallback;->onFail(Lio/rong/imlib/RongIMClient$ErrorCode;)V

    .line 5376
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$91$1;->this$1:Lio/rong/imlib/RongIMClient$91;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$91;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    const/4 v0, 0x0

    iput-object v0, p1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    :cond_0
    return-void
.end method
