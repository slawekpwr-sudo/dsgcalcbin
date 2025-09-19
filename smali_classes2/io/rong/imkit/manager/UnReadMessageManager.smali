.class public Lio/rong/imkit/manager/UnReadMessageManager;
.super Ljava/lang/Object;
.source "UnReadMessageManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/manager/UnReadMessageManager$MultiConversationUnreadMsgInfo;,
        Lio/rong/imkit/manager/UnReadMessageManager$SingletonHolder;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "UnReadMessageManager"


# instance fields
.field private left:I

.field private mMultiConversationUnreadInfos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/rong/imkit/manager/UnReadMessageManager$MultiConversationUnreadMsgInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/rong/imkit/manager/UnReadMessageManager;->mMultiConversationUnreadInfos:Ljava/util/List;

    .line 23
    invoke-static {}, Lio/rong/eventbus/EventBus;->getDefault()Lio/rong/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lio/rong/eventbus/EventBus;->register(Ljava/lang/Object;)V

    return-void
.end method

.method synthetic constructor <init>(Lio/rong/imkit/manager/UnReadMessageManager$1;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Lio/rong/imkit/manager/UnReadMessageManager;-><init>()V

    return-void
.end method

.method public static getInstance()Lio/rong/imkit/manager/UnReadMessageManager;
    .locals 1

    .line 31
    sget-object v0, Lio/rong/imkit/manager/UnReadMessageManager$SingletonHolder;->sInstance:Lio/rong/imkit/manager/UnReadMessageManager;

    return-object v0
.end method

.method private syncUnreadCount(Lio/rong/imlib/model/Message;I)V
    .locals 4

    .line 51
    iget-object p1, p0, Lio/rong/imkit/manager/UnReadMessageManager;->mMultiConversationUnreadInfos:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/manager/UnReadMessageManager$MultiConversationUnreadMsgInfo;

    if-nez p2, :cond_0

    .line 53
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v1

    iget-object v2, v0, Lio/rong/imkit/manager/UnReadMessageManager$MultiConversationUnreadMsgInfo;->conversationTypes:[Lio/rong/imlib/model/Conversation$ConversationType;

    new-instance v3, Lio/rong/imkit/manager/UnReadMessageManager$1;

    invoke-direct {v3, p0, v0}, Lio/rong/imkit/manager/UnReadMessageManager$1;-><init>(Lio/rong/imkit/manager/UnReadMessageManager;Lio/rong/imkit/manager/UnReadMessageManager$MultiConversationUnreadMsgInfo;)V

    invoke-virtual {v1, v2, v3}, Lio/rong/imlib/RongIMClient;->getUnreadCount([Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public addObserver([Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imkit/manager/IUnReadMessageObserver;)V
    .locals 3

    .line 121
    iget-object v0, p0, Lio/rong/imkit/manager/UnReadMessageManager;->mMultiConversationUnreadInfos:Ljava/util/List;

    monitor-enter v0

    .line 122
    :try_start_0
    new-instance v1, Lio/rong/imkit/manager/UnReadMessageManager$MultiConversationUnreadMsgInfo;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lio/rong/imkit/manager/UnReadMessageManager$MultiConversationUnreadMsgInfo;-><init>(Lio/rong/imkit/manager/UnReadMessageManager;Lio/rong/imkit/manager/UnReadMessageManager$1;)V

    .line 123
    iput-object p1, v1, Lio/rong/imkit/manager/UnReadMessageManager$MultiConversationUnreadMsgInfo;->conversationTypes:[Lio/rong/imlib/model/Conversation$ConversationType;

    .line 124
    iput-object p2, v1, Lio/rong/imkit/manager/UnReadMessageManager$MultiConversationUnreadMsgInfo;->observer:Lio/rong/imkit/manager/IUnReadMessageObserver;

    .line 125
    iget-object p2, p0, Lio/rong/imkit/manager/UnReadMessageManager;->mMultiConversationUnreadInfos:Ljava/util/List;

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 126
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p2

    new-instance v2, Lio/rong/imkit/manager/UnReadMessageManager$4;

    invoke-direct {v2, p0, v1}, Lio/rong/imkit/manager/UnReadMessageManager$4;-><init>(Lio/rong/imkit/manager/UnReadMessageManager;Lio/rong/imkit/manager/UnReadMessageManager$MultiConversationUnreadMsgInfo;)V

    invoke-virtual {p2, p1, v2}, Lio/rong/imlib/RongIMClient;->getUnreadCount([Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    .line 138
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public clearObserver()V
    .locals 2

    .line 158
    iget-object v0, p0, Lio/rong/imkit/manager/UnReadMessageManager;->mMultiConversationUnreadInfos:Ljava/util/List;

    monitor-enter v0

    .line 159
    :try_start_0
    iget-object v1, p0, Lio/rong/imkit/manager/UnReadMessageManager;->mMultiConversationUnreadInfos:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 160
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$ConnectEvent;)V
    .locals 1

    const/4 p1, 0x0

    const/4 v0, 0x0

    .line 47
    invoke-direct {p0, p1, v0}, Lio/rong/imkit/manager/UnReadMessageManager;->syncUnreadCount(Lio/rong/imlib/model/Message;I)V

    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$ConversationRemoveEvent;)V
    .locals 6

    .line 71
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ConversationRemoveEvent;->getType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object p1

    .line 72
    iget-object v0, p0, Lio/rong/imkit/manager/UnReadMessageManager;->mMultiConversationUnreadInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/manager/UnReadMessageManager$MultiConversationUnreadMsgInfo;

    .line 73
    iget-object v2, v1, Lio/rong/imkit/manager/UnReadMessageManager$MultiConversationUnreadMsgInfo;->conversationTypes:[Lio/rong/imlib/model/Conversation$ConversationType;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_0

    aget-object v5, v2, v4

    .line 74
    invoke-virtual {v5, p1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 75
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v2

    iget-object v3, v1, Lio/rong/imkit/manager/UnReadMessageManager$MultiConversationUnreadMsgInfo;->conversationTypes:[Lio/rong/imlib/model/Conversation$ConversationType;

    new-instance v4, Lio/rong/imkit/manager/UnReadMessageManager$2;

    invoke-direct {v4, p0, v1}, Lio/rong/imkit/manager/UnReadMessageManager$2;-><init>(Lio/rong/imkit/manager/UnReadMessageManager;Lio/rong/imkit/manager/UnReadMessageManager$MultiConversationUnreadMsgInfo;)V

    invoke-virtual {v2, v3, v4}, Lio/rong/imlib/RongIMClient;->getUnreadCount([Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    goto :goto_0

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$ConversationUnreadEvent;)V
    .locals 6

    .line 98
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ConversationUnreadEvent;->getType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object p1

    .line 99
    iget-object v0, p0, Lio/rong/imkit/manager/UnReadMessageManager;->mMultiConversationUnreadInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/manager/UnReadMessageManager$MultiConversationUnreadMsgInfo;

    .line 100
    iget-object v2, v1, Lio/rong/imkit/manager/UnReadMessageManager$MultiConversationUnreadMsgInfo;->conversationTypes:[Lio/rong/imlib/model/Conversation$ConversationType;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_0

    aget-object v5, v2, v4

    .line 101
    invoke-virtual {v5, p1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 102
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v2

    iget-object v3, v1, Lio/rong/imkit/manager/UnReadMessageManager$MultiConversationUnreadMsgInfo;->conversationTypes:[Lio/rong/imlib/model/Conversation$ConversationType;

    new-instance v4, Lio/rong/imkit/manager/UnReadMessageManager$3;

    invoke-direct {v4, p0, v1}, Lio/rong/imkit/manager/UnReadMessageManager$3;-><init>(Lio/rong/imkit/manager/UnReadMessageManager;Lio/rong/imkit/manager/UnReadMessageManager$MultiConversationUnreadMsgInfo;)V

    invoke-virtual {v2, v3, v4}, Lio/rong/imlib/RongIMClient;->getUnreadCount([Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    goto :goto_0

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$MessageLeftEvent;)V
    .locals 2

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MessageLeftEvent "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Lio/rong/imkit/model/Event$MessageLeftEvent;->left:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UnReadMessageManager"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 42
    iget v0, p1, Lio/rong/imkit/model/Event$MessageLeftEvent;->left:I

    iput v0, p0, Lio/rong/imkit/manager/UnReadMessageManager;->left:I

    .line 43
    iget p1, p1, Lio/rong/imkit/model/Event$MessageLeftEvent;->left:I

    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lio/rong/imkit/manager/UnReadMessageManager;->syncUnreadCount(Lio/rong/imlib/model/Message;I)V

    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$OnReceiveMessageEvent;)V
    .locals 2

    .line 35
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "OnReceiveMessageEvent "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$OnReceiveMessageEvent;->getLeft()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UnReadMessageManager"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 36
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$OnReceiveMessageEvent;->getLeft()I

    move-result v0

    iput v0, p0, Lio/rong/imkit/manager/UnReadMessageManager;->left:I

    .line 37
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$OnReceiveMessageEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v0

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$OnReceiveMessageEvent;->getLeft()I

    move-result p1

    invoke-direct {p0, v0, p1}, Lio/rong/imkit/manager/UnReadMessageManager;->syncUnreadCount(Lio/rong/imlib/model/Message;I)V

    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$RemoteMessageRecallEvent;)V
    .locals 6

    .line 194
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SyncReadStatusEvent "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lio/rong/imkit/manager/UnReadMessageManager;->left:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UnReadMessageManager"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    iget v0, p0, Lio/rong/imkit/manager/UnReadMessageManager;->left:I

    if-nez v0, :cond_2

    .line 196
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$RemoteMessageRecallEvent;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object p1

    .line 197
    iget-object v0, p0, Lio/rong/imkit/manager/UnReadMessageManager;->mMultiConversationUnreadInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/manager/UnReadMessageManager$MultiConversationUnreadMsgInfo;

    .line 198
    iget-object v2, v1, Lio/rong/imkit/manager/UnReadMessageManager$MultiConversationUnreadMsgInfo;->conversationTypes:[Lio/rong/imlib/model/Conversation$ConversationType;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_0

    aget-object v5, v2, v4

    .line 199
    invoke-virtual {v5, p1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 200
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v2

    iget-object v3, v1, Lio/rong/imkit/manager/UnReadMessageManager$MultiConversationUnreadMsgInfo;->conversationTypes:[Lio/rong/imlib/model/Conversation$ConversationType;

    new-instance v4, Lio/rong/imkit/manager/UnReadMessageManager$6;

    invoke-direct {v4, p0, v1}, Lio/rong/imkit/manager/UnReadMessageManager$6;-><init>(Lio/rong/imkit/manager/UnReadMessageManager;Lio/rong/imkit/manager/UnReadMessageManager$MultiConversationUnreadMsgInfo;)V

    invoke-virtual {v2, v3, v4}, Lio/rong/imlib/RongIMClient;->getUnreadCount([Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    goto :goto_0

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$SyncReadStatusEvent;)V
    .locals 6

    .line 168
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SyncReadStatusEvent "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lio/rong/imkit/manager/UnReadMessageManager;->left:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UnReadMessageManager"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    iget v0, p0, Lio/rong/imkit/manager/UnReadMessageManager;->left:I

    if-nez v0, :cond_2

    .line 170
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$SyncReadStatusEvent;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object p1

    .line 171
    iget-object v0, p0, Lio/rong/imkit/manager/UnReadMessageManager;->mMultiConversationUnreadInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/manager/UnReadMessageManager$MultiConversationUnreadMsgInfo;

    .line 172
    iget-object v2, v1, Lio/rong/imkit/manager/UnReadMessageManager$MultiConversationUnreadMsgInfo;->conversationTypes:[Lio/rong/imlib/model/Conversation$ConversationType;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_0

    aget-object v5, v2, v4

    .line 173
    invoke-virtual {v5, p1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 174
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v2

    iget-object v3, v1, Lio/rong/imkit/manager/UnReadMessageManager$MultiConversationUnreadMsgInfo;->conversationTypes:[Lio/rong/imlib/model/Conversation$ConversationType;

    new-instance v4, Lio/rong/imkit/manager/UnReadMessageManager$5;

    invoke-direct {v4, p0, v1}, Lio/rong/imkit/manager/UnReadMessageManager$5;-><init>(Lio/rong/imkit/manager/UnReadMessageManager;Lio/rong/imkit/manager/UnReadMessageManager$MultiConversationUnreadMsgInfo;)V

    invoke-virtual {v2, v3, v4}, Lio/rong/imlib/RongIMClient;->getUnreadCount([Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    goto :goto_0

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public onEventMainThread(Lio/rong/imlib/model/Message;)V
    .locals 1

    const/4 v0, 0x0

    .line 94
    invoke-direct {p0, p1, v0}, Lio/rong/imkit/manager/UnReadMessageManager;->syncUnreadCount(Lio/rong/imlib/model/Message;I)V

    return-void
.end method

.method public onMessageReceivedStatusChanged()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 164
    invoke-direct {p0, v0, v1}, Lio/rong/imkit/manager/UnReadMessageManager;->syncUnreadCount(Lio/rong/imlib/model/Message;I)V

    return-void
.end method

.method public removeObserver(Lio/rong/imkit/manager/IUnReadMessageObserver;)V
    .locals 5

    .line 143
    iget-object v0, p0, Lio/rong/imkit/manager/UnReadMessageManager;->mMultiConversationUnreadInfos:Ljava/util/List;

    monitor-enter v0

    const/4 v1, 0x0

    .line 145
    :try_start_0
    iget-object v2, p0, Lio/rong/imkit/manager/UnReadMessageManager;->mMultiConversationUnreadInfos:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/manager/UnReadMessageManager$MultiConversationUnreadMsgInfo;

    .line 146
    iget-object v4, v3, Lio/rong/imkit/manager/UnReadMessageManager$MultiConversationUnreadMsgInfo;->observer:Lio/rong/imkit/manager/IUnReadMessageObserver;

    if-ne v4, p1, :cond_0

    move-object v1, v3

    :cond_1
    if-eqz v1, :cond_2

    .line 152
    iget-object p1, p0, Lio/rong/imkit/manager/UnReadMessageManager;->mMultiConversationUnreadInfos:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 154
    :cond_2
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
