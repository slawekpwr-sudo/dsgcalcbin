.class Lio/rong/imlib/LibHandlerStub$31;
.super Ljava/lang/Object;
.source "LibHandlerStub.java"

# interfaces
.implements Lio/rong/imlib/NativeClient$IResultProgressCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/LibHandlerStub;->uploadMedia(Lio/rong/imlib/model/Message;Lio/rong/imlib/IUploadCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/rong/imlib/NativeClient$IResultProgressCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/LibHandlerStub;

.field final synthetic val$callback:Lio/rong/imlib/IUploadCallback;


# direct methods
.method constructor <init>(Lio/rong/imlib/LibHandlerStub;Lio/rong/imlib/IUploadCallback;)V
    .locals 0

    .line 1578
    iput-object p1, p0, Lio/rong/imlib/LibHandlerStub$31;->this$0:Lio/rong/imlib/LibHandlerStub;

    iput-object p2, p0, Lio/rong/imlib/LibHandlerStub$31;->val$callback:Lio/rong/imlib/IUploadCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCanceled(I)V
    .locals 0

    return-void
.end method

.method public onError(I)V
    .locals 1

    .line 1603
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$31;->val$callback:Lio/rong/imlib/IUploadCallback;

    if-eqz v0, :cond_0

    .line 1605
    :try_start_0
    invoke-interface {v0, p1}, Lio/rong/imlib/IUploadCallback;->onFailure(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1607
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$31;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-static {v0, p1}, Lio/rong/imlib/LibHandlerStub;->access$200(Lio/rong/imlib/LibHandlerStub;Landroid/os/RemoteException;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public onProgress(I)V
    .locals 1

    .line 1581
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$31;->val$callback:Lio/rong/imlib/IUploadCallback;

    if-eqz v0, :cond_0

    .line 1583
    :try_start_0
    invoke-interface {v0, p1}, Lio/rong/imlib/IUploadCallback;->onProgress(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1585
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$31;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-static {v0, p1}, Lio/rong/imlib/LibHandlerStub;->access$200(Lio/rong/imlib/LibHandlerStub;Landroid/os/RemoteException;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 1578
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lio/rong/imlib/LibHandlerStub$31;->onSuccess(Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;)V
    .locals 1

    .line 1592
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$31;->val$callback:Lio/rong/imlib/IUploadCallback;

    if-eqz v0, :cond_0

    .line 1594
    :try_start_0
    invoke-interface {v0, p1}, Lio/rong/imlib/IUploadCallback;->onComplete(Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1596
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$31;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-static {v0, p1}, Lio/rong/imlib/LibHandlerStub;->access$200(Lio/rong/imlib/LibHandlerStub;Landroid/os/RemoteException;)V

    :cond_0
    :goto_0
    return-void
.end method
