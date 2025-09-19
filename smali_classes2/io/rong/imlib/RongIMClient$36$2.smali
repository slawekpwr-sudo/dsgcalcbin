.class Lio/rong/imlib/RongIMClient$36$2;
.super Lio/rong/imlib/IChatRoomHistoryMessageCallback$Stub;
.source "RongIMClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient$36;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imlib/RongIMClient$36;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient$36;)V
    .locals 0

    .line 2262
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$36$2;->this$1:Lio/rong/imlib/RongIMClient$36;

    invoke-direct {p0}, Lio/rong/imlib/IChatRoomHistoryMessageCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lio/rong/imlib/model/RemoteModelWrap;J)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2265
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$36$2;->this$1:Lio/rong/imlib/RongIMClient$36;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$36;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 2266
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$36$2;->this$1:Lio/rong/imlib/RongIMClient$36;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$36;->this$0:Lio/rong/imlib/RongIMClient;

    new-instance v1, Lio/rong/imlib/RongIMClient$36$2$1;

    invoke-direct {v1, p0, p1, p2, p3}, Lio/rong/imlib/RongIMClient$36$2$1;-><init>(Lio/rong/imlib/RongIMClient$36$2;Lio/rong/imlib/model/RemoteModelWrap;J)V

    invoke-static {v0, v1}, Lio/rong/imlib/RongIMClient;->access$2800(Lio/rong/imlib/RongIMClient;Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public onFailure(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2283
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$36$2;->this$1:Lio/rong/imlib/RongIMClient$36;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$36;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 2284
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$36$2;->this$1:Lio/rong/imlib/RongIMClient$36;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$36;->this$0:Lio/rong/imlib/RongIMClient;

    new-instance v1, Lio/rong/imlib/RongIMClient$36$2$2;

    invoke-direct {v1, p0, p1}, Lio/rong/imlib/RongIMClient$36$2$2;-><init>(Lio/rong/imlib/RongIMClient$36$2;I)V

    invoke-static {v0, v1}, Lio/rong/imlib/RongIMClient;->access$2800(Lio/rong/imlib/RongIMClient;Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method
