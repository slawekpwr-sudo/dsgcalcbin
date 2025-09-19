.class Lio/rong/imlib/RongIMClient$117$1;
.super Lio/rong/imlib/IGetNotificationQuietHoursCallback$Stub;
.source "RongIMClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient$117;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imlib/RongIMClient$117;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient$117;)V
    .locals 0

    .line 6567
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$117$1;->this$1:Lio/rong/imlib/RongIMClient$117;

    invoke-direct {p0}, Lio/rong/imlib/IGetNotificationQuietHoursCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(I)V
    .locals 1

    .line 6578
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$117$1;->this$1:Lio/rong/imlib/RongIMClient$117;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$117;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 6579
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$117$1;->this$1:Lio/rong/imlib/RongIMClient$117;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$117;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v0, Lio/rong/imlib/RongIMClient$GetNotificationQuietHoursCallback;

    invoke-static {p1}, Lio/rong/imlib/RongIMClient$ErrorCode;->valueOf(I)Lio/rong/imlib/RongIMClient$ErrorCode;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/rong/imlib/RongIMClient$GetNotificationQuietHoursCallback;->onFail(Lio/rong/imlib/RongIMClient$ErrorCode;)V

    .line 6580
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$117$1;->this$1:Lio/rong/imlib/RongIMClient$117;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$117;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    const/4 v0, 0x0

    iput-object v0, p1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public onSuccess(Ljava/lang/String;I)V
    .locals 1

    .line 6570
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$117$1;->this$1:Lio/rong/imlib/RongIMClient$117;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$117;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 6571
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$117$1;->this$1:Lio/rong/imlib/RongIMClient$117;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$117;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v0, Lio/rong/imlib/RongIMClient$GetNotificationQuietHoursCallback;

    invoke-virtual {v0, p1, p2}, Lio/rong/imlib/RongIMClient$GetNotificationQuietHoursCallback;->onCallback(Ljava/lang/String;I)V

    .line 6572
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$117$1;->this$1:Lio/rong/imlib/RongIMClient$117;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$117;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    const/4 p2, 0x0

    iput-object p2, p1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    :cond_0
    return-void
.end method
