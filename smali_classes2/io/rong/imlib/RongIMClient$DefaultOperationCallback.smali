.class Lio/rong/imlib/RongIMClient$DefaultOperationCallback;
.super Lio/rong/imlib/IOperationCallback$Stub;
.source "RongIMClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imlib/RongIMClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DefaultOperationCallback"
.end annotation


# instance fields
.field private ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/rong/imlib/ipc/IpcCallbackProxy<",
            "Lio/rong/imlib/RongIMClient$OperationCallback;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lio/rong/imlib/RongIMClient;


# direct methods
.method public constructor <init>(Lio/rong/imlib/RongIMClient;Lio/rong/imlib/ipc/IpcCallbackProxy;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/rong/imlib/ipc/IpcCallbackProxy<",
            "Lio/rong/imlib/RongIMClient$OperationCallback;",
            ">;)V"
        }
    .end annotation

    .line 3415
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$DefaultOperationCallback;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-direct {p0}, Lio/rong/imlib/IOperationCallback$Stub;-><init>()V

    .line 3416
    iput-object p2, p0, Lio/rong/imlib/RongIMClient$DefaultOperationCallback;->ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    return-void
.end method


# virtual methods
.method public onComplete()V
    .locals 2

    .line 3421
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$DefaultOperationCallback;->ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 3422
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$DefaultOperationCallback;->ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v0, Lio/rong/imlib/RongIMClient$OperationCallback;

    invoke-virtual {v0}, Lio/rong/imlib/RongIMClient$OperationCallback;->onCallback()V

    .line 3423
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$DefaultOperationCallback;->ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    const/4 v1, 0x0

    iput-object v1, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public onFailure(I)V
    .locals 1

    .line 3429
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$DefaultOperationCallback;->ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 3430
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$DefaultOperationCallback;->ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v0, Lio/rong/imlib/RongIMClient$OperationCallback;

    invoke-virtual {v0, p1}, Lio/rong/imlib/RongIMClient$OperationCallback;->onFail(I)V

    .line 3431
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$DefaultOperationCallback;->ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    const/4 v0, 0x0

    iput-object v0, p1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    :cond_0
    return-void
.end method
