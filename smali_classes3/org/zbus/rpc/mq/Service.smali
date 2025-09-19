.class public Lorg/zbus/rpc/mq/Service;
.super Ljava/lang/Object;
.source "Service.java"

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field private static final log:Lorg/zbus/kit/log/Logger;


# instance fields
.field protected config:Lorg/zbus/rpc/mq/ServiceConfig;

.field private consumerGroups:[[Lorg/zbus/mq/Consumer;

.field private executor:Ljava/util/concurrent/ThreadPoolExecutor;

.field private isStarted:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 41
    const-class v0, Lorg/zbus/rpc/mq/Service;

    invoke-static {v0}, Lorg/zbus/kit/log/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;

    move-result-object v0

    sput-object v0, Lorg/zbus/rpc/mq/Service;->log:Lorg/zbus/kit/log/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 44
    iput-boolean v0, p0, Lorg/zbus/rpc/mq/Service;->isStarted:Z

    return-void
.end method

.method public constructor <init>(Lorg/zbus/rpc/mq/ServiceConfig;)V
    .locals 1

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 44
    iput-boolean v0, p0, Lorg/zbus/rpc/mq/Service;->isStarted:Z

    .line 51
    iput-object p1, p0, Lorg/zbus/rpc/mq/Service;->config:Lorg/zbus/rpc/mq/ServiceConfig;

    return-void
.end method

.method static synthetic access$000()Lorg/zbus/kit/log/Logger;
    .locals 1

    .line 40
    sget-object v0, Lorg/zbus/rpc/mq/Service;->log:Lorg/zbus/kit/log/Logger;

    return-object v0
.end method


# virtual methods
.method public close()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lorg/zbus/rpc/mq/Service;->consumerGroups:[[Lorg/zbus/mq/Consumer;

    if-eqz v0, :cond_1

    .line 57
    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 58
    array-length v5, v4

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v5, :cond_0

    aget-object v7, v4, v6

    .line 59
    invoke-virtual {v7}, Lorg/zbus/mq/Consumer;->stop()V

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 63
    :cond_1
    iget-object v0, p0, Lorg/zbus/rpc/mq/Service;->executor:Ljava/util/concurrent/ThreadPoolExecutor;

    if-eqz v0, :cond_2

    .line 64
    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdown()V

    :cond_2
    return-void
.end method

.method public start()V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    iget-boolean v0, p0, Lorg/zbus/rpc/mq/Service;->isStarted:Z

    if-eqz v0, :cond_0

    return-void

    .line 70
    :cond_0
    iget-object v0, p0, Lorg/zbus/rpc/mq/Service;->config:Lorg/zbus/rpc/mq/ServiceConfig;

    if-eqz v0, :cond_d

    .line 73
    invoke-virtual {v0}, Lorg/zbus/rpc/mq/ServiceConfig;->getMq()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_c

    iget-object v0, p0, Lorg/zbus/rpc/mq/Service;->config:Lorg/zbus/rpc/mq/ServiceConfig;

    invoke-virtual {v0}, Lorg/zbus/rpc/mq/ServiceConfig;->getMq()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 76
    iget-object v0, p0, Lorg/zbus/rpc/mq/Service;->config:Lorg/zbus/rpc/mq/ServiceConfig;

    invoke-virtual {v0}, Lorg/zbus/rpc/mq/ServiceConfig;->getMessageProcessor()Lorg/zbus/net/http/Message$MessageProcessor;

    move-result-object v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lorg/zbus/rpc/mq/Service;->config:Lorg/zbus/rpc/mq/ServiceConfig;

    invoke-virtual {v0}, Lorg/zbus/rpc/mq/ServiceConfig;->getConsumerHandler()Lorg/zbus/mq/Consumer$ConsumerHandler;

    move-result-object v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 77
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "ConsumerHandler or MessageProcessor required"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 81
    :cond_2
    :goto_0
    iget-object v0, p0, Lorg/zbus/rpc/mq/Service;->config:Lorg/zbus/rpc/mq/ServiceConfig;

    invoke-virtual {v0}, Lorg/zbus/rpc/mq/ServiceConfig;->isConsumerHandlerRunInPool()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 82
    iget-object v0, p0, Lorg/zbus/rpc/mq/Service;->config:Lorg/zbus/rpc/mq/ServiceConfig;

    invoke-virtual {v0}, Lorg/zbus/rpc/mq/ServiceConfig;->getConsumerHandlerPoolSize()I

    move-result v3

    .line 83
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    const-wide/16 v4, 0x78

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/LinkedBlockingQueue;

    iget-object v1, p0, Lorg/zbus/rpc/mq/Service;->config:Lorg/zbus/rpc/mq/ServiceConfig;

    .line 84
    invoke-virtual {v1}, Lorg/zbus/rpc/mq/ServiceConfig;->getInFlightMessageCount()I

    move-result v1

    invoke-direct {v7, v1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    new-instance v8, Ljava/util/concurrent/ThreadPoolExecutor$CallerRunsPolicy;

    invoke-direct {v8}, Ljava/util/concurrent/ThreadPoolExecutor$CallerRunsPolicy;-><init>()V

    move-object v1, v0

    move v2, v3

    invoke-direct/range {v1 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/RejectedExecutionHandler;)V

    iput-object v0, p0, Lorg/zbus/rpc/mq/Service;->executor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 88
    :cond_3
    iget-object v0, p0, Lorg/zbus/rpc/mq/Service;->config:Lorg/zbus/rpc/mq/ServiceConfig;

    invoke-virtual {v0}, Lorg/zbus/rpc/mq/ServiceConfig;->getMessageProcessor()Lorg/zbus/net/http/Message$MessageProcessor;

    move-result-object v0

    .line 89
    iget-object v1, p0, Lorg/zbus/rpc/mq/Service;->config:Lorg/zbus/rpc/mq/ServiceConfig;

    invoke-virtual {v1}, Lorg/zbus/rpc/mq/ServiceConfig;->getBrokers()[Lorg/zbus/broker/Broker;

    move-result-object v1

    .line 90
    iget-object v2, p0, Lorg/zbus/rpc/mq/Service;->config:Lorg/zbus/rpc/mq/ServiceConfig;

    invoke-virtual {v2}, Lorg/zbus/rpc/mq/ServiceConfig;->getConsumerCount()I

    move-result v2

    .line 91
    array-length v3, v1

    const/4 v4, 0x1

    if-lt v3, v4, :cond_b

    if-ge v2, v4, :cond_4

    goto/16 :goto_5

    .line 93
    :cond_4
    array-length v3, v1

    new-array v3, v3, [[Lorg/zbus/mq/Consumer;

    iput-object v3, p0, Lorg/zbus/rpc/mq/Service;->consumerGroups:[[Lorg/zbus/mq/Consumer;

    const/4 v3, 0x0

    const/4 v5, 0x0

    .line 94
    :goto_1
    iget-object v6, p0, Lorg/zbus/rpc/mq/Service;->consumerGroups:[[Lorg/zbus/mq/Consumer;

    array-length v7, v6

    if-ge v5, v7, :cond_8

    .line 95
    new-array v7, v2, [Lorg/zbus/mq/Consumer;

    aput-object v7, v6, v5

    .line 97
    new-instance v6, Lorg/zbus/mq/MqConfig;

    invoke-direct {v6}, Lorg/zbus/mq/MqConfig;-><init>()V

    .line 98
    aget-object v8, v1, v5

    invoke-virtual {v6, v8}, Lorg/zbus/mq/MqConfig;->setBroker(Lorg/zbus/broker/Broker;)V

    .line 99
    iget-object v8, p0, Lorg/zbus/rpc/mq/Service;->config:Lorg/zbus/rpc/mq/ServiceConfig;

    invoke-virtual {v8}, Lorg/zbus/rpc/mq/ServiceConfig;->getMq()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Lorg/zbus/mq/MqConfig;->setMq(Ljava/lang/String;)V

    .line 100
    iget-object v8, p0, Lorg/zbus/rpc/mq/Service;->config:Lorg/zbus/rpc/mq/ServiceConfig;

    invoke-virtual {v8}, Lorg/zbus/rpc/mq/ServiceConfig;->getMode()I

    move-result v8

    invoke-virtual {v6, v8}, Lorg/zbus/mq/MqConfig;->setMode(I)V

    .line 101
    iget-object v8, p0, Lorg/zbus/rpc/mq/Service;->config:Lorg/zbus/rpc/mq/ServiceConfig;

    invoke-virtual {v8}, Lorg/zbus/rpc/mq/ServiceConfig;->getTopic()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Lorg/zbus/mq/MqConfig;->setTopic(Ljava/lang/String;)V

    .line 102
    iget-object v8, p0, Lorg/zbus/rpc/mq/Service;->config:Lorg/zbus/rpc/mq/ServiceConfig;

    invoke-virtual {v8}, Lorg/zbus/rpc/mq/ServiceConfig;->isVerbose()Z

    move-result v8

    invoke-virtual {v6, v8}, Lorg/zbus/mq/MqConfig;->setVerbose(Z)V

    .line 103
    iget-object v8, p0, Lorg/zbus/rpc/mq/Service;->config:Lorg/zbus/rpc/mq/ServiceConfig;

    invoke-virtual {v8}, Lorg/zbus/rpc/mq/ServiceConfig;->getAccessToken()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Lorg/zbus/mq/MqConfig;->setAccessToken(Ljava/lang/String;)V

    .line 104
    iget-object v8, p0, Lorg/zbus/rpc/mq/Service;->config:Lorg/zbus/rpc/mq/ServiceConfig;

    invoke-virtual {v8}, Lorg/zbus/rpc/mq/ServiceConfig;->getRegisterToken()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Lorg/zbus/mq/MqConfig;->setRegisterToken(Ljava/lang/String;)V

    .line 106
    iget-object v8, p0, Lorg/zbus/rpc/mq/Service;->config:Lorg/zbus/rpc/mq/ServiceConfig;

    invoke-virtual {v8}, Lorg/zbus/rpc/mq/ServiceConfig;->getConsumerHandler()Lorg/zbus/mq/Consumer$ConsumerHandler;

    move-result-object v8

    move-object v9, v8

    const/4 v8, 0x0

    .line 107
    :goto_2
    array-length v10, v7

    if-ge v8, v10, :cond_7

    .line 108
    new-instance v10, Lorg/zbus/mq/Consumer;

    invoke-direct {v10, v6}, Lorg/zbus/mq/Consumer;-><init>(Lorg/zbus/mq/MqConfig;)V

    aput-object v10, v7, v8

    .line 109
    iget-object v11, p0, Lorg/zbus/rpc/mq/Service;->config:Lorg/zbus/rpc/mq/ServiceConfig;

    invoke-virtual {v11}, Lorg/zbus/rpc/mq/ServiceConfig;->isConsumerHandlerRunInPool()Z

    move-result v11

    if-eqz v11, :cond_5

    .line 110
    iget-object v11, p0, Lorg/zbus/rpc/mq/Service;->executor:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v10, v11}, Lorg/zbus/mq/Consumer;->setConsumerHandlerExecutor(Ljava/util/concurrent/ThreadPoolExecutor;)V

    .line 111
    invoke-virtual {v10, v4}, Lorg/zbus/mq/Consumer;->setConsumerHandlerRunInPool(Z)V

    :cond_5
    if-nez v9, :cond_6

    .line 115
    new-instance v9, Lorg/zbus/rpc/mq/Service$1;

    invoke-direct {v9, p0, v0}, Lorg/zbus/rpc/mq/Service$1;-><init>(Lorg/zbus/rpc/mq/Service;Lorg/zbus/net/http/Message$MessageProcessor;)V

    .line 139
    :cond_6
    invoke-virtual {v10, v9}, Lorg/zbus/mq/Consumer;->onMessage(Lorg/zbus/mq/Consumer$ConsumerHandler;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_8
    const/4 v0, 0x0

    .line 143
    :goto_3
    iget-object v1, p0, Lorg/zbus/rpc/mq/Service;->consumerGroups:[[Lorg/zbus/mq/Consumer;

    array-length v2, v1

    if-ge v0, v2, :cond_a

    .line 144
    aget-object v1, v1, v0

    const/4 v2, 0x0

    .line 145
    :goto_4
    array-length v5, v1

    if-ge v2, v5, :cond_9

    .line 146
    aget-object v5, v1, v2

    .line 147
    invoke-virtual {v5}, Lorg/zbus/mq/Consumer;->start()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_9
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 151
    :cond_a
    iput-boolean v4, p0, Lorg/zbus/rpc/mq/Service;->isStarted:Z

    :cond_b
    :goto_5
    return-void

    .line 74
    :cond_c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "MQ required"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 71
    :cond_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Missing ServiceConfig"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
