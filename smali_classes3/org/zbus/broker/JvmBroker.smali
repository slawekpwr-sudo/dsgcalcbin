.class public Lorg/zbus/broker/JvmBroker;
.super Ljava/lang/Object;
.source "JvmBroker.java"

# interfaces
.implements Lorg/zbus/net/Session;
.implements Lorg/zbus/broker/Broker;


# static fields
.field private static final log:Lorg/zbus/kit/log/Logger;


# instance fields
.field private adaptor:Lorg/zbus/mq/server/MqAdaptor;

.field private attributes:Ljava/util/concurrent/ConcurrentMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final id:Ljava/lang/String;

.field private isActive:Z

.field private mqServer:Lorg/zbus/mq/server/MqServer;

.field private ownMqServer:Z

.field private readTimeout:I

.field private final sync:Lorg/zbus/net/Sync;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/zbus/net/Sync<",
            "Lorg/zbus/net/http/Message;",
            "Lorg/zbus/net/http/Message;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    const-class v0, Lorg/zbus/broker/JvmBroker;

    invoke-static {v0}, Lorg/zbus/kit/log/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;

    move-result-object v0

    sput-object v0, Lorg/zbus/broker/JvmBroker;->log:Lorg/zbus/kit/log/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 47
    new-instance v0, Lorg/zbus/mq/server/MqServerConfig;

    invoke-direct {v0}, Lorg/zbus/mq/server/MqServerConfig;-><init>()V

    invoke-direct {p0, v0}, Lorg/zbus/broker/JvmBroker;-><init>(Lorg/zbus/mq/server/MqServerConfig;)V

    return-void
.end method

.method public constructor <init>(Lorg/zbus/mq/server/MqServer;)V
    .locals 2

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Lorg/zbus/net/Sync;

    invoke-direct {v0}, Lorg/zbus/net/Sync;-><init>()V

    iput-object v0, p0, Lorg/zbus/broker/JvmBroker;->sync:Lorg/zbus/net/Sync;

    const/16 v0, 0xbb8

    .line 36
    iput v0, p0, Lorg/zbus/broker/JvmBroker;->readTimeout:I

    const/4 v0, 0x0

    .line 37
    iput-boolean v0, p0, Lorg/zbus/broker/JvmBroker;->ownMqServer:Z

    const/4 v0, 0x0

    .line 39
    iput-object v0, p0, Lorg/zbus/broker/JvmBroker;->attributes:Ljava/util/concurrent/ConcurrentMap;

    const/4 v0, 0x1

    .line 40
    iput-boolean v0, p0, Lorg/zbus/broker/JvmBroker;->isActive:Z

    .line 65
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/broker/JvmBroker;->id:Ljava/lang/String;

    .line 66
    iput-object p1, p0, Lorg/zbus/broker/JvmBroker;->mqServer:Lorg/zbus/mq/server/MqServer;

    .line 67
    iget-object p1, p0, Lorg/zbus/broker/JvmBroker;->mqServer:Lorg/zbus/mq/server/MqServer;

    invoke-virtual {p1}, Lorg/zbus/mq/server/MqServer;->getMqAdaptor()Lorg/zbus/mq/server/MqAdaptor;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/broker/JvmBroker;->adaptor:Lorg/zbus/mq/server/MqAdaptor;

    .line 70
    :try_start_0
    iget-object p1, p0, Lorg/zbus/broker/JvmBroker;->adaptor:Lorg/zbus/mq/server/MqAdaptor;

    invoke-virtual {p1, p0}, Lorg/zbus/mq/server/MqAdaptor;->onSessionCreated(Lorg/zbus/net/Session;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 73
    sget-object v0, Lorg/zbus/broker/JvmBroker;->log:Lorg/zbus/kit/log/Logger;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public constructor <init>(Lorg/zbus/mq/server/MqServerConfig;)V
    .locals 1

    .line 56
    new-instance v0, Lorg/zbus/mq/server/MqServer;

    invoke-direct {v0, p1}, Lorg/zbus/mq/server/MqServer;-><init>(Lorg/zbus/mq/server/MqServerConfig;)V

    invoke-direct {p0, v0}, Lorg/zbus/broker/JvmBroker;-><init>(Lorg/zbus/mq/server/MqServer;)V

    const/4 p1, 0x1

    .line 57
    iput-boolean p1, p0, Lorg/zbus/broker/JvmBroker;->ownMqServer:Z

    return-void
.end method


# virtual methods
.method public attr(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            ")TV;"
        }
    .end annotation

    .line 188
    iget-object v0, p0, Lorg/zbus/broker/JvmBroker;->attributes:Ljava/util/concurrent/ConcurrentMap;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 192
    :cond_0
    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public attr(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "TV;)V"
        }
    .end annotation

    .line 196
    iget-object v0, p0, Lorg/zbus/broker/JvmBroker;->attributes:Ljava/util/concurrent/ConcurrentMap;

    if-nez v0, :cond_1

    .line 197
    monitor-enter p0

    .line 198
    :try_start_0
    iget-object v0, p0, Lorg/zbus/broker/JvmBroker;->attributes:Ljava/util/concurrent/ConcurrentMap;

    if-nez v0, :cond_0

    .line 199
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/broker/JvmBroker;->attributes:Ljava/util/concurrent/ConcurrentMap;

    .line 201
    :cond_0
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    .line 203
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/zbus/broker/JvmBroker;->attributes:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1, p2}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 148
    iget-object v0, p0, Lorg/zbus/broker/JvmBroker;->adaptor:Lorg/zbus/mq/server/MqAdaptor;

    invoke-virtual {v0, p0}, Lorg/zbus/mq/server/MqAdaptor;->onSessionToDestroy(Lorg/zbus/net/Session;)V

    .line 149
    iget-boolean v0, p0, Lorg/zbus/broker/JvmBroker;->ownMqServer:Z

    if-eqz v0, :cond_0

    .line 150
    iget-object v0, p0, Lorg/zbus/broker/JvmBroker;->mqServer:Lorg/zbus/mq/server/MqServer;

    invoke-virtual {v0}, Lorg/zbus/mq/server/MqServer;->close()V

    :cond_0
    const/4 v0, 0x0

    .line 152
    iput-boolean v0, p0, Lorg/zbus/broker/JvmBroker;->isActive:Z

    return-void
