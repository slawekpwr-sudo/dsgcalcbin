.class public Lorg/zbus/mq/server/PubSub;
.super Lorg/zbus/mq/server/AbstractMQ;
.source "PubSub.java"


# static fields
.field private static final log:Lorg/zbus/kit/log/Logger;


# instance fields
.field protected final pullMap:Ljava/util/concurrent/ConcurrentMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentMap<",
            "Ljava/lang/String;",
            "Lorg/zbus/mq/server/PullSession;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 41
    const-class v0, Lorg/zbus/mq/server/PubSub;

    invoke-static {v0}, Lorg/zbus/kit/log/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;

    move-result-object v0

    sput-object v0, Lorg/zbus/mq/server/PubSub;->log:Lorg/zbus/kit/log/Logger;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/zbus/mq/disk/MessageQueue;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2}, Lorg/zbus/mq/server/AbstractMQ;-><init>(Ljava/lang/String;Lorg/zbus/mq/disk/MessageQueue;)V

    .line 43
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lorg/zbus/mq/server/PubSub;->pullMap:Ljava/util/concurrent/ConcurrentMap;

    return-void
.end method


# virtual methods
.method public cleanSession()V
    .locals 2

    .line 131
    iget-object v0, p0, Lorg/zbus/mq/server/PubSub;->pullMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 132
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 133
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/mq/server/PullSession;

    .line 134
    iget-object v1, v1, Lorg/zbus/mq/server/PullSession;->session:Lorg/zbus/net/Session;

    invoke-interface {v1}, Lorg/zbus/net/Session;->isActive()Z

    move-result v1

    if-nez v1, :cond_0

    .line 135
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public cleanSession(Lorg/zbus/net/Session;)V
    .locals 2

    .line 119
    iget-object v0, p0, Lorg/zbus/mq/server/PubSub;->pullMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 120
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 121
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/mq/server/PullSession;

    .line 122
    iget-object v1, v1, Lorg/zbus/mq/server/PullSession;->session:Lorg/zbus/net/Session;

    if-ne p1, v1, :cond_0

    .line 123
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    :cond_1
    return-void
.end method

.method public close()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 160
    iget-object v0, p0, Lorg/zbus/mq/server/PubSub;->pullMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 161
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 163
    :try_start_0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/mq/server/PullSession;

    .line 164
    iget-object v1, v1, Lorg/zbus/mq/server/PullSession;->session:Lorg/zbus/net/Session;

    invoke-interface {v1}, Lorg/zbus/net/Session;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 166
    sget-object v2, Lorg/zbus/mq/server/PubSub;->log:Lorg/zbus/kit/log/Logger;

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Lorg/zbus/kit/log/Logger;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public consume(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lorg/zbus/mq/server/PubSub;->pullMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p2}, Lorg/zbus/net/Session;->id()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zbus/mq/server/PullSession;

    if-eqz v0, :cond_0

    .line 53
    invoke-virtual {v0, p1}, Lorg/zbus/mq/server/PullSession;->setPullMessage(Lorg/zbus/net/http/Message;)V

    goto :goto_0

    .line 55
    :cond_0
    new-instance v0, Lorg/zbus/mq/server/PullSession;

    invoke-direct {v0, p2, p1}, Lorg/zbus/mq/server/PullSession;-><init>(Lorg/zbus/net/Session;Lorg/zbus/net/http/Message;)V

    .line 56
    iget-object p1, p0, Lorg/zbus/mq/server/PubSub;->pullMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p2}, Lorg/zbus/net/Session;->id()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2, v0}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    :goto_0
    invoke-virtual {p0}, Lorg/zbus/mq/server/PubSub;->dispatch()V

    return-void
.end method

