.class Lio/rong/imlib/RongIMClient$99;
.super Ljava/lang/Object;
.source "RongIMClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient;->joinExistChatRoom(Ljava/lang/String;ILio/rong/imlib/RongIMClient$OperationCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/RongIMClient;

.field final synthetic val$chatRoomId:Ljava/lang/String;

.field final synthetic val$defMessageCount:I

.field final synthetic val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient;Lio/rong/imlib/ipc/IpcCallbackProxy;Ljava/lang/String;I)V
    .locals 0

    .line 5752
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$99;->this$0:Lio/rong/imlib/RongIMClient;

    iput-object p2, p0, Lio/rong/imlib/RongIMClient$99;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iput-object p3, p0, Lio/rong/imlib/RongIMClient$99;->val$chatRoomId:Ljava/lang/String;

    iput p4, p0, Lio/rong/imlib/RongIMClient$99;->val$defMessageCount:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 19

    move-object/from16 v1, p0

    .line 5755
    new-instance v10, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;

    iget-object v3, v1, Lio/rong/imlib/RongIMClient$99;->this$0:Lio/rong/imlib/RongIMClient;

    iget-object v4, v1, Lio/rong/imlib/RongIMClient$99;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v5, v1, Lio/rong/imlib/RongIMClient$99;->val$chatRoomId:Ljava/lang/String;

    iget v6, v1, Lio/rong/imlib/RongIMClient$99;->val$defMessageCount:I

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    move-object v2, v10

    invoke-direct/range {v2 .. v9}, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;-><init>(Lio/rong/imlib/RongIMClient;Lio/rong/imlib/ipc/IpcCallbackProxy;Ljava/lang/String;IZZZ)V

    .line 5756
    invoke-static {}, Lio/rong/imlib/RongIMClient;->access$2900()Lio/rong/imlib/RongIMClient$ChatRoomActionListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 5757
    invoke-static {}, Lio/rong/imlib/RongIMClient;->access$2900()Lio/rong/imlib/RongIMClient$ChatRoomActionListener;

    move-result-object v0

    iget-object v2, v1, Lio/rong/imlib/RongIMClient$99;->val$chatRoomId:Ljava/lang/String;

    invoke-interface {v0, v2}, Lio/rong/imlib/RongIMClient$ChatRoomActionListener;->onJoining(Ljava/lang/String;)V

    .line 5759
    :cond_0
    iget-object v0, v1, Lio/rong/imlib/RongIMClient$99;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {v0}, Lio/rong/imlib/RongIMClient;->access$700(Lio/rong/imlib/RongIMClient;)Lio/rong/imlib/IHandler;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v2, 0x0

    .line 5761
    :try_start_0
    iget-object v0, v1, Lio/rong/imlib/RongIMClient$99;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {v0}, Lio/rong/imlib/RongIMClient;->access$700(Lio/rong/imlib/RongIMClient;)Lio/rong/imlib/IHandler;

    move-result-object v0

    invoke-interface {v0}, Lio/rong/imlib/IHandler;->getJoinMultiChatRoomEnable()Z

    move-result v16

    .line 5762
    iget-object v0, v1, Lio/rong/imlib/RongIMClient$99;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {v0}, Lio/rong/imlib/RongIMClient;->access$700(Lio/rong/imlib/RongIMClient;)Lio/rong/imlib/IHandler;

    move-result-object v0

    iget-object v3, v1, Lio/rong/imlib/RongIMClient$99;->val$chatRoomId:Ljava/lang/String;

    iget v4, v1, Lio/rong/imlib/RongIMClient$99;->val$defMessageCount:I

    new-instance v5, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;

    iget-object v12, v1, Lio/rong/imlib/RongIMClient$99;->this$0:Lio/rong/imlib/RongIMClient;

    iget-object v13, v1, Lio/rong/imlib/RongIMClient$99;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v14, v1, Lio/rong/imlib/RongIMClient$99;->val$chatRoomId:Ljava/lang/String;

    iget v15, v1, Lio/rong/imlib/RongIMClient$99;->val$defMessageCount:I

    const/16 v17, 0x1

    const/16 v18, 0x0

    move-object v11, v5

    invoke-direct/range {v11 .. v18}, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;-><init>(Lio/rong/imlib/RongIMClient;Lio/rong/imlib/ipc/IpcCallbackProxy;Ljava/lang/String;IZZZ)V

    invoke-interface {v0, v3, v4, v5, v2}, Lio/rong/imlib/IHandler;->joinExistChatRoom(Ljava/lang/String;ILio/rong/imlib/IOperationCallback;Z)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, -0x1

    .line 5764
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v2

    iget-object v2, v1, Lio/rong/imlib/RongIMClient$99;->val$chatRoomId:Ljava/lang/String;

    const/4 v4, 0x1

    aput-object v2, v3, v4

    const/4 v2, 0x2

    invoke-static {v0}, Lio/rong/common/fwlog/FwLog;->stackToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v2

    const-string v2, "A-join_chatroom-R"

    const-string v5, "code|room_id|stacks"

    invoke-static {v4, v4, v2, v5, v3}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 5765
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 5766
    sget-object v0, Lio/rong/imlib/RongIMClient$ErrorCode;->IPC_DISCONNECT:Lio/rong/imlib/RongIMClient$ErrorCode;

    invoke-virtual {v0}, Lio/rong/imlib/RongIMClient$ErrorCode;->getValue()I

    move-result v0

    invoke-virtual {v10, v0}, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;->onFailure(I)V

    goto :goto_0

    .line 5769
    :cond_1
    sget-object v0, Lio/rong/imlib/RongIMClient$ErrorCode;->IPC_DISCONNECT:Lio/rong/imlib/RongIMClient$ErrorCode;

    invoke-virtual {v0}, Lio/rong/imlib/RongIMClient$ErrorCode;->getValue()I

    move-result v0

    invoke-virtual {v10, v0}, Lio/rong/imlib/RongIMClient$JoinChatRoomCallback;->onFailure(I)V

    :goto_0
    return-void
.end method
