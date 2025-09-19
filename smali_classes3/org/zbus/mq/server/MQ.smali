.class public Lorg/zbus/mq/server/MQ;
.super Lorg/zbus/mq/server/AbstractMQ;
.source "MQ.java"


# static fields
.field private static final log:Lorg/zbus/kit/log/Logger;


# instance fields
.field protected final pullQ:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Lorg/zbus/mq/server/PullSession;",
            ">;"
        }
    .end annotation
.end field

.field protected final pullSessions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zbus/net/Session;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 42
    const-class v0, Lorg/zbus/mq/server/MQ;

    invoke-static {v0}, Lorg/zbus/kit/log/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;

    move-result-object v0

    sput-object v0, Lorg/zbus/mq/server/MQ;->log:Lorg/zbus/kit/log/Logger;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/zbus/mq/disk/MessageQueue;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2}, Lorg/zbus/mq/server/AbstractMQ;-><init>(Ljava/lang/String;Lorg/zbus/mq/disk/MessageQueue;)V

    .line 44
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lorg/zbus/mq/server/MQ;->pullSessions:Ljava/util/Map;

    .line 46
    new-instance p1, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {p1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object p1, p0, Lorg/zbus/mq/server/MQ;->pullQ:Ljava/util/concurrent/BlockingQueue;

    return-void
.end method


# virtual methods
.method public cleanSession()V
    .locals 3

    .line 142
    iget-object v0, p0, Lorg/zbus/mq/server/MQ;->pullQ:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 143
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 144
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/mq/server/PullSession;

    .line 145
    iget-object v2, v1, Lorg/zbus/mq/server/PullSession;->session:Lorg/zbus/net/Session;

    invoke-interface {v2}, Lorg/zbus/net/Session;->isActive()Z

    move-result v2

    if-nez v2, :cond_0

    .line 146
    iget-object v2, p0, Lorg/zbus/mq/server/MQ;->pullSessions:Ljava/util/Map;

    iget-object v1, v1, Lorg/zbus/mq/server/PullSession;->session:Lorg/zbus/net/Session;

    invoke-interface {v1}, Lorg/zbus/net/Session;->id()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 147
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public cleanSession(Lorg/zbus/net/Session;)V
    .locals 2

    .line 128
    iget-object v0, p0, Lorg/zbus/mq/server/MQ;->pullSessions:Ljava/util/Map;

    invoke-interface {p1}, Lorg/zbus/net/Session;->id()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    iget-object v0, p0, Lorg/zbus/mq/server/MQ;->pullQ:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 131
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 132
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/mq/server/PullSession;

    .line 133
    iget-object v1, v1, Lorg/zbus/mq/server/PullSession;->session:Lorg/zbus/net/Session;

    if-ne p1, v1, :cond_0

    .line 134
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    :cond_1
    return-void
.end method

.method public close()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 180
    :goto_0
    iget-object v0, p0, Lorg/zbus/mq/server/MQ;->pullQ:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zbus/mq/server/PullSession;

    if-eqz v0, :cond_0

    .line 182
    :try_start_0
    iget-object v0, v0, Lorg/zbus/mq/server/PullSession;->session:Lorg/zbus/net/Session;

    invoke-interface {v0}, Lorg/zbus/net/Session;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 184
    sget-object v1, Lorg/zbus/mq/server/MQ;->log:Lorg/zbus/kit/log/Logger;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lorg/zbus/kit/log/Logger;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public consume(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    iget-object v0, p0, Lorg/zbus/mq/server/MQ;->pullSessions:Ljava/util/Map;

    invoke-interface {p2}, Lorg/zbus/net/Session;->id()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 55
    iget-object v0, p0, Lorg/zbus/mq/server/MQ;->pullSessions:Ljava/util/Map;

    invoke-interface {p2}, Lorg/zbus/net/Session;->id()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    :cond_0
    iget-object v0, p0, Lorg/zbus/mq/server/MQ;->pullQ:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/mq/server/PullSession;

    .line 58
    invoke-virtual {v1}, Lorg/zbus/mq/server/PullSession;->getSession()Lorg/zbus/net/Session;

    move-result-object v2

    if-ne v2, p2, :cond_1

    .line 59
    invoke-virtual {v1, p1}, Lorg/zbus/mq/server/PullSession;->setPullMessage(Lorg/zbus/net/http/Message;)V

    .line 60
    invoke-virtual {p0}, Lorg/zbus/mq/server/MQ;->dispatch()V

    return-void

    .line 65
    :cond_2
    new-instance v0, Lorg/zbus/mq/server/PullSession;

    invoke-direct {v0, p2, p1}, Lorg/zbus/mq/server/PullSession;-><init>(Lorg/zbus/net/Session;Lorg/zbus/net/http/Message;)V

    .line 66
    iget-object p1, p0, Lorg/zbus/mq/server/MQ;->pullQ:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {p1, v0}, Ljava/util/concurrent/BlockingQueue;->offer(Ljava/lang/Object;)Z

    .line 67
    invoke-virtual {p0}, Lorg/zbus/mq/server/MQ;->dispatch()V

    return-void
.end method

.method public consumerOnlineCount()I
    .locals 1

    .line 174
    iget-object v0, p0, Lorg/zbus/mq/server/MQ;->pullSessions:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    return v0
.end method

.method dispatch()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 71
    :goto_0
    iget-object v0, p0, Lorg/zbus/mq/server/MQ;->pullQ:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->peek()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lorg/zbus/mq/server/MQ;->msgQ:Lorg/zbus/mq/disk/MessageQueue;

    invoke-virtual {v0}, Lorg/zbus/mq/disk/MessageQueue;->size()I

    move-result v0

    if-lez v0, :cond_6

    .line 74
    monitor-enter p0

    .line 75
    :try_start_0
    iget-object v0, p0, Lorg/zbus/mq/server/MQ;->pullQ:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zbus/mq/server/PullSession;

    if-nez v0, :cond_0

    .line 77
    monitor-exit p0

    goto :goto_0

    .line 79
    :cond_0
    invoke-virtual {v0}, Lorg/zbus/mq/server/PullSession;->getSession()Lorg/zbus/net/Session;

    move-result-object v0

    invoke-interface {v0}, Lorg/zbus/net/Session;->isActive()Z

    move-result v0

    if-nez v0, :cond_1

    .line 80
    iget-object v0, p0, Lorg/zbus/mq/server/MQ;->pullQ:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->poll()Ljava/lang/Object;

    .line 81
    monitor-exit p0

    goto :goto_0

    .line 84
    :cond_1
    iget-object v0, p0, Lorg/zbus/mq/server/MQ;->msgQ:Lorg/zbus/mq/disk/MessageQueue;

    invoke-virtual {v0}, Lorg/zbus/mq/disk/MessageQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zbus/net/http/Message;

    if-nez v0, :cond_2

    .line 86
    monitor-exit p0

    goto/16 :goto_1

    :cond_2
    const-string v1, "expire"

    .line 88
    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_3

    .line 91
    :try_start_1
    invoke-static {v1}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 92
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    cmp-long v5, v1, v3

    if-gez v5, :cond_3

    .line 93
    sget-object v1, Lorg/zbus/mq/server/MQ;->log:Lorg/zbus/kit/log/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Remove expired message: \n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/zbus/kit/log/Logger;->info(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 94
    :try_start_2
    monitor-exit p0

    goto :goto_0

    .line 101
    :catch_0
    :cond_3
    iget-object v1, p0, Lorg/zbus/mq/server/MQ;->pullQ:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v1}, Ljava/util/concurrent/BlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/mq/server/PullSession;

    .line 102
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 104
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lorg/zbus/mq/server/MQ;->lastUpdateTime:J

    .line 106
    :try_start_3
    invoke-virtual {v1}, Lorg/zbus/mq/server/PullSession;->getPullMessage()Lorg/zbus/net/http/Message;

    move-result-object v2

    .line 107
    invoke-static {v0}, Lorg/zbus/net/http/Message;->copyWithoutBody(Lorg/zbus/net/http/Message;)Lorg/zbus/net/http/Message;

    move-result-object v3

    .line 109
    invoke-virtual {v0}, Lorg/zbus/net/http/Message;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/zbus/net/http/Message;->setOriginId(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 110
    invoke-virtual {v2}, Lorg/zbus/net/http/Message;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lorg/zbus/net/http/Message;->setId(Ljava/lang/String;)V

    .line 111
    invoke-virtual {v3}, Lorg/zbus/net/http/Message;->getStatus()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_5

    const-string v2, "/"

    .line 112
    invoke-virtual {v3}, Lorg/zbus/net/http/Message;->getUrl()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 113
    invoke-virtual {v3}, Lorg/zbus/net/http/Message;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lorg/zbus/net/http/Message;->setOriginUrl(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    :cond_4
    const/16 v2, 0xc8

    .line 115
    invoke-virtual {v3, v2}, Lorg/zbus/net/http/Message;->setStatus(I)Lorg/zbus/net/http/Message;

    .line 117
    :cond_5
    invoke-virtual {v1}, Lorg/zbus/mq/server/PullSession;->getSession()Lorg/zbus/net/Session;

    move-result-object v1

    invoke-interface {v1, v3}, Lorg/zbus/net/Session;->write(Ljava/lang/Object;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto/16 :goto_0

    :catch_1
    move-exception v1

    .line 120
    sget-object v2, Lorg/zbus/mq/server/MQ;->log:Lorg/zbus/kit/log/Logger;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 121
    iget-object v1, p0, Lorg/zbus/mq/server/MQ;->msgQ:Lorg/zbus/mq/disk/MessageQueue;

    invoke-virtual {v1, v0}, Lorg/zbus/mq/disk/MessageQueue;->offer(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    .line 102
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0

    :cond_6
    :goto_1
    return-void
.end method

.method public getMqInfo()Lorg/zbus/mq/Protocol$MqInfo;
    .locals 4

    .line 154
    new-instance v0, Lorg/zbus/mq/Protocol$MqInfo;

    invoke-direct {v0}, Lorg/zbus/mq/Protocol$MqInfo;-><init>()V

    .line 155
    iget-object v1, p0, Lorg/zbus/mq/server/MQ;->name:Ljava/lang/String;

    iput-object v1, v0, Lorg/zbus/mq/Protocol$MqInfo;->name:Ljava/lang/String;

    .line 156
    iget-wide v1, p0, Lorg/zbus/mq/server/MQ;->lastUpdateTime:J

    iput-wide v1, v0, Lorg/zbus/mq/Protocol$MqInfo;->lastUpdateTime:J

    .line 157
    invoke-virtual {p0}, Lorg/zbus/mq/server/MQ;->getCreator()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/zbus/mq/Protocol$MqInfo;->creator:Ljava/lang/String;

    .line 158
    iget v1, p0, Lorg/zbus/mq/server/MQ;->mode:I

    iput v1, v0, Lorg/zbus/mq/Protocol$MqInfo;->mode:I

    .line 159
    iget-object v1, p0, Lorg/zbus/mq/server/MQ;->msgQ:Lorg/zbus/mq/disk/MessageQueue;

    invoke-virtual {v1}, Lorg/zbus/mq/disk/MessageQueue;->size()I

    move-result v1

    int-to-long v1, v1

    iput-wide v1, v0, Lorg/zbus/mq/Protocol$MqInfo;->unconsumedMsgCount:J

    .line 160
    iget-object v1, p0, Lorg/zbus/mq/server/MQ;->pullSessions:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    iput v1, v0, Lorg/zbus/mq/Protocol$MqInfo;->consumerCount:I

    .line 161
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lorg/zbus/mq/Protocol$MqInfo;->consumerInfoList:Ljava/util/List;

    .line 162
    iget-object v1, p0, Lorg/zbus/mq/server/MQ;->pullQ:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v1}, Ljava/util/concurrent/BlockingQueue;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/zbus/mq/server/PullSession;

    .line 163
    iget-object v3, v0, Lorg/zbus/mq/Protocol$MqInfo;->consumerInfoList:Ljava/util/List;

    invoke-virtual {v2}, Lorg/zbus/mq/server/PullSession;->getConsumerInfo()Lorg/zbus/mq/Protocol$ConsumerInfo;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 170
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MQ [name="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/zbus/mq/server/MQ;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", creator="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/zbus/mq/server/MQ;->getCreator()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