.method dispatch()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    :cond_0
    iget-object v0, p0, Lorg/zbus/mq/server/PubSub;->msgQ:Lorg/zbus/mq/disk/MessageQueue;

    invoke-virtual {v0}, Lorg/zbus/mq/disk/MessageQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zbus/net/http/Message;

    if-eqz v0, :cond_4

    .line 64
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lorg/zbus/mq/server/PubSub;->lastUpdateTime:J

    .line 66
    invoke-virtual {v0}, Lorg/zbus/net/http/Message;->getTopic()Ljava/lang/String;

    move-result-object v1

    .line 67
    iget-object v2, p0, Lorg/zbus/mq/server/PubSub;->pullMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v2}, Ljava/util/concurrent/ConcurrentMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 68
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 69
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/zbus/mq/server/PullSession;

    if-eqz v3, :cond_3

    .line 70
    invoke-virtual {v3}, Lorg/zbus/mq/server/PullSession;->getSession()Lorg/zbus/net/Session;

    move-result-object v4

    invoke-interface {v4}, Lorg/zbus/net/Session;->isActive()Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    .line 75
    :cond_1
    invoke-virtual {v3, v1}, Lorg/zbus/mq/server/PullSession;->isTopicMatched(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 76
    invoke-static {v0}, Lorg/zbus/net/http/Message;->copyWithoutBody(Lorg/zbus/net/http/Message;)Lorg/zbus/net/http/Message;

    move-result-object v4

    .line 77
    invoke-virtual {v3}, Lorg/zbus/mq/server/PullSession;->getMsgQ()Ljava/util/concurrent/BlockingQueue;

    move-result-object v3

    invoke-interface {v3, v4}, Ljava/util/concurrent/BlockingQueue;->offer(Ljava/lang/Object;)Z

    goto :goto_0

    .line 79
    :cond_2
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v4, v0}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 80
    sget-object v4, Ljava/lang/System;->err:Ljava/io/PrintStream;

    iget-object v3, v3, Lorg/zbus/mq/server/PullSession;->topicSet:Ljava/util/Set;

    invoke-virtual {v4, v3}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    goto :goto_0

    .line 71
    :cond_3
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 85
    :cond_4
    iget-object v0, p0, Lorg/zbus/mq/server/PubSub;->pullMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 86
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a

    .line 87
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/mq/server/PullSession;

    if-eqz v1, :cond_9

    .line 88
    invoke-virtual {v1}, Lorg/zbus/mq/server/PullSession;->getSession()Lorg/zbus/net/Session;

    move-result-object v2

    invoke-interface {v2}, Lorg/zbus/net/Session;->isActive()Z

    move-result v2

    if-nez v2, :cond_5

    goto :goto_5

    .line 93
    :cond_5
    :try_start_0
    iget-object v2, v1, Lorg/zbus/mq/server/PullSession;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 94
    iget-object v2, v1, Lorg/zbus/mq/server/PullSession;->pullMessage:Lorg/zbus/net/http/Message;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_6

    .line 112
    :goto_3
    iget-object v1, v1, Lorg/zbus/mq/server/PullSession;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto :goto_2

    .line 97
    :cond_6
    :try_start_1
    invoke-virtual {v1}, Lorg/zbus/mq/server/PullSession;->getMsgQ()Ljava/util/concurrent/BlockingQueue;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/concurrent/BlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/zbus/net/http/Message;

    if-nez v3, :cond_7

    goto :goto_3

    :cond_7
    const-string v4, "/"

    .line 100
    invoke-virtual {v3}, Lorg/zbus/net/http/Message;->getUrl()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    .line 101
    invoke-virtual {v3}, Lorg/zbus/net/http/Message;->getUrl()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/zbus/net/http/Message;->setOriginUrl(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    :cond_8
    const/16 v4, 0xc8

    .line 103
    invoke-virtual {v3, v4}, Lorg/zbus/net/http/Message;->setStatus(I)Lorg/zbus/net/http/Message;

    .line 104
    invoke-virtual {v3}, Lorg/zbus/net/http/Message;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/zbus/net/http/Message;->setOriginId(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 105
    invoke-virtual {v2}, Lorg/zbus/net/http/Message;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lorg/zbus/net/http/Message;->setId(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 107
    iput-object v2, v1, Lorg/zbus/mq/server/PullSession;->pullMessage:Lorg/zbus/net/http/Message;

    .line 108
    invoke-virtual {v1}, Lorg/zbus/mq/server/PullSession;->getSession()Lorg/zbus/net/Session;

    move-result-object v2

    invoke-interface {v2, v3}, Lorg/zbus/net/Session;->write(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    goto :goto_4

    :catch_0
    move-exception v2

    .line 110
    :try_start_2
    sget-object v3, Lorg/zbus/mq/server/PubSub;->log:Lorg/zbus/kit/log/Logger;

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    .line 112
    :goto_4
    iget-object v1, v1, Lorg/zbus/mq/server/PullSession;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0

    .line 89
    :cond_9
    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto/16 :goto_2

    :cond_a
    return-void
.end method

.method public getMqInfo()Lorg/zbus/mq/Protocol$MqInfo;
    .locals 4

    .line 142
    new-instance v0, Lorg/zbus/mq/Protocol$MqInfo;

    invoke-direct {v0}, Lorg/zbus/mq/Protocol$MqInfo;-><init>()V

    .line 143
    iget-object v1, p0, Lorg/zbus/mq/server/PubSub;->name:Ljava/lang/String;

    iput-object v1, v0, Lorg/zbus/mq/Protocol$MqInfo;->name:Ljava/lang/String;

    .line 144
    iget-wide v1, p0, Lorg/zbus/mq/server/PubSub;->lastUpdateTime:J

    iput-wide v1, v0, Lorg/zbus/mq/Protocol$MqInfo;->lastUpdateTime:J

    .line 145
    invoke-virtual {p0}, Lorg/zbus/mq/server/PubSub;->getCreator()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/zbus/mq/Protocol$MqInfo;->creator:Ljava/lang/String;

    .line 146
    iget v1, p0, Lorg/zbus/mq/server/PubSub;->mode:I

    iput v1, v0, Lorg/zbus/mq/Protocol$MqInfo;->mode:I

    .line 148
    iget-object v1, p0, Lorg/zbus/mq/server/PubSub;->msgQ:Lorg/zbus/mq/disk/MessageQueue;

    invoke-virtual {v1}, Lorg/zbus/mq/disk/MessageQueue;->size()I

    move-result v1

    int-to-long v1, v1

    iput-wide v1, v0, Lorg/zbus/mq/Protocol$MqInfo;->unconsumedMsgCount:J

    .line 149
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lorg/zbus/mq/Protocol$MqInfo;->consumerInfoList:Ljava/util/List;

    .line 150
    iget-object v1, p0, Lorg/zbus/mq/server/PubSub;->pullMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v1}, Ljava/util/concurrent/ConcurrentMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/zbus/mq/server/PullSession;

    .line 151
    iget-object v3, v0, Lorg/zbus/mq/Protocol$MqInfo;->consumerInfoList:Ljava/util/List;

    invoke-virtual {v2}, Lorg/zbus/mq/server/PullSession;->getConsumerInfo()Lorg/zbus/mq/Protocol$ConsumerInfo;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 153
    :cond_0
    iget-object v1, v0, Lorg/zbus/mq/Protocol$MqInfo;->consumerInfoList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iput v1, v0, Lorg/zbus/mq/Protocol$MqInfo;->consumerCount:I

    return-object v0
.end method