.end method

.method public closeInvoker(Lorg/zbus/net/http/Message$MessageInvoker;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public flush()V
    .locals 0

    return-void
.end method

.method public getInvoker(Lorg/zbus/broker/Broker$BrokerHint;)Lorg/zbus/net/http/Message$MessageInvoker;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-object p0
.end method

.method public getLocalAddress()Ljava/lang/String;
    .locals 2

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JvmBroker-Local-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/zbus/broker/JvmBroker;->id()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRemoteAddress()Ljava/lang/String;
    .locals 2

    .line 84
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JvmBroker-Remote-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/zbus/broker/JvmBroker;->id()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public id()Ljava/lang/String;
    .locals 1

    .line 168
    iget-object v0, p0, Lorg/zbus/broker/JvmBroker;->id:Ljava/lang/String;

    return-object v0
.end method

.method public bridge synthetic invokeAsync(Ljava/lang/Object;Lorg/zbus/net/Sync$ResultCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 30
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/broker/JvmBroker;->invokeAsync(Lorg/zbus/net/http/Message;Lorg/zbus/net/Sync$ResultCallback;)V

    return-void
.end method

.method public invokeAsync(Lorg/zbus/net/http/Message;Lorg/zbus/net/Sync$ResultCallback;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zbus/net/http/Message;",
            "Lorg/zbus/net/Sync$ResultCallback<",
            "Lorg/zbus/net/http/Message;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 125
    iget-object v0, p0, Lorg/zbus/broker/JvmBroker;->sync:Lorg/zbus/net/Sync;

    iget v1, p0, Lorg/zbus/broker/JvmBroker;->readTimeout:I

    int-to-long v1, v1

    invoke-virtual {v0, p1, v1, v2, p2}, Lorg/zbus/net/Sync;->createTicket(Lorg/zbus/net/Sync$Id;JLorg/zbus/net/Sync$ResultCallback;)Lorg/zbus/net/Sync$Ticket;

    move-result-object p2

    goto :goto_0

    .line 127
    :cond_0
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getId()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_1

    .line 128
    invoke-static {}, Lorg/zbus/net/Sync$Ticket;->nextId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/zbus/net/http/Message;->setId(Ljava/lang/String;)V

    :cond_1
    const/4 p2, 0x0

    .line 132
    :goto_0
    :try_start_0
    iget-object v0, p0, Lorg/zbus/broker/JvmBroker;->adaptor:Lorg/zbus/mq/server/MqAdaptor;

    invoke-virtual {v0, p1, p0}, Lorg/zbus/mq/server/MqAdaptor;->onSessionMessage(Ljava/lang/Object;Lorg/zbus/net/Session;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    if-eqz p2, :cond_2

    .line 135
    iget-object v0, p0, Lorg/zbus/broker/JvmBroker;->sync:Lorg/zbus/net/Sync;

    invoke-virtual {p2}, Lorg/zbus/net/Sync$Ticket;->getId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lorg/zbus/net/Sync;->removeTicket(Ljava/lang/String;)Lorg/zbus/net/Sync$Ticket;

    .line 137
    :cond_2
    throw p1
.end method

.method public bridge synthetic invokeSync(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 30
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1}, Lorg/zbus/broker/JvmBroker;->invokeSync(Lorg/zbus/net/http/Message;)Lorg/zbus/net/http/Message;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invokeSync(Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 30
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/broker/JvmBroker;->invokeSync(Lorg/zbus/net/http/Message;I)Lorg/zbus/net/http/Message;

    move-result-object p1

    return-object p1
.end method

.method public invokeSync(Lorg/zbus/net/http/Message;)Lorg/zbus/net/http/Message;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 143
    iget v0, p0, Lorg/zbus/broker/JvmBroker;->readTimeout:I

    invoke-virtual {p0, p1, v0}, Lorg/zbus/broker/JvmBroker;->invokeSync(Lorg/zbus/net/http/Message;I)Lorg/zbus/net/http/Message;

    move-result-object p1

    return-object p1
.end method

.method public invokeSync(Lorg/zbus/net/http/Message;I)Lorg/zbus/net/http/Message;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 107
    :try_start_0
    iget-object v1, p0, Lorg/zbus/broker/JvmBroker;->sync:Lorg/zbus/net/Sync;

    int-to-long v2, p2

    invoke-virtual {v1, p1, v2, v3}, Lorg/zbus/net/Sync;->createTicket(Lorg/zbus/net/Sync$Id;J)Lorg/zbus/net/Sync$Ticket;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 108
    :try_start_1
    invoke-virtual {p0, p1, v0}, Lorg/zbus/broker/JvmBroker;->invokeAsync(Lorg/zbus/net/http/Message;Lorg/zbus/net/Sync$ResultCallback;)V

    .line 110
    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p2, v2, v3, p1}, Lorg/zbus/net/Sync$Ticket;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez p1, :cond_1

    if-eqz p2, :cond_0

    .line 116
    iget-object p1, p0, Lorg/zbus/broker/JvmBroker;->sync:Lorg/zbus/net/Sync;

    invoke-virtual {p2}, Lorg/zbus/net/Sync$Ticket;->getId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/zbus/net/Sync;->removeTicket(Ljava/lang/String;)Lorg/zbus/net/Sync$Ticket;

    :cond_0
    return-object v0

    .line 113
    :cond_1
    :try_start_2
    invoke-virtual {p2}, Lorg/zbus/net/Sync$Ticket;->response()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zbus/net/http/Message;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p2, :cond_2

    .line 116
    iget-object v0, p0, Lorg/zbus/broker/JvmBroker;->sync:Lorg/zbus/net/Sync;

    invoke-virtual {p2}, Lorg/zbus/net/Sync$Ticket;->getId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lorg/zbus/net/Sync;->removeTicket(Ljava/lang/String;)Lorg/zbus/net/Sync$Ticket;

    :cond_2
    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catchall_1
    move-exception p1

    move-object p2, v0

    :goto_0
    if-eqz p2, :cond_3

    iget-object v0, p0, Lorg/zbus/broker/JvmBroker;->sync:Lorg/zbus/net/Sync;

    invoke-virtual {p2}, Lorg/zbus/net/Sync$Ticket;->getId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lorg/zbus/net/Sync;->removeTicket(Ljava/lang/String;)Lorg/zbus/net/Sync$Ticket;

    :cond_3
    throw p1
.end method

.method public isActive()Z
    .locals 1

    .line 183
    iget-boolean v0, p0, Lorg/zbus/broker/JvmBroker;->isActive:Z

    return v0
.end method

.method public write(Ljava/lang/Object;)V
    .locals 3

    .line 89
    instance-of v0, p1, Lorg/zbus/net/http/Message;

    if-eqz v0, :cond_1

    .line 92
    check-cast p1, Lorg/zbus/net/http/Message;

    .line 93
    iget-object v0, p0, Lorg/zbus/broker/JvmBroker;->sync:Lorg/zbus/net/Sync;

    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/zbus/net/Sync;->removeTicket(Ljava/lang/String;)Lorg/zbus/net/Sync$Ticket;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 95
    invoke-virtual {v0, p1}, Lorg/zbus/net/Sync$Ticket;->notifyResponse(Ljava/lang/Object;)V

    return-void

    .line 99
    :cond_0
    sget-object v0, Lorg/zbus/broker/JvmBroker;->log:Lorg/zbus/kit/log/Logger;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "!!!!!!!!!!!!!!!!!!!!!!!!!!Drop,%s"

    invoke-virtual {v0, p1, v1}, Lorg/zbus/kit/log/Logger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 90
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Message type required"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public writeAndFlush(Ljava/lang/Object;)V
    .locals 0

    .line 173
    invoke-virtual {p0, p1}, Lorg/zbus/broker/JvmBroker;->write(Ljava/lang/Object;)V

    return-void
.end method
