.class Lio/rong/imlib/LibHandlerStub$8;
.super Ljava/lang/Object;
.source "LibHandlerStub.java"

# interfaces
.implements Lio/rong/imlib/NativeClient$IResultCallbackEx;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/LibHandlerStub;->getChatroomHistoryMessages(Ljava/lang/String;JIILio/rong/imlib/IChatRoomHistoryMessageCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/rong/imlib/NativeClient$IResultCallbackEx<",
        "Ljava/util/List<",
        "Lio/rong/imlib/model/Message;",
        ">;",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/LibHandlerStub;

.field final synthetic val$callback:Lio/rong/imlib/IChatRoomHistoryMessageCallback;


# direct methods
.method constructor <init>(Lio/rong/imlib/LibHandlerStub;Lio/rong/imlib/IChatRoomHistoryMessageCallback;)V
    .locals 0

    .line 481
    iput-object p1, p0, Lio/rong/imlib/LibHandlerStub$8;->this$0:Lio/rong/imlib/LibHandlerStub;

    iput-object p2, p0, Lio/rong/imlib/LibHandlerStub$8;->val$callback:Lio/rong/imlib/IChatRoomHistoryMessageCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(I)V
    .locals 1

    .line 499
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$8;->val$callback:Lio/rong/imlib/IChatRoomHistoryMessageCallback;

    if-eqz v0, :cond_0

    .line 501
    :try_start_0
    invoke-interface {v0, p1}, Lio/rong/imlib/IChatRoomHistoryMessageCallback;->onFailure(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 503
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$8;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-static {v0, p1}, Lio/rong/imlib/LibHandlerStub;->access$200(Lio/rong/imlib/LibHandlerStub;Landroid/os/RemoteException;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 481
    check-cast p1, Ljava/util/List;

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p0, p1, p2}, Lio/rong/imlib/LibHandlerStub$8;->onSuccess(Ljava/util/List;Ljava/lang/Long;)V

    return-void
.end method

.method public onSuccess(Ljava/util/List;Ljava/lang/Long;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/rong/imlib/model/Message;",
            ">;",
            "Ljava/lang/Long;",
            ")V"
        }
    .end annotation

    .line 484
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$8;->val$callback:Lio/rong/imlib/IChatRoomHistoryMessageCallback;

    if-eqz v0, :cond_2

    if-eqz p1, :cond_1

    .line 486
    :try_start_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 489
    :cond_0
    iget-object v0, p0, Lio/rong/imlib/LibHandlerStub$8;->val$callback:Lio/rong/imlib/IChatRoomHistoryMessageCallback;

    new-instance v1, Lio/rong/imlib/model/RemoteModelWrap;

    const-class v2, Lio/rong/imlib/model/Message;

    invoke-static {p1, v2}, Lio/rong/imlib/model/RongListWrap;->obtain(Ljava/util/List;Ljava/lang/Class;)Lio/rong/imlib/model/RongListWrap;

    move-result-object p1

    invoke-direct {v1, p1}, Lio/rong/imlib/model/RemoteModelWrap;-><init>(Landroid/os/Parcelable;)V

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    invoke-interface {v0, v1, p1, p2}, Lio/rong/imlib/IChatRoomHistoryMessageCallback;->onComplete(Lio/rong/imlib/model/RemoteModelWrap;J)V

    goto :goto_1

    .line 487
    :cond_1
    :goto_0
    iget-object p1, p0, Lio/rong/imlib/LibHandlerStub$8;->val$callback:Lio/rong/imlib/IChatRoomHistoryMessageCallback;

    const/4 v0, 0x0

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lio/rong/imlib/IChatRoomHistoryMessageCallback;->onComplete(Lio/rong/imlib/model/RemoteModelWrap;J)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 492
    iget-object p2, p0, Lio/rong/imlib/LibHandlerStub$8;->this$0:Lio/rong/imlib/LibHandlerStub;

    invoke-static {p2, p1}, Lio/rong/imlib/LibHandlerStub;->access$200(Lio/rong/imlib/LibHandlerStub;Landroid/os/RemoteException;)V

    :cond_2
    :goto_1
    return-void
.end method
