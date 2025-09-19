.class public Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;
.super Ljava/lang/Object;
.source "RongCloudWrapper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender;,
        Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$RongMessage;
    }
.end annotation


# static fields
.field public static final RONG_CLOUD_LOGIN_EVENT:Ljava/lang/String; = "rong_cloud_login_event"

.field public static final RONG_CLOUD_LOGIN_FAILED_EVENT:Ljava/lang/String; = "rong_cloud_login_failed_event"

.field public static final RONG_CLOUD_LOGOUT_EVENT:Ljava/lang/String; = "rong_cloud_logout_event"

.field public static final RONG_CLOUD_TOKEN_ERR_EVENT:Ljava/lang/String; = "rong_cloud_token_err_event"

.field private static final TAG:Ljava/lang/String;

.field public static final USER_FORCED_OFFLINE_EVENT:Ljava/lang/String; = "user_forced_offline_event"

.field private static mRongCloudWrapper:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;


# instance fields
.field private mCannotMissMessage:Z

.field private mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

.field private mRongCloudListener:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/rongcloud/IRongCloudListener;",
            ">;"
        }
    .end annotation
.end field

.field private mRongMessages:Ljava/util/concurrent/BlockingDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingDeque<",
            "Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$RongMessage;",
            ">;"
        }
    .end annotation
.end field

.field private mSendThread:Ljava/lang/Thread;

.field private mSendThreadIsStarted:Z

.field private mShutdown:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private targetId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 58
    const-class v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 69
    sput-object v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mRongCloudWrapper:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    return-void
.end method

.method private constructor <init>()V
    .locals 4

    .line 342
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mRongCloudListener:Ljava/util/List;

    .line 61
    new-instance v0, Ljava/util/concurrent/LinkedBlockingDeque;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingDeque;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mRongMessages:Ljava/util/concurrent/BlockingDeque;

    const/4 v0, 0x1

    .line 63
    iput-boolean v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mCannotMissMessage:Z

    .line 64
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mShutdown:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 65
    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$MessageSender;-><init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$1;)V

    invoke-direct {v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mSendThread:Ljava/lang/Thread;

    .line 66
    iput-boolean v1, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mSendThreadIsStarted:Z

    return-void
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 50
    sget-object v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;Lio/rong/imlib/model/Message;IZ)V
    .locals 0

    .line 50
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->notifyMessage(Lio/rong/imlib/model/Message;IZ)V

    return-void
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->notifySuccess(ILjava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;ILjava/lang/String;Lio/rong/imlib/model/Message;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->notifyError(ILjava/lang/String;Lio/rong/imlib/model/Message;)V

    return-void
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;)Ljava/lang/String;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->targetId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$402(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->targetId:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$502(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;Lio/rong/imlib/model/Conversation$ConversationType;)Lio/rong/imlib/model/Conversation$ConversationType;
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    return-object p1
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mShutdown:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;)Ljava/util/concurrent/BlockingDeque;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mRongMessages:Ljava/util/concurrent/BlockingDeque;

    return-object p0
.end method

.method static synthetic access$800(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;)Z
    .locals 0

    .line 50
    iget-boolean p0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mCannotMissMessage:Z

    return p0
.end method

