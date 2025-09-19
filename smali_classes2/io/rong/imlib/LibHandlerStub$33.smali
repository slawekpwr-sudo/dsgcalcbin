.class Lio/rong/imlib/LibHandlerStub$33;
.super Ljava/lang/Object;
.source "LibHandlerStub.java"

# interfaces
.implements Lio/rong/imlib/NativeClient$IDownloadMediaMessageCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/LibHandlerStub;->downloadMediaMessage(Lio/rong/imlib/model/Message;Lio/rong/imlib/IDownloadMediaMessageCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/rong/imlib/NativeClient$IDownloadMediaMessageCallback<",
        "Lio/rong/imlib/model/Message;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/LibHandlerStub;

.field final synthetic val$callback:Lio/rong/imlib/IDownloadMediaMessageCallback;


# direct methods
.method constructor <init>(Lio/rong/imlib/LibHandlerStub;Lio/rong/imlib/IDownloadMediaMessageCallback;)V
    .locals 0

    .line 1670
    iput-object p1, p0, Lio/rong/imlib/LibHandlerStub$33;->this$0:Lio/rong/imlib/LibHandlerStub;

    iput-object p2, p0, Lio/rong/imlib/LibHandlerStub$33;->val$callback:Lio/rong/imlib/IDownloadMediaMessageCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCanceled()V
    .locals 2

    .line 1695
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$33;->val$callback:Lio/rong/imlib/IDownloadMediaMessageCallback;

    if-eqz v0, :cond_0

    .line 1697
    :try_start_0
    invoke-interface {v0}, Lio/rong/imlib/IDownloadMediaMessageCallback;->onCanceled()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1699
    iget-object v1, p0, Lio/rong/imlib/LibHandlerStub$33;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-static {v1, v0}, Lio/rong/imlib/LibHandlerStub;->access$200(Lio/rong/imlib/LibHandlerStub;Landroid/os/RemoteException;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public onError(I)V
    .locals 1

    .line 1706
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$33;->val$callback:Lio/rong/imlib/IDownloadMediaMessageCallback;

    if-eqz v0, :cond_0

    .line 1708
    :try_start_0
    invoke-interface {v0, p1}, Lio/rong/imlib/IDownloadMediaMessageCallback;->onFailure(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1710
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$33;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-static {v0, p1}, Lio/rong/imlib/LibHandlerStub;->access$200(Lio/rong/imlib/LibHandlerStub;Landroid/os/RemoteException;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public onProgress(I)V
    .locals 1

    .line 1684
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$33;->val$callback:Lio/rong/imlib/IDownloadMediaMessageCallback;

    if-eqz v0, :cond_0

    .line 1686
    :try_start_0
    invoke-interface {v0, p1}, Lio/rong/imlib/IDownloadMediaMessageCallback;->onProgress(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1688
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$33;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-static {v0, p1}, Lio/rong/imlib/LibHandlerStub;->access$200(Lio/rong/imlib/LibHandlerStub;Landroid/os/RemoteException;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Message;)V
    .locals 1

    .line 1673
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$33;->val$callback:Lio/rong/imlib/IDownloadMediaMessageCallback;

    if-eqz v0, :cond_0

    .line 1675
    :try_start_0
    invoke-interface {v0, p1}, Lio/rong/imlib/IDownloadMediaMessageCallback;->onComplete(Lio/rong/imlib/model/Message;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1677
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$33;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-static {v0, p1}, Lio/rong/imlib/LibHandlerStub;->access$200(Lio/rong/imlib/LibHandlerStub;Landroid/os/RemoteException;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 1670
    check-cast p1, Lio/rong/imlib/model/Message;

    invoke-virtual {p0, p1}, Lio/rong/imlib/LibHandlerStub$33;->onSuccess(Lio/rong/imlib/model/Message;)V

    return-void
.end method
