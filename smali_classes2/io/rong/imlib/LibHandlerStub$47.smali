.class Lio/rong/imlib/LibHandlerStub$47;
.super Ljava/lang/Object;
.source "LibHandlerStub.java"

# interfaces
.implements Lio/rong/common/fwlog/FwLog$ILogEventCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/LibHandlerStub;->setFwLogListenerForSubProcess(Lio/rong/imlib/IFwLogCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/LibHandlerStub;

.field final synthetic val$callback:Lio/rong/imlib/IFwLogCallback;


# direct methods
.method constructor <init>(Lio/rong/imlib/LibHandlerStub;Lio/rong/imlib/IFwLogCallback;)V
    .locals 0

    .line 2439
    iput-object p1, p0, Lio/rong/imlib/LibHandlerStub$47;->this$0:Lio/rong/imlib/LibHandlerStub;

    iput-object p2, p0, Lio/rong/imlib/LibHandlerStub$47;->val$callback:Lio/rong/imlib/IFwLogCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGetProtocolLogStatus()I
    .locals 2

    .line 2487
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$47;->val$callback:Lio/rong/imlib/IFwLogCallback;

    if-eqz v0, :cond_0

    .line 2489
    :try_start_0
    invoke-interface {v0}, Lio/rong/imlib/IFwLogCallback;->onGetProtocolLogStatus()I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 2491
    iget-object v1, p0, Lio/rong/imlib/LibHandlerStub$47;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-static {v1, v0}, Lio/rong/imlib/LibHandlerStub;->access$200(Lio/rong/imlib/LibHandlerStub;Landroid/os/RemoteException;)V

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onLogEventFromSubProcess(JIILjava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 2442
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$47;->val$callback:Lio/rong/imlib/IFwLogCallback;

    if-eqz v0, :cond_0

    move-wide v1, p1

    move v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    .line 2444
    :try_start_0
    invoke-interface/range {v0 .. v6}, Lio/rong/imlib/IFwLogCallback;->onLogEventFromSubProcess(JIILjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 2446
    iget-object p2, p0, Lio/rong/imlib/LibHandlerStub$47;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-static {p2, p1}, Lio/rong/imlib/LibHandlerStub;->access$200(Lio/rong/imlib/LibHandlerStub;Landroid/os/RemoteException;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public onSetLogMonitorEventFromSubProcess(I)V
    .locals 1

    .line 2453
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$47;->val$callback:Lio/rong/imlib/IFwLogCallback;

    if-eqz v0, :cond_0

    .line 2455
    :try_start_0
    invoke-interface {v0, p1}, Lio/rong/imlib/IFwLogCallback;->onSetLogMonitorEventFromSubProcess(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 2457
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$47;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-static {v0, p1}, Lio/rong/imlib/LibHandlerStub;->access$200(Lio/rong/imlib/LibHandlerStub;Landroid/os/RemoteException;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public onSetTokenEventFromSubProcess(Ljava/lang/String;)V
    .locals 1

    .line 2464
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$47;->val$callback:Lio/rong/imlib/IFwLogCallback;

    if-eqz v0, :cond_0

    .line 2466
    :try_start_0
    invoke-interface {v0, p1}, Lio/rong/imlib/IFwLogCallback;->onSetTokenEventFromSubProcess(Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 2468
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$47;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-static {v0, p1}, Lio/rong/imlib/LibHandlerStub;->access$200(Lio/rong/imlib/LibHandlerStub;Landroid/os/RemoteException;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public onSetUserIdEventFromSubProcess(Ljava/lang/String;)V
    .locals 1

    .line 2475
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$47;->val$callback:Lio/rong/imlib/IFwLogCallback;

    if-eqz v0, :cond_0

    .line 2477
    :try_start_0
    invoke-interface {v0, p1}, Lio/rong/imlib/IFwLogCallback;->onSetUserIdEventFromSubProcess(Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 2479
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$47;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-static {v0, p1}, Lio/rong/imlib/LibHandlerStub;->access$200(Lio/rong/imlib/LibHandlerStub;Landroid/os/RemoteException;)V

    :cond_0
    :goto_0
    return-void
.end method
