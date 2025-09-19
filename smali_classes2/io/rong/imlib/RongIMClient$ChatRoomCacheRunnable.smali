.class Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;
.super Ljava/lang/Object;
.source "RongIMClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imlib/RongIMClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ChatRoomCacheRunnable"
.end annotation


# instance fields
.field chatRoomId:Ljava/lang/String;

.field chatRoomIdExist:Z

.field count:I

.field onceSuccess:Z

.field final synthetic this$0:Lio/rong/imlib/RongIMClient;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient;Ljava/lang/String;IZ)V
    .locals 0

    .line 3468
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3469
    iput p3, p0, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->count:I

    .line 3470
    iput-object p2, p0, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->chatRoomId:Ljava/lang/String;

    .line 3471
    iput-boolean p4, p0, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->chatRoomIdExist:Z

    return-void
.end method


# virtual methods
.method public run()V
    .locals 18

    move-object/from16 v1, p0

    .line 3476
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "re-join chatroom "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "RongIMClient"

    invoke-static {v2, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3477
    iget-object v0, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {v0}, Lio/rong/imlib/RongIMClient;->access$2500(Lio/rong/imlib/RongIMClient;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v3, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->chatRoomId:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3478
    iget-object v0, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {v0}, Lio/rong/imlib/RongIMClient;->access$700(Lio/rong/imlib/RongIMClient;)Lio/rong/imlib/IHandler;

    move-result-object v0

    if-eqz v0, :cond_5

    iget-object v0, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {v0}, Lio/rong/imlib/RongIMClient;->access$1000(Lio/rong/imlib/RongIMClient;)Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    move-result-object v0

    sget-object v3, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->CONNECTED:Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    invoke-virtual {v0, v3}, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x3

    const/16 v6, 0x40

    const/4 v8, 0x1

    .line 3480
    :try_start_0
    new-instance v11, Lio/rong/imlib/ipc/IpcCallbackProxy;

    const/4 v0, 0x0

    invoke-direct {v11, v0}, Lio/rong/imlib/ipc/IpcCallbackProxy;-><init>(Ljava/lang/Object;)V

    .line 3481
    invoke-static {}, Lio/rong/imlib/RongIMClient;->access$2900()Lio/rong/imlib/RongIMClient$ChatRoomActionListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3482
    invoke-static {}, Lio/rong/imlib/RongIMClient;->access$2900()Lio/rong/imlib/RongIMClient$ChatRoomActionListener;

    move-result-object v0

    iget-object v9, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->chatRoomId:Ljava/lang/String;

    invoke-interface {v0, v9}, Lio/rong/imlib/RongIMClient$ChatRoomActionListener;->onJoining(Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x4

    const-string v9, "A-rejoin_chatroom-T"

    const-string v10, "room_id|existed|count"

    new-array v12, v5, [Ljava/lang/Object;

    .line 3484
    iget-object v13, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->chatRoomId:Ljava/lang/String;

    aput-object v13, v12, v4

    iget-boolean v13, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->chatRoomIdExist:Z

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    aput-object v13, v12, v8

    iget-boolean v13, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->onceSuccess:Z

    if-eqz v13, :cond_1

    const/4 v13, -0x1

    goto :goto_0

    :cond_1
    iget v13, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->count:I

    :goto_0
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v12, v3

    invoke-static {v0, v6, v9, v10, v12}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3485
    iget-boolean v0, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->chatRoomIdExist:Z

    if-eqz v0, :cond_3

    .line 3486
    iget-object v0, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {v0}, Lio/rong/imlib/RongIMClient;->access$700(Lio/rong/imlib/RongIMClient;)Lio/rong/imlib/IHandler;

    move-result-object v0

    iget-object v15, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->chatRoomId:Ljava/lang/String;

    iget-boolean v9, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->onceSuccess:Z

    if-eqz v9, :cond_2

    const/4 v14, -0x1

    goto :goto_1

    :cond_2
    iget v9, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->count:I

    move v14, v9

    :goto_1
    new-instance v13, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;

    iget-object v10, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->this$0:Lio/rong/imlib/RongIMClient;

    iget-object v12, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->chatRoomId:Ljava/lang/String;

    iget v9, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->count:I

    iget-object v6, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {v6}, Lio/rong/imlib/RongIMClient;->access$700(Lio/rong/imlib/RongIMClient;)Lio/rong/imlib/IHandler;

    move-result-object v6

    invoke-interface {v6}, Lio/rong/imlib/IHandler;->getJoinMultiChatRoomEnable()Z

    move-result v6

    iget-boolean v3, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->chatRoomIdExist:Z

    const/16 v16, 0x1

    move/from16 v17, v9

    move-object v9, v13

    move-object v4, v13

    move/from16 v13, v17

    move v7, v14

    move v14, v6

    move-object v6, v15

    move v15, v3

    invoke-direct/range {v9 .. v16}, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;-><init>(Lio/rong/imlib/RongIMClient;Lio/rong/imlib/ipc/IpcCallbackProxy;Ljava/lang/String;IZZZ)V

    invoke-interface {v0, v6, v7, v4, v8}, Lio/rong/imlib/IHandler;->joinExistChatRoom(Ljava/lang/String;ILio/rong/imlib/IOperationCallback;Z)V

    goto/16 :goto_3

    .line 3488
    :cond_3
    iget-object v0, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {v0}, Lio/rong/imlib/RongIMClient;->access$700(Lio/rong/imlib/RongIMClient;)Lio/rong/imlib/IHandler;

    move-result-object v0

    iget-object v3, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->chatRoomId:Ljava/lang/String;

    iget-boolean v4, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->onceSuccess:Z

    if-eqz v4, :cond_4

    const/4 v7, -0x1

    goto :goto_2

    :cond_4
    iget v7, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->count:I

    :goto_2
    new-instance v4, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;

    iget-object v10, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->this$0:Lio/rong/imlib/RongIMClient;

    iget-object v12, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->chatRoomId:Ljava/lang/String;

    iget v13, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->count:I

    iget-object v6, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {v6}, Lio/rong/imlib/RongIMClient;->access$700(Lio/rong/imlib/RongIMClient;)Lio/rong/imlib/IHandler;

    move-result-object v6

    invoke-interface {v6}, Lio/rong/imlib/IHandler;->getJoinMultiChatRoomEnable()Z

    move-result v14

    iget-boolean v15, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->chatRoomIdExist:Z

    const/16 v16, 0x1

    move-object v9, v4

    invoke-direct/range {v9 .. v16}, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;-><init>(Lio/rong/imlib/RongIMClient;Lio/rong/imlib/ipc/IpcCallbackProxy;Ljava/lang/String;IZZZ)V

    invoke-interface {v0, v3, v7, v4}, Lio/rong/imlib/IHandler;->reJoinChatRoom(Ljava/lang/String;ILio/rong/imlib/IOperationCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    new-array v3, v5, [Ljava/lang/Object;

    const/4 v4, -0x1

    .line 3490
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    iget-object v4, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->chatRoomId:Ljava/lang/String;

    aput-object v4, v3, v8

    invoke-static {v0}, Lio/rong/common/fwlog/FwLog;->stackToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x2

    aput-object v4, v3, v5

    const-string v4, "A-rejoin_chatroom-R"

    const-string v5, "code|room_id|stacks"

    const/16 v6, 0x40

    invoke-static {v8, v6, v4, v5, v3}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3491
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const-string v0, "re-join chatroom exception"

    .line 3493
    invoke-static {v2, v0}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 3496
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "re-join chatroom error : "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {v3}, Lio/rong/imlib/RongIMClient;->access$1000(Lio/rong/imlib/RongIMClient;)Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", mLibHandler = "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {v3}, Lio/rong/imlib/RongIMClient;->access$700(Lio/rong/imlib/RongIMClient;)Lio/rong/imlib/IHandler;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_3
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 3502
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ChatRoomCacheRunnable{chatRoomId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->chatRoomId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", count="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->count:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", onceSuccess="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->onceSuccess:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", chatRoomIdExist="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->chatRoomIdExist:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", state=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lio/rong/imlib/RongIMClient$ChatRoomCacheRunnable;->this$0:Lio/rong/imlib/RongIMClient;

    .line 3507
    invoke-static {v2}, Lio/rong/imlib/RongIMClient;->access$1000(Lio/rong/imlib/RongIMClient;)Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
