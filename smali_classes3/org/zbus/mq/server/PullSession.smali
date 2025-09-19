.class public Lorg/zbus/mq/server/PullSession;
.super Ljava/lang/Object;
.source "PullSession.java"


# instance fields
.field final lock:Ljava/util/concurrent/locks/ReentrantLock;

.field final msgQ:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Lorg/zbus/net/http/Message;",
            ">;"
        }
    .end annotation
.end field

.field pullMessage:Lorg/zbus/net/http/Message;

.field session:Lorg/zbus/net/Session;

.field final topicSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/zbus/net/Session;Lorg/zbus/net/http/Message;)V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Lorg/zbus/mq/server/PullSession;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 40
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/zbus/mq/server/PullSession;->topicSet:Ljava/util/Set;

    .line 41
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lorg/zbus/mq/server/PullSession;->msgQ:Ljava/util/concurrent/BlockingQueue;

    .line 44
    iput-object p1, p0, Lorg/zbus/mq/server/PullSession;->session:Lorg/zbus/net/Session;

    .line 45
    invoke-virtual {p0, p2}, Lorg/zbus/mq/server/PullSession;->setPullMessage(Lorg/zbus/net/http/Message;)V

    return-void
.end method

.method private subscribeTopics(Ljava/lang/String;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string v0, "[,]"

    .line 50
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 51
    iget-object v0, p0, Lorg/zbus/mq/server/PullSession;->topicSet:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 52
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p1, v1

    .line 53
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_1

    goto :goto_1

    .line 54
    :cond_1
    iget-object v3, p0, Lorg/zbus/mq/server/PullSession;->topicSet:Ljava/util/Set;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method


# virtual methods
.method public getConsumerInfo()Lorg/zbus/mq/Protocol$ConsumerInfo;
    .locals 2

    .line 104
    new-instance v0, Lorg/zbus/mq/Protocol$ConsumerInfo;

    invoke-direct {v0}, Lorg/zbus/mq/Protocol$ConsumerInfo;-><init>()V

    .line 105
    iget-object v1, p0, Lorg/zbus/mq/server/PullSession;->session:Lorg/zbus/net/Session;

    invoke-interface {v1}, Lorg/zbus/net/Session;->getRemoteAddress()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/zbus/mq/Protocol$ConsumerInfo;->remoteAddr:Ljava/lang/String;

    .line 106
    iget-object v1, p0, Lorg/zbus/mq/server/PullSession;->topicSet:Ljava/util/Set;

    iput-object v1, v0, Lorg/zbus/mq/Protocol$ConsumerInfo;->topics:Ljava/util/Set;

    return-object v0
.end method

.method public getMsgQ()Ljava/util/concurrent/BlockingQueue;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/BlockingQueue<",
            "Lorg/zbus/net/http/Message;",
            ">;"
        }
    .end annotation

    .line 100
    iget-object v0, p0, Lorg/zbus/mq/server/PullSession;->msgQ:Ljava/util/concurrent/BlockingQueue;

    return-object v0
.end method

.method public getPullMessage()Lorg/zbus/net/http/Message;
    .locals 1

    .line 78
    iget-object v0, p0, Lorg/zbus/mq/server/PullSession;->pullMessage:Lorg/zbus/net/http/Message;

    return-object v0
.end method

.method public getSession()Lorg/zbus/net/Session;
    .locals 1

    .line 70
    iget-object v0, p0, Lorg/zbus/mq/server/PullSession;->session:Lorg/zbus/net/Session;

    return-object v0
.end method

.method public getTopics()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 96
    iget-object v0, p0, Lorg/zbus/mq/server/PullSession;->topicSet:Ljava/util/Set;

    return-object v0
.end method

.method public isTopicMatched(Ljava/lang/String;)Z
    .locals 2

    .line 60
    :try_start_0
    iget-object v0, p0, Lorg/zbus/mq/server/PullSession;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 65
    :goto_0
    iget-object v0, p0, Lorg/zbus/mq/server/PullSession;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return p1

    .line 62
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/zbus/mq/server/PullSession;->topicSet:Ljava/util/Set;

    const-string v1, "*"

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    .line 63
    :cond_1
    iget-object v0, p0, Lorg/zbus/mq/server/PullSession;->topicSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 65
    iget-object v0, p0, Lorg/zbus/mq/server/PullSession;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p1
.end method

.method public setPullMessage(Lorg/zbus/net/http/Message;)V
    .locals 1

    .line 82
    iget-object v0, p0, Lorg/zbus/mq/server/PullSession;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 83
    iput-object p1, p0, Lorg/zbus/mq/server/PullSession;->pullMessage:Lorg/zbus/net/http/Message;

    if-nez p1, :cond_0

    .line 85
    iget-object p1, p0, Lorg/zbus/mq/server/PullSession;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    .line 88
    :cond_0
    iget-object p1, p0, Lorg/zbus/mq/server/PullSession;->pullMessage:Lorg/zbus/net/http/Message;

    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getTopic()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 90
    invoke-direct {p0, p1}, Lorg/zbus/mq/server/PullSession;->subscribeTopics(Ljava/lang/String;)V

    .line 92
    :cond_1
    iget-object p1, p0, Lorg/zbus/mq/server/PullSession;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void
.end method

.method public setSession(Lorg/zbus/net/Session;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lorg/zbus/mq/server/PullSession;->session:Lorg/zbus/net/Session;

    return-void
.end method
