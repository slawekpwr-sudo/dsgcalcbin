.class Lio/rong/imlib/LibHandlerStub$18;
.super Ljava/lang/Object;
.source "LibHandlerStub.java"

# interfaces
.implements Lio/rong/imlib/NativeClient$IResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/LibHandlerStub;->createDiscussion(Ljava/lang/String;Ljava/util/List;Lio/rong/imlib/IResultCallback;)V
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

.field final synthetic val$callback:Lio/rong/imlib/IResultCallback;

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$userIds:Ljava/util/List;


# direct methods
.method constructor <init>(Lio/rong/imlib/LibHandlerStub;Lio/rong/imlib/IResultCallback;Ljava/lang/String;Ljava/util/List;)V
    .locals 0

    .line 1098
    iput-object p1, p0, Lio/rong/imlib/LibHandlerStub$18;->this$0:Lio/rong/imlib/LibHandlerStub;

    iput-object p2, p0, Lio/rong/imlib/LibHandlerStub$18;->val$callback:Lio/rong/imlib/IResultCallback;

    iput-object p3, p0, Lio/rong/imlib/LibHandlerStub$18;->val$name:Ljava/lang/String;

    iput-object p4, p0, Lio/rong/imlib/LibHandlerStub$18;->val$userIds:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(I)V
    .locals 1

    .line 1114
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$18;->val$callback:Lio/rong/imlib/IResultCallback;

    if-eqz v0, :cond_0

    .line 1116
    :try_start_0
    invoke-interface {v0, p1}, Lio/rong/imlib/IResultCallback;->onFailure(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1118
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$18;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-static {v0, p1}, Lio/rong/imlib/LibHandlerStub;->access$200(Lio/rong/imlib/LibHandlerStub;Landroid/os/RemoteException;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 1098
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lio/rong/imlib/LibHandlerStub$18;->onSuccess(Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;)V
    .locals 7

    .line 1101
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$18;->val$callback:Lio/rong/imlib/IResultCallback;

    if-eqz v0, :cond_0

    .line 1102
    new-instance v0, Lio/rong/imlib/model/Discussion;

    iget-object v3, p0, Lio/rong/imlib/LibHandlerStub$18;->val$name:Ljava/lang/String;

    iget-object v1, p0, Lio/rong/imlib/LibHandlerStub$18;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-static {v1}, Lio/rong/imlib/LibHandlerStub;->access$000(Lio/rong/imlib/LibHandlerStub;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    iget-object v6, p0, Lio/rong/imlib/LibHandlerStub$18;->val$userIds:Ljava/util/List;

    move-object v1, v0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lio/rong/imlib/model/Discussion;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/util/List;)V

    .line 1103
    new-instance p1, Lio/rong/imlib/model/RemoteModelWrap;

    invoke-direct {p1, v0}, Lio/rong/imlib/model/RemoteModelWrap;-><init>(Landroid/os/Parcelable;)V

    .line 1105
    :try_start_0
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$18;->val$callback:Lio/rong/imlib/IResultCallback;

    invoke-interface {v0, p1}, Lio/rong/imlib/IResultCallback;->onComplete(Lio/rong/imlib/model/RemoteModelWrap;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1107
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$18;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-static {v0, p1}, Lio/rong/imlib/LibHandlerStub;->access$200(Lio/rong/imlib/LibHandlerStub;Landroid/os/RemoteException;)V

    :cond_0
    :goto_0
    return-void
.end method
