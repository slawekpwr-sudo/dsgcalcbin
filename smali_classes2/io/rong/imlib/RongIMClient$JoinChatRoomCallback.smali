.class Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;
.super Lio/rong/imlib/RongIMClient$DefaultOperationCallback;
.source "RongIMClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imlib/RongIMClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "JoinChatRoomCallback"
.end annotation


# instance fields
.field private chatRoomId:Ljava/lang/String;

.field private chatRoomIdExist:Z

.field private count:I

.field private isRejoin:Z

.field final synthetic this$0:Lio/rong/imlib/RongIMClient;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient;Lio/rong/imlib/ipc/IpcCallbackProxy;Ljava/lang/String;IZZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/rong/imlib/ipc/IpcCallbackProxy<",
            "Lio/rong/imlib/RongIMClient$OperationCallback;",
            ">;",
            "Ljava/lang/String;",
            "IZZZ)V"
        }
    .end annotation

    .line 3518
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;->this$0:Lio/rong/imlib/RongIMClient;

    .line 3519
    invoke-direct {p0, p1, p2}, Lio/rong/imlib/RongIMClient$DefaultOperationCallback;-><init>(Lio/rong/imlib/RongIMClient;Lio/rong/imlib/ipc/IpcCallbackProxy;)V

    .line 3520
    iput-object p3, p0, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;->chatRoomId:Ljava/lang/String;

    .line 3521
    iput p4, p0, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;->count:I

    .line 3522
    iput-boolean p6, p0, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;->chatRoomIdExist:Z

    .line 3523
    iput-boolean p7, p0, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;->isRejoin:Z

    if-nez p5, :cond_0

    .line 3525
    invoke-static {p1}, Lio/rong/imlib/RongIMClient;->access$2400(Lio/rong/imlib/RongIMClient;)Ljava/util/HashMap;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/HashMap;->clear()V

    .line 3527
    :cond_0
    invoke-static {p1}, Lio/rong/imlib/RongIMClient;->access$2400(Lio/rong/imlib/RongIMClient;)Ljava/util/HashMap;

    move-result-object p2

    new-instance p7, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;

    invoke-direct {p7, p1, p3, p4, p6}, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;-><init>(Lio/rong/imlib/RongIMClient;Ljava/lang/String;IZ)V

    invoke-virtual {p2, p3, p7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3528
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, "; joinMultiCR = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "RongIMClient"

    invoke-static {p2, p1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public onComplete()V
    .locals 5

    .line 3555
    invoke-super {p0}, Lio/rong/imlib/RongIMClient$DefaultOperationCallback;->onComplete()V

    .line 3556
    iget-boolean v0, p0, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;->isRejoin:Z

    if-eqz v0, :cond_0

    const-string v0, "A-rejoin_chatroom-R"

    goto :goto_0

    :cond_0
    const-string v0, "A-join_chatroom-R"

    :goto_0
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    iget-object v2, p0, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;->chatRoomId:Ljava/lang/String;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const/4 v2, 0x4

    const-string v4, "code|room_id"

    invoke-static {v2, v3, v0, v4, v1}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3557
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onComplete: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RongIMClient"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3558
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {v0}, Lio/rong/imlib/RongIMClient;->access$2400(Lio/rong/imlib/RongIMClient;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;->chatRoomId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;

    if-eqz v0, :cond_1

    .line 3560
    iput-boolean v3, v0, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->onceSuccess:Z

    .line 3562
    :cond_1
    invoke-static {}, Lio/rong/imlib/RongIMClient;->access$2900()Lio/rong/imlib/RongIMClient$ChatRoomActionListener;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 3563
    invoke-static {}, Lio/rong/imlib/RongIMClient;->access$2900()Lio/rong/imlib/RongIMClient$ChatRoomActionListener;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;->chatRoomId:Ljava/lang/String;

    invoke-interface {v0, v1}, Lio/rong/imlib/RongIMClient$ChatRoomActionListener;->onJoined(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public onFailure(I)V
    .locals 8

    .line 3533
    invoke-super {p0, p1}, Lio/rong/imlib/RongIMClient$DefaultOperationCallback;->onFailure(I)V

    .line 3534
    iget-boolean v0, p0, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;->isRejoin:Z

    if-eqz v0, :cond_0

    const-string v0, "A-rejoin_chatroom-R"

    goto :goto_0

    :cond_0
    const-string v0, "A-join_chatroom-R"

    :goto_0
    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    iget-object v3, p0, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;->chatRoomId:Ljava/lang/String;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const-string v3, "code|room_id"

    invoke-static {v1, v5, v0, v3, v2}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3535
    invoke-static {p1}, Lio/rong/imlib/RongIMClient$ErrorCode;->valueOf(I)Lio/rong/imlib/RongIMClient$ErrorCode;

    move-result-object v0

    .line 3536
    sget-object v1, Lio/rong/imlib/RongIMClient$ErrorCode;->RC_CHATROOM_NOT_EXIST:Lio/rong/imlib/RongIMClient$ErrorCode;

    invoke-virtual {v0, v1}, Lio/rong/imlib/RongIMClient$ErrorCode;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "join chatroom "

    const-string v3, "RongIMClient"

    if-nez v1, :cond_1

    sget-object v1, Lio/rong/imlib/RongIMClient$ErrorCode;->RC_CHATROOM_IS_FULL:Lio/rong/imlib/RongIMClient$ErrorCode;

    .line 3537
    invoke-virtual {v0, v1}, Lio/rong/imlib/RongIMClient$ErrorCode;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lio/rong/imlib/RongIMClient$ErrorCode;->RC_OPERATION_BLOCKED:Lio/rong/imlib/RongIMClient$ErrorCode;

    .line 3538
    invoke-virtual {v0, v1}, Lio/rong/imlib/RongIMClient$ErrorCode;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 3539
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;->chatRoomId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", re-join after 2s"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3540
    new-instance v0, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;

    iget-object v1, p0, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;->this$0:Lio/rong/imlib/RongIMClient;

    iget-object v2, p0, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;->chatRoomId:Ljava/lang/String;

    iget v3, p0, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;->count:I

    iget-boolean v6, p0, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;->chatRoomIdExist:Z

    invoke-direct {v0, v1, v2, v3, v6}, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;-><init>(Lio/rong/imlib/RongIMClient;Ljava/lang/String;IZ)V

    .line 3541
    iget-object v1, p0, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {v1}, Lio/rong/imlib/RongIMClient;->access$2500(Lio/rong/imlib/RongIMClient;)Ljava/util/HashMap;

    move-result-object v1

    iget-object v2, p0, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;->chatRoomId:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide/16 v1, 0x7d0

    const/4 v3, 0x5

    const/16 v6, 0x40

    new-array v5, v5, [Ljava/lang/Object;

    .line 3543
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    aput-object v7, v5, v4

    const-string v4, "A-rejoin_chatroom-S"

    const-string v7, "retry_after"

    invoke-static {v3, v6, v4, v7, v5}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3544
    iget-object v3, p0, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {v3}, Lio/rong/imlib/RongIMClient;->access$2600(Lio/rong/imlib/RongIMClient;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    .line 3546
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;->chatRoomId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " error : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3548
    :goto_1
    invoke-static {}, Lio/rong/imlib/RongIMClient;->access$2900()Lio/rong/imlib/RongIMClient$ChatRoomActionListener;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 3549
    invoke-static {}, Lio/rong/imlib/RongIMClient;->access$2900()Lio/rong/imlib/RongIMClient$ChatRoomActionListener;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;->chatRoomId:Ljava/lang/String;

    invoke-static {p1}, Lio/rong/imlib/RongIMClient$ErrorCode;->valueOf(I)Lio/rong/imlib/RongIMClient$ErrorCode;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Lio/rong/imlib/RongIMClient$ChatRoomActionListener;->onError(Ljava/lang/String;Lio/rong/imlib/RongIMClient$ErrorCode;)V

    :cond_2
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 3569
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JoinChatRoomCallback{chatRoomId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;->chatRoomId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;->count:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", chatRoomIdExist="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;->chatRoomIdExist:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
