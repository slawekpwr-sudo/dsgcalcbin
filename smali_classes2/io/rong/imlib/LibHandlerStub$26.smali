.class Lio/rong/imlib/LibHandlerStub$26;
.super Ljava/lang/Object;
.source "LibHandlerStub.java"

# interfaces
.implements Lio/rong/imlib/NativeClient$OperationCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/LibHandlerStub;->joinExistChatRoom(Ljava/lang/String;ILio/rong/imlib/IOperationCallback;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/LibHandlerStub;

.field final synthetic val$callback:Lio/rong/imlib/IOperationCallback;

.field final synthetic val$id:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/rong/imlib/LibHandlerStub;Ljava/lang/String;Lio/rong/imlib/IOperationCallback;)V
    .locals 0

    .line 1417
    iput-object p1, p0, Lio/rong/imlib/LibHandlerStub$26;->this$0:Lio/rong/imlib/LibHandlerStub;

    iput-object p2, p0, Lio/rong/imlib/LibHandlerStub$26;->val$id:Ljava/lang/String;

    iput-object p3, p0, Lio/rong/imlib/LibHandlerStub$26;->val$callback:Lio/rong/imlib/IOperationCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(I)V
    .locals 5

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    .line 1432
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget-object v2, p0, Lio/rong/imlib/LibHandlerStub$26;->val$id:Ljava/lang/String;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const/16 v2, 0x40

    const-string v3, "L-join_chatroom-R"

    const-string v4, "code|room_id"

    invoke-static {v0, v2, v3, v4, v1}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1433
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$26;->val$callback:Lio/rong/imlib/IOperationCallback;

    if-eqz v0, :cond_0

    .line 1435
    :try_start_0
    invoke-interface {v0, p1}, Lio/rong/imlib/IOperationCallback;->onFailure(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1437
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$26;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-static {v0, p1}, Lio/rong/imlib/LibHandlerStub;->access$200(Lio/rong/imlib/LibHandlerStub;Landroid/os/RemoteException;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public onSuccess()V
    .locals 5

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 1420
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    iget-object v1, p0, Lio/rong/imlib/LibHandlerStub$26;->val$id:Ljava/lang/String;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/4 v1, 0x4

    const/16 v2, 0x40

    const-string v3, "L-join_chatroom-R"

    const-string v4, "code|room_id"

    invoke-static {v1, v2, v3, v4, v0}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1421
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$26;->val$callback:Lio/rong/imlib/IOperationCallback;

    if-eqz v0, :cond_0

    .line 1423
    :try_start_0
    invoke-interface {v0}, Lio/rong/imlib/IOperationCallback;->onComplete()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1425
    iget-object v1, p0, Lio/rong/imlib/LibHandlerStub$26;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-static {v1, v0}, Lio/rong/imlib/LibHandlerStub;->access$200(Lio/rong/imlib/LibHandlerStub;Landroid/os/RemoteException;)V

    :cond_0
    :goto_0
    return-void
.end method