.method static synthetic access$900(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;ILjava/lang/String;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->notifyFail(ILjava/lang/String;)V

    return-void
.end method

.method public static getInstance()Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;
    .locals 1

    .line 73
    sget-object v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mRongCloudWrapper:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    if-nez v0, :cond_0

    .line 74
    new-instance v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    invoke-direct {v0}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mRongCloudWrapper:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    .line 76
    :cond_0
    sget-object v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mRongCloudWrapper:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    return-object v0
.end method

.method private notifyError(ILjava/lang/String;Lio/rong/imlib/model/Message;)V
    .locals 2

    .line 662
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mRongCloudListener:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 663
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/rongcloud/IRongCloudListener;

    .line 664
    invoke-interface {v1, p1, p2, p3}, Lcom/yanhua/femv2/rongcloud/IRongCloudListener;->onError(ILjava/lang/String;Lio/rong/imlib/model/Message;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private notifyFail(ILjava/lang/String;)V
    .locals 2

    .line 654
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mRongCloudListener:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 655
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/rongcloud/IRongCloudListener;

    .line 656
    invoke-interface {v1, p1, p2}, Lcom/yanhua/femv2/rongcloud/IRongCloudListener;->onFail(ILjava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private notifyMessage(Lio/rong/imlib/model/Message;IZ)V
    .locals 2

    .line 670
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mRongCloudListener:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 671
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/rongcloud/IRongCloudListener;

    .line 672
    invoke-interface {v1, p1, p2, p3}, Lcom/yanhua/femv2/rongcloud/IRongCloudListener;->onMessage(Lio/rong/imlib/model/Message;IZ)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private notifySuccess(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 2

    .line 646
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mRongCloudListener:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 647
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/rongcloud/IRongCloudListener;

    .line 648
    invoke-interface {v1, p1, p2, p3}, Lcom/yanhua/femv2/rongcloud/IRongCloudListener;->onSuccess(ILjava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public declared-synchronized addRongCloudListener(Lcom/yanhua/femv2/rongcloud/IRongCloudListener;)V
    .locals 1

    monitor-enter p0

    .line 330
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mRongCloudListener:Ljava/util/List;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mRongCloudListener:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 331
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mRongCloudListener:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 333
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public afterRongCloudConnected()V
    .locals 1

    .line 423
    new-instance v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$11;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$11;-><init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;)V

    invoke-static {v0}, Lio/rong/imkit/RongIM;->setConnectionStatusListener(Lio/rong/imlib/RongIMClient$ConnectionStatusListener;)V

    .line 453
    new-instance v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$12;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$12;-><init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;)V

    invoke-static {v0}, Lio/rong/imkit/RongIM;->setConversationClickListener(Lio/rong/imkit/RongIM$ConversationClickListener;)V

    .line 508
    new-instance v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$13;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$13;-><init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;)V

    invoke-static {v0}, Lio/rong/imkit/RongIM;->setOnReceiveMessageListener(Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;)V

    .line 612
    iget-boolean v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mSendThreadIsStarted:Z

    if-nez v0, :cond_0

    .line 613
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mSendThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    const/4 v0, 0x1

    .line 614
    iput-boolean v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mSendThreadIsStarted:Z

    :cond_0
    return-void
.end method

.method public connectRongCloud(Ljava/lang/String;)V
    .locals 1

    .line 89
    new-instance v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$1;

    invoke-direct {v0, p0, p1}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$1;-><init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;Ljava/lang/String;)V

    invoke-static {p1, v0}, Lio/rong/imkit/RongIM;->connect(Ljava/lang/String;Lio/rong/imlib/RongIMClient$ConnectCallback;)Lio/rong/imkit/RongIM;

    return-void
.end method

.method public conversation(ILio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 155
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$2;

    invoke-direct {v1, p0, p3, p2, p1}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$2;-><init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;I)V

    invoke-virtual {v0, p2, p3, v1}, Lio/rong/imkit/RongIM;->getConversation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    goto :goto_0

    :cond_0
    const/4 p3, 0x2

    if-ne p1, p3, :cond_1

    .line 174
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    new-instance p2, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$3;

    invoke-direct {p2, p0}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$3;-><init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;)V

    invoke-virtual {p1, p2}, Lio/rong/imkit/RongIM;->getConversationList(Lio/rong/imlib/RongIMClient$ResultCallback;)V

    goto :goto_0

    :cond_1
    const/4 p3, 0x3

    if-ne p1, p3, :cond_2

    .line 191
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    new-instance p3, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$4;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$4;-><init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;)V

    new-array v0, v0, [Lio/rong/imlib/model/Conversation$ConversationType;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    invoke-virtual {p1, p3, v0}, Lio/rong/imkit/RongIM;->clearConversations(Lio/rong/imlib/RongIMClient$ResultCallback;[Lio/rong/imlib/model/Conversation$ConversationType;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public dealWithUnreadMessage(ILio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 220
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p2

    new-instance p3, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$5;

    invoke-direct {p3, p0, p1}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$5;-><init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;I)V

    invoke-virtual {p2, p3}, Lio/rong/imkit/RongIM;->getTotalUnreadCount(Lio/rong/imlib/RongIMClient$ResultCallback;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 236
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$6;

    invoke-direct {v0, p0, p2, p3}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$6;-><init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    invoke-virtual {p1, p2, p3, v0}, Lio/rong/imkit/RongIM;->getUnreadCount(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    .line 258
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$7;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$7;-><init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;)V

    invoke-virtual {p1, p2, p3, v0}, Lio/rong/imkit/RongIM;->clearMessagesUnreadStatus(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    goto :goto_0

    :cond_2
    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    .line 273
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$8;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$8;-><init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;I)V

    invoke-virtual {v0, p2, p3, v1}, Lio/rong/imkit/RongIM;->getUnreadCount(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public deleteConfinedUserMsg(III)V
    .locals 6

    .line 619
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 620
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$14;

    invoke-direct {v5, p0, p2}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$14;-><init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;I)V

    const v4, 0x7fffffff

    move v3, p3

    .line 619
    invoke-virtual/range {v0 .. v5}, Lio/rong/imkit/RongIM;->getHistoryMessages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;IILio/rong/imlib/RongIMClient$ResultCallback;)V

    return-void
.end method

.method public disconnect()V
    .locals 2

    .line 137
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mShutdown:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 138
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mSendThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    return-void
.end method

.method public getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;
    .locals 1

    .line 678
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    return-object v0
.end method

.method public getTargetId()Ljava/lang/String;
    .locals 1

    .line 683
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->targetId:Ljava/lang/String;

    return-object v0
.end method

.method public queryMessages(ILio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;II)V
    .locals 7

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 298
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v1

    new-instance v6, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$9;

    invoke-direct {v6, p0}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$9;-><init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;)V

    move-object v2, p2

    move-object v3, p3

    move v4, p5

    move v5, p4

    invoke-virtual/range {v1 .. v6}, Lio/rong/imkit/RongIM;->getHistoryMessages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;IILio/rong/imlib/RongIMClient$ResultCallback;)V

    goto :goto_0

    :cond_0
    const/4 p5, 0x2

    if-ne p1, p5, :cond_1

    .line 311
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p5

    new-instance v0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$10;

    invoke-direct {v0, p0, p1}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$10;-><init>(Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;I)V

    invoke-virtual {p5, p2, p3, p4, v0}, Lio/rong/imkit/RongIM;->getLatestMessages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;ILio/rong/imlib/RongIMClient$ResultCallback;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public declared-synchronized removeRongCloudListener(Lcom/yanhua/femv2/rongcloud/IRongCloudListener;)V
    .locals 1

    monitor-enter p0

    .line 336
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mRongCloudListener:Ljava/util/List;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 337
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mRongCloudListener:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 339
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public sendMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 144
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mRongMessages:Ljava/util/concurrent/BlockingDeque;

    new-instance v1, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$RongMessage;

    invoke-direct {v1, p1, p2, p3}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper$RongMessage;-><init>(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/BlockingDeque;->putLast(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 146
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public setCannotMissMessage(Z)V
    .locals 0

    .line 80
    iput-boolean p1, p0, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->mCannotMissMessage:Z

    return-void
.end method
