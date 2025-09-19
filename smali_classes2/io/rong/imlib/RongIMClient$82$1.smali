.class Lio/rong/imlib/RongIMClient$82$1;
.super Ljava/lang/Object;
.source "RongIMClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient$82;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imlib/RongIMClient$82;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient$82;)V
    .locals 0

    .line 4779
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$82$1;->this$1:Lio/rong/imlib/RongIMClient$82;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 4782
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$82$1;->this$1:Lio/rong/imlib/RongIMClient$82;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$82;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v0, Lio/rong/imlib/RongIMClient$SendImageMessageCallback;

    iget-object v1, p0, Lio/rong/imlib/RongIMClient$82$1;->this$1:Lio/rong/imlib/RongIMClient$82;

    iget-object v1, v1, Lio/rong/imlib/RongIMClient$82;->val$message:Lio/rong/imlib/model/Message;

    sget-object v2, Lio/rong/imlib/RongIMClient$ErrorCode;->IPC_DISCONNECT:Lio/rong/imlib/RongIMClient$ErrorCode;

    invoke-virtual {v0, v1, v2}, Lio/rong/imlib/RongIMClient$SendImageMessageCallback;->onError(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$ErrorCode;)V

    .line 4783
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$82$1;->this$1:Lio/rong/imlib/RongIMClient$82;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$82;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    const/4 v1, 0x0

    iput-object v1, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    return-void
.end method
