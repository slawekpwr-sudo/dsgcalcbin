.class Lio/rong/imlib/LibHandlerStub$OperationCallback;
.super Ljava/lang/Object;
.source "LibHandlerStub.java"

# interfaces
.implements Lio/rong/imlib/NativeClient$OperationCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imlib/LibHandlerStub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OperationCallback"
.end annotation


# instance fields
.field callback:Lio/rong/imlib/IOperationCallback;

.field final synthetic this$0:Lio/rong/imlib/LibHandlerStub;


# direct methods
.method public constructor <init>(Lio/rong/imlib/LibHandlerStub;Lio/rong/imlib/IOperationCallback;)V
    .locals 0

    .line 2067
    iput-object p1, p0, Lio/rong/imlib/LibHandlerStub$OperationCallback;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2068
    iput-object p2, p0, Lio/rong/imlib/LibHandlerStub$OperationCallback;->callback:Lio/rong/imlib/IOperationCallback;

    return-void
.end method


# virtual methods
.method public onError(I)V
    .locals 1

    .line 2084
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$OperationCallback;->callback:Lio/rong/imlib/IOperationCallback;

    if-eqz v0, :cond_0

    .line 2086
    :try_start_0
    invoke-interface {v0, p1}, Lio/rong/imlib/IOperationCallback;->onFailure(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 2088
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$OperationCallback;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-static {v0, p1}, Lio/rong/imlib/LibHandlerStub;->access$200(Lio/rong/imlib/LibHandlerStub;Landroid/os/RemoteException;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public onSuccess()V
    .locals 2

    .line 2073
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$OperationCallback;->callback:Lio/rong/imlib/IOperationCallback;

    if-eqz v0, :cond_0

    .line 2075
    :try_start_0
    invoke-interface {v0}, Lio/rong/imlib/IOperationCallback;->onComplete()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 2077
    iget-object v1, p0, Lio/rong/imlib/LibHandlerStub$OperationCallback;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-static {v1, v0}, Lio/rong/imlib/LibHandlerStub;->access$200(Lio/rong/imlib/LibHandlerStub;Landroid/os/RemoteException;)V

    :cond_0
    :goto_0
    return-void
.end method
