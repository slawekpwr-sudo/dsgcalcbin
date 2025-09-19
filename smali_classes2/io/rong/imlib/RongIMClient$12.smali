.class Lio/rong/imlib/RongIMClient$12;
.super Ljava/lang/Object;
.source "RongIMClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient;->getBlockedConversationList(Lio/rong/imlib/RongIMClient$ResultCallback;[Lio/rong/imlib/model/Conversation$ConversationType;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/RongIMClient;

.field final synthetic val$callback:Lio/rong/imlib/RongIMClient$ResultCallback;

.field final synthetic val$conversationTypes:[Lio/rong/imlib/model/Conversation$ConversationType;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient;Lio/rong/imlib/RongIMClient$ResultCallback;[Lio/rong/imlib/model/Conversation$ConversationType;)V
    .locals 0

    .line 1141
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$12;->this$0:Lio/rong/imlib/RongIMClient;

    iput-object p2, p0, Lio/rong/imlib/RongIMClient$12;->val$callback:Lio/rong/imlib/RongIMClient$ResultCallback;

    iput-object p3, p0, Lio/rong/imlib/RongIMClient$12;->val$conversationTypes:[Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1144
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$12;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {v0}, Lio/rong/imlib/RongIMClient;->access$700(Lio/rong/imlib/RongIMClient;)Lio/rong/imlib/IHandler;

    move-result-object v0

    if-nez v0, :cond_1

    .line 1145
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$12;->val$callback:Lio/rong/imlib/RongIMClient$ResultCallback;

    if-eqz v0, :cond_0

    .line 1146
    sget-object v1, Lio/rong/imlib/RongIMClient$ErrorCode;->IPC_DISCONNECT:Lio/rong/imlib/RongIMClient$ErrorCode;

    invoke-virtual {v0, v1}, Lio/rong/imlib/RongIMClient$ResultCallback;->onFail(Lio/rong/imlib/RongIMClient$ErrorCode;)V

    :cond_0
    return-void

    .line 1149
    :cond_1
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$12;->val$conversationTypes:[Lio/rong/imlib/model/Conversation$ConversationType;

    if-eqz v0, :cond_5

    array-length v1, v0

    if-nez v1, :cond_2

    goto :goto_2

    .line 1155
    :cond_2
    :try_start_0
    array-length v0, v0

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 1157
    :goto_0
    iget-object v2, p0, Lio/rong/imlib/RongIMClient$12;->val$conversationTypes:[Lio/rong/imlib/model/Conversation$ConversationType;

    array-length v2, v2

    if-ge v1, v2, :cond_3

    .line 1158
    iget-object v2, p0, Lio/rong/imlib/RongIMClient$12;->val$conversationTypes:[Lio/rong/imlib/model/Conversation$ConversationType;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lio/rong/imlib/model/Conversation$ConversationType;->getValue()I

    move-result v2

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1160
    :cond_3
    iget-object v1, p0, Lio/rong/imlib/RongIMClient$12;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {v1}, Lio/rong/imlib/RongIMClient;->access$700(Lio/rong/imlib/RongIMClient;)Lio/rong/imlib/IHandler;

    move-result-object v1

    invoke-interface {v1, v0}, Lio/rong/imlib/IHandler;->getBlockedConversationList([I)Ljava/util/List;

    move-result-object v0

    .line 1161
    iget-object v1, p0, Lio/rong/imlib/RongIMClient$12;->val$callback:Lio/rong/imlib/RongIMClient$ResultCallback;

    if-eqz v1, :cond_4

    .line 1163
    iget-object v1, p0, Lio/rong/imlib/RongIMClient$12;->val$callback:Lio/rong/imlib/RongIMClient$ResultCallback;

    invoke-virtual {v1, v0}, Lio/rong/imlib/RongIMClient$ResultCallback;->onCallback(Ljava/lang/Object;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 1167
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1168
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$12;->val$callback:Lio/rong/imlib/RongIMClient$ResultCallback;

    if-eqz v0, :cond_4

    .line 1169
    sget-object v1, Lio/rong/imlib/RongIMClient$ErrorCode;->IPC_DISCONNECT:Lio/rong/imlib/RongIMClient$ErrorCode;

    invoke-virtual {v0, v1}, Lio/rong/imlib/RongIMClient$ResultCallback;->onFail(Lio/rong/imlib/RongIMClient$ErrorCode;)V

    :cond_4
    :goto_1
    return-void

    .line 1150
    :cond_5
    :goto_2
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$12;->val$callback:Lio/rong/imlib/RongIMClient$ResultCallback;

    sget-object v1, Lio/rong/imlib/RongIMClient$ErrorCode;->PARAMETER_ERROR:Lio/rong/imlib/RongIMClient$ErrorCode;

    invoke-virtual {v0, v1}, Lio/rong/imlib/RongIMClient$ResultCallback;->onFail(Lio/rong/imlib/RongIMClient$ErrorCode;)V

    return-void
.end method
