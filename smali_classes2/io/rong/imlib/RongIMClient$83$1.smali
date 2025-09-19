.class Lio/rong/imlib/RongIMClient$83$1;
.super Lio/rong/imlib/IUploadCallback$Stub;
.source "RongIMClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient$83;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imlib/RongIMClient$83;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient$83;)V
    .locals 0

    .line 4898
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$83$1;->this$1:Lio/rong/imlib/RongIMClient$83;

    invoke-direct {p0}, Lio/rong/imlib/IUploadCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4901
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "uploadMedia onComplete url = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RongIMClient"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4903
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$83$1;->this$1:Lio/rong/imlib/RongIMClient$83;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$83;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    .line 4904
    instance-of v1, v0, Lio/rong/message/ImageMessage;

    if-eqz v1, :cond_0

    .line 4905
    check-cast v0, Lio/rong/message/ImageMessage;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/rong/message/ImageMessage;->setRemoteUri(Landroid/net/Uri;)V

    .line 4908
    :cond_0
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$83$1;->this$1:Lio/rong/imlib/RongIMClient$83;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$83;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object p1, p1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz p1, :cond_1

    .line 4909
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$83$1;->this$1:Lio/rong/imlib/RongIMClient$83;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$83;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object p1, p1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast p1, Lio/rong/imlib/RongIMClient$UploadMediaCallback;

    iget-object v0, p0, Lio/rong/imlib/RongIMClient$83$1;->this$1:Lio/rong/imlib/RongIMClient$83;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$83;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {p1, v0}, Lio/rong/imlib/RongIMClient$UploadMediaCallback;->onCallback(Ljava/lang/Object;)V

    .line 4910
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$83$1;->this$1:Lio/rong/imlib/RongIMClient$83;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$83;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    const/4 v0, 0x0

    iput-object v0, p1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    :cond_1
    return-void
.end method

.method public onFailure(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4916
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "uploadMedia onFailure: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RongIMClient"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4918
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$83$1;->this$1:Lio/rong/imlib/RongIMClient$83;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$83;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 4919
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$83$1;->this$1:Lio/rong/imlib/RongIMClient$83;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$83;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v0, Lio/rong/imlib/RongIMClient$UploadMediaCallback;

    iget-object v1, p0, Lio/rong/imlib/RongIMClient$83$1;->this$1:Lio/rong/imlib/RongIMClient$83;

    iget-object v1, v1, Lio/rong/imlib/RongIMClient$83;->val$message:Lio/rong/imlib/model/Message;

    invoke-static {p1}, Lio/rong/imlib/RongIMClient$ErrorCode;->valueOf(I)Lio/rong/imlib/RongIMClient$ErrorCode;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lio/rong/imlib/RongIMClient$UploadMediaCallback;->onFail(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$ErrorCode;)V

    .line 4920
    iget-object p1, p0, Lio/rong/imlib/RongIMClient$83$1;->this$1:Lio/rong/imlib/RongIMClient$83;

    iget-object p1, p1, Lio/rong/imlib/RongIMClient$83;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    const/4 v0, 0x0

    iput-object v0, p1, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public onProgress(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4926
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$83$1;->this$1:Lio/rong/imlib/RongIMClient$83;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$83;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 4927
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$83$1;->this$1:Lio/rong/imlib/RongIMClient$83;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$83;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v0, Lio/rong/imlib/RongIMClient$UploadMediaCallback;

    iget-object v1, p0, Lio/rong/imlib/RongIMClient$83$1;->this$1:Lio/rong/imlib/RongIMClient$83;

    iget-object v1, v1, Lio/rong/imlib/RongIMClient$83;->val$message:Lio/rong/imlib/model/Message;

    invoke-virtual {v0, v1, p1}, Lio/rong/imlib/RongIMClient$UploadMediaCallback;->onProgressCallback(Lio/rong/imlib/model/Message;I)V

    :cond_0
    return-void
.end method
