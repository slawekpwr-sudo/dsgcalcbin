.class Lio/rong/imlib/LibHandlerStub$1;
.super Ljava/lang/Object;
.source "LibHandlerStub.java"

# interfaces
.implements Lio/rong/imlib/NativeClient$IResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/LibHandlerStub;->connect(Ljava/lang/String;ZLio/rong/imlib/IStringCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/rong/imlib/NativeClient$IResultCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/LibHandlerStub;

.field final synthetic val$callback:Lio/rong/imlib/IStringCallback;


# direct methods
.method constructor <init>(Lio/rong/imlib/LibHandlerStub;Lio/rong/imlib/IStringCallback;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lio/rong/imlib/LibHandlerStub$1;->this$0:Lio/rong/imlib/LibHandlerStub;

    iput-object p2, p0, Lio/rong/imlib/LibHandlerStub$1;->val$callback:Lio/rong/imlib/IStringCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(I)V
    .locals 1

    .line 116
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$1;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-static {v0}, Lio/rong/imlib/LibHandlerStub;->access$100(Lio/rong/imlib/LibHandlerStub;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lio/rong/common/WakeLockUtils;->cancelHeartbeat(Landroid/content/Context;)V

    .line 117
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$1;->val$callback:Lio/rong/imlib/IStringCallback;

    if-eqz v0, :cond_0

    .line 119
    :try_start_0
    invoke-interface {v0, p1}, Lio/rong/imlib/IStringCallback;->onFailure(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 121
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$1;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-static {v0, p1}, Lio/rong/imlib/LibHandlerStub;->access$200(Lio/rong/imlib/LibHandlerStub;Landroid/os/RemoteException;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 100
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lio/rong/imlib/LibHandlerStub$1;->onSuccess(Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;)V
    .locals 1

    .line 103
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$1;->val$callback:Lio/rong/imlib/IStringCallback;

    if-eqz v0, :cond_0

    .line 104
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$1;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-static {v0, p1}, Lio/rong/imlib/LibHandlerStub;->access$002(Lio/rong/imlib/LibHandlerStub;Ljava/lang/String;)Ljava/lang/String;

    .line 105
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$1;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-static {v0}, Lio/rong/imlib/LibHandlerStub;->access$100(Lio/rong/imlib/LibHandlerStub;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lio/rong/common/WakeLockUtils;->startNextHeartbeat(Landroid/content/Context;)V

    .line 107
    :try_start_0
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$1;->val$callback:Lio/rong/imlib/IStringCallback;

    invoke-interface {v0, p1}, Lio/rong/imlib/IStringCallback;->onComplete(Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 109
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$1;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-static {v0, p1}, Lio/rong/imlib/LibHandlerStub;->access$200(Lio/rong/imlib/LibHandlerStub;Landroid/os/RemoteException;)V

    :cond_0
    :goto_0
    return-void
.end method
