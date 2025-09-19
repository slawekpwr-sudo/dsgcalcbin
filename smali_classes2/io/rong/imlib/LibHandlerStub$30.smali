.class Lio/rong/imlib/LibHandlerStub$30;
.super Ljava/lang/Object;
.source "LibHandlerStub.java"

# interfaces
.implements Lio/rong/imlib/NativeClient$GetNotificationQuietHoursCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/LibHandlerStub;->getNotificationQuietHours(Lio/rong/imlib/IGetNotificationQuietHoursCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/LibHandlerStub;

.field final synthetic val$callback:Lio/rong/imlib/IGetNotificationQuietHoursCallback;


# direct methods
.method constructor <init>(Lio/rong/imlib/LibHandlerStub;Lio/rong/imlib/IGetNotificationQuietHoursCallback;)V
    .locals 0

    .line 1547
    iput-object p1, p0, Lio/rong/imlib/LibHandlerStub$30;->this$0:Lio/rong/imlib/LibHandlerStub;

    iput-object p2, p0, Lio/rong/imlib/LibHandlerStub$30;->val$callback:Lio/rong/imlib/IGetNotificationQuietHoursCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(I)V
    .locals 1

    .line 1550
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$30;->val$callback:Lio/rong/imlib/IGetNotificationQuietHoursCallback;

    if-eqz v0, :cond_0

    .line 1552
    :try_start_0
    invoke-interface {v0, p1}, Lio/rong/imlib/IGetNotificationQuietHoursCallback;->onError(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1554
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public onSuccess(Ljava/lang/String;I)V
    .locals 1

    .line 1561
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$30;->val$callback:Lio/rong/imlib/IGetNotificationQuietHoursCallback;

    if-eqz v0, :cond_0

    .line 1563
    :try_start_0
    invoke-interface {v0, p1, p2}, Lio/rong/imlib/IGetNotificationQuietHoursCallback;->onSuccess(Ljava/lang/String;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1565
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method
