.class Lio/rong/imlib/LibHandlerStub$12;
.super Ljava/lang/Object;
.source "LibHandlerStub.java"

# interfaces
.implements Lio/rong/imlib/NativeClient$IResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/LibHandlerStub;->setPushSetting(ILjava/lang/String;Lio/rong/imlib/ISetPushSettingCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/rong/imlib/NativeClient$IResultCallback<",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/LibHandlerStub;

.field final synthetic val$callback:Lio/rong/imlib/ISetPushSettingCallback;


# direct methods
.method constructor <init>(Lio/rong/imlib/LibHandlerStub;Lio/rong/imlib/ISetPushSettingCallback;)V
    .locals 0

    .line 602
    iput-object p1, p0, Lio/rong/imlib/LibHandlerStub$12;->this$0:Lio/rong/imlib/LibHandlerStub;

    iput-object p2, p0, Lio/rong/imlib/LibHandlerStub$12;->val$callback:Lio/rong/imlib/ISetPushSettingCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(I)V
    .locals 1

    .line 617
    :try_start_0
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$12;->val$callback:Lio/rong/imlib/ISetPushSettingCallback;

    invoke-interface {v0, p1}, Lio/rong/imlib/ISetPushSettingCallback;->onFailure(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 619
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$12;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-static {v0, p1}, Lio/rong/imlib/LibHandlerStub;->access$200(Lio/rong/imlib/LibHandlerStub;Landroid/os/RemoteException;)V

    :goto_0
    return-void
.end method

.method public onSuccess(Ljava/lang/Long;)V
    .locals 1

    .line 605
    iget-object p1, p0, Lio/rong/imlib/LibHandlerStub$12;->val$callback:Lio/rong/imlib/ISetPushSettingCallback;

    if-eqz p1, :cond_0

    .line 607
    :try_start_0
    invoke-interface {p1}, Lio/rong/imlib/ISetPushSettingCallback;->onComplete()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 609
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$12;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-static {v0, p1}, Lio/rong/imlib/LibHandlerStub;->access$200(Lio/rong/imlib/LibHandlerStub;Landroid/os/RemoteException;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 602
    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p0, p1}, Lio/rong/imlib/LibHandlerStub$12;->onSuccess(Ljava/lang/Long;)V

    return-void
.end method
