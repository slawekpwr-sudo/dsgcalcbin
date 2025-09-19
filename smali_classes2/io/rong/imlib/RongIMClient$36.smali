.class Lio/rong/imlib/RongIMClient$36;
.super Ljava/lang/Object;
.source "RongIMClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient;->getChatroomHistoryMessages(Ljava/lang/String;JILio/rong/imlib/RongIMClient$TimestampOrder;Lio/rong/imlib/IRongCallback$IChatRoomHistoryMessageCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/RongIMClient;

.field final synthetic val$count:I

.field final synthetic val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

.field final synthetic val$order:Lio/rong/imlib/RongIMClient$TimestampOrder;

.field final synthetic val$recordTime:J

.field final synthetic val$targetId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient;Lio/rong/imlib/ipc/IpcCallbackProxy;Ljava/lang/String;JILio/rong/imlib/RongIMClient$TimestampOrder;)V
    .locals 0

    .line 2245
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$36;->this$0:Lio/rong/imlib/RongIMClient;

    iput-object p2, p0, Lio/rong/imlib/RongIMClient$36;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iput-object p3, p0, Lio/rong/imlib/RongIMClient$36;->val$targetId:Ljava/lang/String;

    iput-wide p4, p0, Lio/rong/imlib/RongIMClient$36;->val$recordTime:J

    iput p6, p0, Lio/rong/imlib/RongIMClient$36;->val$count:I

    iput-object p7, p0, Lio/rong/imlib/RongIMClient$36;->val$order:Lio/rong/imlib/RongIMClient$TimestampOrder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 2248
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$36;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {v0}, Lio/rong/imlib/RongIMClient;->access$700(Lio/rong/imlib/RongIMClient;)Lio/rong/imlib/IHandler;

    move-result-object v0

    if-nez v0, :cond_1

    .line 2249
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$36;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 2250
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$36;->this$0:Lio/rong/imlib/RongIMClient;

    new-instance v1, Lio/rong/imlib/RongIMClient$36$1;

    invoke-direct {v1, p0}, Lio/rong/imlib/RongIMClient$36$1;-><init>(Lio/rong/imlib/RongIMClient$36;)V

    invoke-static {v0, v1}, Lio/rong/imlib/RongIMClient;->access$2800(Lio/rong/imlib/RongIMClient;Ljava/lang/Runnable;)V

    :cond_0
    return-void

    .line 2262
    :cond_1
    :try_start_0
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$36;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {v0}, Lio/rong/imlib/RongIMClient;->access$700(Lio/rong/imlib/RongIMClient;)Lio/rong/imlib/IHandler;

    move-result-object v1

    iget-object v2, p0, Lio/rong/imlib/RongIMClient$36;->val$targetId:Ljava/lang/String;

    iget-wide v3, p0, Lio/rong/imlib/RongIMClient$36;->val$recordTime:J

    iget v5, p0, Lio/rong/imlib/RongIMClient$36;->val$count:I

    iget-object v0, p0, Lio/rong/imlib/RongIMClient$36;->val$order:Lio/rong/imlib/RongIMClient$TimestampOrder;

    invoke-virtual {v0}, Lio/rong/imlib/RongIMClient$TimestampOrder;->ordinal()I

    move-result v6

    new-instance v7, Lio/rong/imlib/RongIMClient$36$2;

    invoke-direct {v7, p0}, Lio/rong/imlib/RongIMClient$36$2;-><init>(Lio/rong/imlib/RongIMClient$36;)V

    invoke-interface/range {v1 .. v7}, Lio/rong/imlib/IHandler;->getChatroomHistoryMessages(Ljava/lang/String;JIILio/rong/imlib/IChatRoomHistoryMessageCallback;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 2295
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 2296
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$36;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    if-eqz v0, :cond_2

    .line 2297
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$36;->this$0:Lio/rong/imlib/RongIMClient;

    new-instance v1, Lio/rong/imlib/RongIMClient$36$3;

    invoke-direct {v1, p0}, Lio/rong/imlib/RongIMClient$36$3;-><init>(Lio/rong/imlib/RongIMClient$36;)V

    invoke-static {v0, v1}, Lio/rong/imlib/RongIMClient;->access$2800(Lio/rong/imlib/RongIMClient;Ljava/lang/Runnable;)V

    :cond_2
    :goto_0
    return-void
.end method
