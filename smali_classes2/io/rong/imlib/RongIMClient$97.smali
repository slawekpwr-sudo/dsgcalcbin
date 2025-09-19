.class Lio/rong/imlib/RongIMClient$97;
.super Ljava/lang/Object;
.source "RongIMClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient;->joinChatRoom(Ljava/lang/String;ILio/rong/imlib/RongIMClient$OperationCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/RongIMClient;

.field final synthetic val$callback:Lio/rong/imlib/RongIMClient$OperationCallback;

.field final synthetic val$chatRoomId:Ljava/lang/String;

.field final synthetic val$defMessageCount:I

.field final synthetic val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient;Ljava/lang/String;Lio/rong/imlib/ipc/IpcCallbackProxy;ILio/rong/imlib/RongIMClient$OperationCallback;)V
    .locals 0

    .line 5679
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$97;->this$0:Lio/rong/imlib/RongIMClient;

    iput-object p2, p0, Lio/rong/imlib/RongIMClient$97;->val$chatRoomId:Ljava/lang/String;

    iput-object p3, p0, Lio/rong/imlib/RongIMClient$97;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iput p4, p0, Lio/rong/imlib/RongIMClient$97;->val$defMessageCount:I

    iput-object p5, p0, Lio/rong/imlib/RongIMClient$97;->val$callback:Lio/rong/imlib/RongIMClient$OperationCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 13

    .line 5682
    invoke-static {}, Lio/rong/imlib/RongIMClient;->access$2900()Lio/rong/imlib/RongIMClient$ChatRoomActionListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 5683
    invoke-static {}, Lio/rong/imlib/RongIMClient;->access$2900()Lio/rong/imlib/RongIMClient$ChatRoomActionListener;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imlib/RongIMClient$97;->val$chatRoomId:Ljava/lang/String;

    invoke-interface {v0, v1}, Lio/rong/imlib/RongIMClient$ChatRoomActionListener;->onJoining(Ljava/lang/String;)V

    .line 5685
    :cond_0
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$97;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {v0}, Lio/rong/imlib/RongIMClient;->access$700(Lio/rong/imlib/RongIMClient;)Lio/rong/imlib/IHandler;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "A-join_chatroom-R"

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v0, :cond_1

    .line 5687
    :try_start_0
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$97;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {v0}, Lio/rong/imlib/RongIMClient;->access$700(Lio/rong/imlib/RongIMClient;)Lio/rong/imlib/IHandler;

    move-result-object v0

    invoke-interface {v0}, Lio/rong/imlib/IHandler;->getJoinMultiChatRoomEnable()Z

    move-result v10

    .line 5688
    new-instance v0, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;

    iget-object v6, p0, Lio/rong/imlib/RongIMClient$97;->this$0:Lio/rong/imlib/RongIMClient;

    iget-object v7, p0, Lio/rong/imlib/RongIMClient$97;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v8, p0, Lio/rong/imlib/RongIMClient$97;->val$chatRoomId:Ljava/lang/String;

    iget v9, p0, Lio/rong/imlib/RongIMClient$97;->val$defMessageCount:I

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v5, v0

    invoke-direct/range {v5 .. v12}, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;-><init>(Lio/rong/imlib/RongIMClient;Lio/rong/imlib/ipc/IpcCallbackProxy;Ljava/lang/String;IZZZ)V

    .line 5689
    iget-object v5, p0, Lio/rong/imlib/RongIMClient$97;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {v5}, Lio/rong/imlib/RongIMClient;->access$700(Lio/rong/imlib/RongIMClient;)Lio/rong/imlib/IHandler;

    move-result-object v5

    iget-object v6, p0, Lio/rong/imlib/RongIMClient$97;->val$chatRoomId:Ljava/lang/String;

    iget v7, p0, Lio/rong/imlib/RongIMClient$97;->val$defMessageCount:I

    invoke-interface {v5, v6, v7, v0}, Lio/rong/imlib/IHandler;->joinChatRoom(Ljava/lang/String;ILio/rong/imlib/IOperationCallback;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, -0x1

    .line 5691
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v1

    iget-object v1, p0, Lio/rong/imlib/RongIMClient$97;->val$chatRoomId:Ljava/lang/String;

    aput-object v1, v5, v4

    invoke-static {v0}, Lio/rong/common/fwlog/FwLog;->stackToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v5, v3

    const-string v0, "code|room_id|stacks"

    invoke-static {v4, v4, v2, v0, v5}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 5692
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$97;->val$callback:Lio/rong/imlib/RongIMClient$OperationCallback;

    sget-object v1, Lio/rong/imlib/RongIMClient$ErrorCode;->IPC_DISCONNECT:Lio/rong/imlib/RongIMClient$ErrorCode;

    invoke-virtual {v0, v1}, Lio/rong/imlib/RongIMClient$OperationCallback;->onFail(Lio/rong/imlib/RongIMClient$ErrorCode;)V

    .line 5693
    invoke-static {}, Lio/rong/imlib/RongIMClient;->access$2900()Lio/rong/imlib/RongIMClient$ChatRoomActionListener;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 5694
    invoke-static {}, Lio/rong/imlib/RongIMClient;->access$2900()Lio/rong/imlib/RongIMClient$ChatRoomActionListener;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imlib/RongIMClient$97;->val$chatRoomId:Ljava/lang/String;

    sget-object v2, Lio/rong/imlib/RongIMClient$ErrorCode;->IPC_DISCONNECT:Lio/rong/imlib/RongIMClient$ErrorCode;

    invoke-interface {v0, v1, v2}, Lio/rong/imlib/RongIMClient$ChatRoomActionListener;->onError(Ljava/lang/String;Lio/rong/imlib/RongIMClient$ErrorCode;)V

    goto :goto_0

    :cond_1
    new-array v0, v3, [Ljava/lang/Object;

    .line 5698
    sget-object v5, Lio/rong/imlib/RongIMClient$ErrorCode;->IPC_DISCONNECT:Lio/rong/imlib/RongIMClient$ErrorCode;

    invoke-static {v5}, Lio/rong/imlib/RongIMClient$ErrorCode;->access$1800(Lio/rong/imlib/RongIMClient$ErrorCode;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v0, v1

    iget-object v1, p0, Lio/rong/imlib/RongIMClient$97;->val$chatRoomId:Ljava/lang/String;

    aput-object v1, v0, v4

    const-string v1, "code|room_id"

    invoke-static {v3, v4, v2, v1, v0}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 5699
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$97;->val$callback:Lio/rong/imlib/RongIMClient$OperationCallback;

    sget-object v1, Lio/rong/imlib/RongIMClient$ErrorCode;->IPC_DISCONNECT:Lio/rong/imlib/RongIMClient$ErrorCode;

    invoke-virtual {v0, v1}, Lio/rong/imlib/RongIMClient$OperationCallback;->onFail(Lio/rong/imlib/RongIMClient$ErrorCode;)V

    .line 5700
    invoke-static {}, Lio/rong/imlib/RongIMClient;->access$2900()Lio/rong/imlib/RongIMClient$ChatRoomActionListener;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 5701
    invoke-static {}, Lio/rong/imlib/RongIMClient;->access$2900()Lio/rong/imlib/RongIMClient$ChatRoomActionListener;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imlib/RongIMClient$97;->val$chatRoomId:Ljava/lang/String;

    sget-object v2, Lio/rong/imlib/RongIMClient$ErrorCode;->IPC_DISCONNECT:Lio/rong/imlib/RongIMClient$ErrorCode;

    invoke-interface {v0, v1, v2}, Lio/rong/imlib/RongIMClient$ChatRoomActionListener;->onError(Ljava/lang/String;Lio/rong/imlib/RongIMClient$ErrorCode;)V

    :cond_2
    :goto_0
    return-void
.end method
