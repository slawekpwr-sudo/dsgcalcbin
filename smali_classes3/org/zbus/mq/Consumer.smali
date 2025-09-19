.class public Lorg/zbus/mq/Consumer;
.super Lorg/zbus/mq/MqAdmin;
.source "Consumer.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zbus/mq/Consumer$ConsumerExceptionHandler;,
        Lorg/zbus/mq/Consumer$ConsumerHandler;
    }
.end annotation


# static fields
.field private static final log:Lorg/zbus/kit/log/Logger;


# instance fields
.field private client:Lorg/zbus/net/http/Message$MessageInvoker;

.field private consumeTimeout:I

.field private volatile consumerExceptionHandler:Lorg/zbus/mq/Consumer$ConsumerExceptionHandler;

.field private volatile consumerHandler:Lorg/zbus/mq/Consumer$ConsumerHandler;

.field private consumerHandlerExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

.field private consumerHandlerPoolSize:I

.field private consumerHandlerRunInPool:Z

.field private final consumerTask:Ljava/lang/Runnable;

.field private volatile consumerThread:Ljava/lang/Thread;

.field private inFlightMessageCount:I

.field private ownConsumerHandlerExecutor:Z

.field private topic:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 42
    const-class v0, Lorg/zbus/mq/Consumer;

    invoke-static {v0}, Lorg/zbus/kit/log/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;

    move-result-object v0

    sput-object v0, Lorg/zbus/mq/Consumer;->log:Lorg/zbus/kit/log/Logger;

    return-void
.end method

.method public varargs constructor <init>(Lorg/zbus/broker/Broker;Ljava/lang/String;[Lorg/zbus/mq/Protocol$MqMode;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1, p2, p3}, Lorg/zbus/mq/MqAdmin;-><init>(Lorg/zbus/broker/Broker;Ljava/lang/String;[Lorg/zbus/mq/Protocol$MqMode;)V

    const/4 p1, 0x0

    .line 44
    iput-object p1, p0, Lorg/zbus/mq/Consumer;->topic:Ljava/lang/String;

    const p2, 0x1d4c0

    .line 45
    iput p2, p0, Lorg/zbus/mq/Consumer;->consumeTimeout:I

    .line 195
    iput-object p1, p0, Lorg/zbus/mq/Consumer;->consumerThread:Ljava/lang/Thread;

    const/16 p1, 0x40

    .line 198
    iput p1, p0, Lorg/zbus/mq/Consumer;->consumerHandlerPoolSize:I

    .line 199
    iput p1, p0, Lorg/zbus/mq/Consumer;->inFlightMessageCount:I

    const/4 p1, 0x0

    .line 200
    iput-boolean p1, p0, Lorg/zbus/mq/Consumer;->consumerHandlerRunInPool:Z

    .line 202
    iput-boolean p1, p0, Lorg/zbus/mq/Consumer;->ownConsumerHandlerExecutor:Z

    .line 213
    new-instance p1, Lorg/zbus/mq/Consumer$1;

    invoke-direct {p1, p0}, Lorg/zbus/mq/Consumer$1;-><init>(Lorg/zbus/mq/Consumer;)V

    iput-object p1, p0, Lorg/zbus/mq/Consumer;->consumerTask:Ljava/lang/Runnable;

    return-void
.end method

.method public constructor <init>(Lorg/zbus/mq/MqConfig;)V
    .locals 2

    .line 52
    invoke-direct {p0, p1}, Lorg/zbus/mq/MqAdmin;-><init>(Lorg/zbus/mq/MqConfig;)V

    const/4 v0, 0x0

    .line 44
    iput-object v0, p0, Lorg/zbus/mq/Consumer;->topic:Ljava/lang/String;

    const v1, 0x1d4c0

    .line 45
    iput v1, p0, Lorg/zbus/mq/Consumer;->consumeTimeout:I

    .line 195
    iput-object v0, p0, Lorg/zbus/mq/Consumer;->consumerThread:Ljava/lang/Thread;

    const/16 v0, 0x40

    .line 198
    iput v0, p0, Lorg/zbus/mq/Consumer;->consumerHandlerPoolSize:I

    .line 199
    iput v0, p0, Lorg/zbus/mq/Consumer;->inFlightMessageCount:I

    const/4 v0, 0x0

    .line 200
    iput-boolean v0, p0, Lorg/zbus/mq/Consumer;->consumerHandlerRunInPool:Z

    .line 202
    iput-boolean v0, p0, Lorg/zbus/mq/Consumer;->ownConsumerHandlerExecutor:Z

    .line 213
    new-instance v0, Lorg/zbus/mq/Consumer$1;

    invoke-direct {v0, p0}, Lorg/zbus/mq/Consumer$1;-><init>(Lorg/zbus/mq/Consumer;)V

    iput-object v0, p0, Lorg/zbus/mq/Consumer;->consumerTask:Ljava/lang/Runnable;

    .line 53
    invoke-virtual {p1}, Lorg/zbus/mq/MqConfig;->getTopic()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/mq/Consumer;->topic:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lorg/zbus/mq/Consumer;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lorg/zbus/mq/Consumer;->initConsumerHandlerPoolIfNeeded()V

    return-void
.end method

.method static synthetic access$100(Lorg/zbus/mq/Consumer;)Lorg/zbus/mq/Consumer$ConsumerExceptionHandler;
    .locals 0

    .line 41
    iget-object p0, p0, Lorg/zbus/mq/Consumer;->consumerExceptionHandler:Lorg/zbus/mq/Consumer$ConsumerExceptionHandler;

    return-object p0
.end method

.method static synthetic access$200(Lorg/zbus/mq/Consumer;)Lorg/zbus/mq/Consumer$ConsumerHandler;
    .locals 0

    .line 41
    iget-object p0, p0, Lorg/zbus/mq/Consumer;->consumerHandler:Lorg/zbus/mq/Consumer$ConsumerHandler;

    return-object p0
.end method

.method static synthetic access$300()Lorg/zbus/kit/log/Logger;
    .locals 1

    .line 41
    sget-object v0, Lorg/zbus/mq/Consumer;->log:Lorg/zbus/kit/log/Logger;

    return-object v0
.end method

.method static synthetic access$400(Lorg/zbus/mq/Consumer;)Z
    .locals 0

    .line 41
    iget-boolean p0, p0, Lorg/zbus/mq/Consumer;->consumerHandlerRunInPool:Z

    return p0
.end method

.method static synthetic access$500(Lorg/zbus/mq/Consumer;)Ljava/util/concurrent/ThreadPoolExecutor;
    .locals 0

    .line 41
    iget-object p0, p0, Lorg/zbus/mq/Consumer;->consumerHandlerExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    return-object p0
.end method

.method private brokerHint()Lorg/zbus/broker/Broker$BrokerHint;
    .locals 2

    .line 57
    new-instance v0, Lorg/zbus/broker/Broker$BrokerHint;

    invoke-direct {v0}, Lorg/zbus/broker/Broker$BrokerHint;-><init>()V

    .line 58
    iget-object v1, p0, Lorg/zbus/mq/Consumer;->mq:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/zbus/broker/Broker$BrokerHint;->setEntry(Ljava/lang/String;)V

    return-object v0
.end method

.method private initConsumerHandlerPoolIfNeeded()V
    .locals 9

    .line 205
    iget-boolean v0, p0, Lorg/zbus/mq/Consumer;->consumerHandlerRunInPool:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/zbus/mq/Consumer;->consumerHandlerExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    if-nez v0, :cond_0

    .line 206
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    iget v3, p0, Lorg/zbus/mq/Consumer;->consumerHandlerPoolSize:I

    const-wide/16 v4, 0x78

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/LinkedBlockingQueue;

    iget v1, p0, Lorg/zbus/mq/Consumer;->inFlightMessageCount:I

    invoke-direct {v7, v1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    new-instance v8, Ljava/util/concurrent/ThreadPoolExecutor$CallerRunsPolicy;

    invoke-direct {v8}, Ljava/util/concurrent/ThreadPoolExecutor$CallerRunsPolicy;-><init>()V

    move-object v1, v0

    move v2, v3

    invoke-direct/range {v1 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/RejectedExecutionHandler;)V

    iput-object v0, p0, Lorg/zbus/mq/Consumer;->consumerHandlerExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v0, 0x1

    .line 210
    iput-boolean v0, p0, Lorg/zbus/mq/Consumer;->ownConsumerHandlerExecutor:Z

    :cond_0
    return-void
.end method


# virtual methods
.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 276
    invoke-virtual {p0}, Lorg/zbus/mq/Consumer;->stop()V

    return-void
.end method

.method public getConsumeExecutor()Ljava/util/concurrent/ThreadPoolExecutor;
    .locals 1

    .line 342
    iget-object v0, p0, Lorg/zbus/mq/Consumer;->consumerHandlerExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    return-object v0
.end method

.method public getConsumerHandlerPoolSize()I
    .locals 1

    .line 318
    iget v0, p0, Lorg/zbus/mq/Consumer;->consumerHandlerPoolSize:I

    return v0
.end method

.method public getInFlightMessageCount()I
    .locals 1

    .line 326
    iget v0, p0, Lorg/zbus/mq/Consumer;->inFlightMessageCount:I

    return v0
.end method

.method public getTopic()Ljava/lang/String;
    .locals 1

    .line 163
    iget-object v0, p0, Lorg/zbus/mq/Consumer;->topic:Ljava/lang/String;

    return-object v0
.end method

.method protected invokeAsync(Lorg/zbus/net/http/Message;Lorg/zbus/net/Sync$ResultCallback;)V
    .locals 2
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

    .line 141
    monitor-enter p0

    .line 142
    :try_start_0
    iget-object v0, p0, Lorg/zbus/mq/Consumer;->client:Lorg/zbus/net/http/Message$MessageInvoker;

    if-nez v0, :cond_0

    .line 143
    iget-object v0, p0, Lorg/zbus/mq/Consumer;->broker:Lorg/zbus/broker/Broker;

    invoke-direct {p0}, Lorg/zbus/mq/Consumer;->brokerHint()Lorg/zbus/broker/Broker$BrokerHint;

    move-result-object v1

    invoke-interface {v0, v1}, Lorg/zbus/broker/Broker;->getInvoker(Lorg/zbus/broker/Broker$BrokerHint;)Lorg/zbus/net/http/Message$MessageInvoker;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/mq/Consumer;->client:Lorg/zbus/net/http/Message$MessageInvoker;

    .line 145
    :cond_0
    iget-object v0, p0, Lorg/zbus/mq/Consumer;->client:Lorg/zbus/net/http/Message$MessageInvoker;

    invoke-interface {v0, p1, p2}, Lorg/zbus/net/http/Message$MessageInvoker;->invokeAsync(Ljava/lang/Object;Lorg/zbus/net/Sync$ResultCallback;)V

    .line 146
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method protected invokeSync(Lorg/zbus/net/http/Message;)Lorg/zbus/net/http/Message;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 131
    monitor-enter p0

    .line 132
    :try_start_0
    iget-object v0, p0, Lorg/zbus/mq/Consumer;->client:Lorg/zbus/net/http/Message$MessageInvoker;

    if-nez v0, :cond_0

    .line 133
    iget-object v0, p0, Lorg/zbus/mq/Consumer;->broker:Lorg/zbus/broker/Broker;

    invoke-direct {p0}, Lorg/zbus/mq/Consumer;->brokerHint()Lorg/zbus/broker/Broker$BrokerHint;

    move-result-object v1

    invoke-interface {v0, v1}, Lorg/zbus/broker/Broker;->getInvoker(Lorg/zbus/broker/Broker$BrokerHint;)Lorg/zbus/net/http/Message$MessageInvoker;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/mq/Consumer;->client:Lorg/zbus/net/http/Message$MessageInvoker;

    .line 135
    :cond_0
    iget-object v0, p0, Lorg/zbus/mq/Consumer;->client:Lorg/zbus/net/http/Message$MessageInvoker;

    const/16 v1, 0x2710

    invoke-interface {v0, p1, v1}, Lorg/zbus/net/http/Message$MessageInvoker;->invokeSync(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zbus/net/http/Message;

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 136
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public isConsumeHandlerRunInPool()Z
    .locals 1

    .line 334
    iget-boolean v0, p0, Lorg/zbus/mq/Consumer;->consumerHandlerRunInPool:Z

    return v0
.end method

.method public onException(Lorg/zbus/mq/Consumer$ConsumerExceptionHandler;)V
    .locals 0

    .line 272
    iput-object p1, p0, Lorg/zbus/mq/Consumer;->consumerExceptionHandler:Lorg/zbus/mq/Consumer$ConsumerExceptionHandler;

    return-void
.end method

.method public onMessage(Lorg/zbus/mq/Consumer$ConsumerHandler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 268
    iput-object p1, p0, Lorg/zbus/mq/Consumer;->consumerHandler:Lorg/zbus/mq/Consumer$ConsumerHandler;

    return-void
.end method

.method public routeMessage(Lorg/zbus/net/http/Message;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "route"

    .line 151
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setCmd(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    const/4 v0, 0x0

    .line 152
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setAck(Z)V

    .line 154
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->isResponse()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 155
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getStatus()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setOriginStatus(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 156
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->asRequest()Lorg/zbus/net/http/Message;

    .line 159
    :cond_0
    iget-object v0, p0, Lorg/zbus/mq/Consumer;->client:Lorg/zbus/net/http/Message$MessageInvoker;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lorg/zbus/net/http/Message$MessageInvoker;->invokeAsync(Ljava/lang/Object;Lorg/zbus/net/Sync$ResultCallback;)V

    return-void
.end method

.method public setConsumeTimeout(I)V
    .locals 0

    .line 314
    iput p1, p0, Lorg/zbus/mq/Consumer;->consumeTimeout:I

    return-void
.end method

.method public setConsumerHandlerExecutor(Ljava/util/concurrent/ThreadPoolExecutor;)V
    .locals 2

    .line 346
    iget-object v0, p0, Lorg/zbus/mq/Consumer;->consumerHandlerExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lorg/zbus/mq/Consumer;->ownConsumerHandlerExecutor:Z

    if-eqz v1, :cond_0

    .line 347
    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdown()V

    .line 349
    :cond_0
    iput-object p1, p0, Lorg/zbus/mq/Consumer;->consumerHandlerExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    return-void
.end method

.method public setConsumerHandlerPoolSize(I)V
    .locals 0

    .line 322
    iput p1, p0, Lorg/zbus/mq/Consumer;->consumerHandlerPoolSize:I

    return-void
.end method

.method public setConsumerHandlerRunInPool(Z)V
    .locals 0

    .line 338
    iput-boolean p1, p0, Lorg/zbus/mq/Consumer;->consumerHandlerRunInPool:Z

    return-void
.end method

.method public setInFlightMessageCount(I)V
    .locals 0

    .line 330
    iput p1, p0, Lorg/zbus/mq/Consumer;->inFlightMessageCount:I

    return-void
.end method

.method public setTopic(Ljava/lang/String;)V
    .locals 2

    .line 167
    iget v0, p0, Lorg/zbus/mq/Consumer;->mode:I

    sget-object v1, Lorg/zbus/mq/Protocol$MqMode;->PubSub:Lorg/zbus/mq/Protocol$MqMode;

    invoke-static {v0, v1}, Lorg/zbus/mq/Protocol$MqMode;->isEnabled(ILorg/zbus/mq/Protocol$MqMode;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 170
    iput-object p1, p0, Lorg/zbus/mq/Consumer;->topic:Ljava/lang/String;

    return-void

    .line 168
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "topic require PubSub mode"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public declared-synchronized start()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 303
    :try_start_0
    iget-object v0, p0, Lorg/zbus/mq/Consumer;->consumerThread:Ljava/lang/Thread;

    if-nez v0, :cond_0

    .line 304
    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Lorg/zbus/mq/Consumer;->consumerTask:Ljava/lang/Runnable;

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lorg/zbus/mq/Consumer;->consumerThread:Ljava/lang/Thread;

    .line 305
    iget-object v0, p0, Lorg/zbus/mq/Consumer;->consumerThread:Ljava/lang/Thread;

    const-string v1, "ConsumerThread"

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 308
    :cond_0
    iget-object v0, p0, Lorg/zbus/mq/Consumer;->consumerThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    .line 309
    monitor-exit p0

    return-void

    .line 310
    :cond_1
    :try_start_1
    iget-object v0, p0, Lorg/zbus/mq/Consumer;->consumerThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 311
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized start(Lorg/zbus/mq/Consumer$ConsumerHandler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 298
    :try_start_0
    invoke-virtual {p0, p1}, Lorg/zbus/mq/Consumer;->onMessage(Lorg/zbus/mq/Consumer$ConsumerHandler;)V

    .line 299
    invoke-virtual {p0}, Lorg/zbus/mq/Consumer;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 300
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public stop()V
    .locals 3

    .line 280
    iget-object v0, p0, Lorg/zbus/mq/Consumer;->consumerThread:Ljava/lang/Thread;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 281
    iget-object v0, p0, Lorg/zbus/mq/Consumer;->consumerThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 282
    iput-object v1, p0, Lorg/zbus/mq/Consumer;->consumerThread:Ljava/lang/Thread;

    .line 284
    :cond_0
    iget-boolean v0, p0, Lorg/zbus/mq/Consumer;->ownConsumerHandlerExecutor:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/zbus/mq/Consumer;->consumerHandlerExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    if-eqz v0, :cond_1

    .line 285
    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdown()V

    .line 286
    iput-object v1, p0, Lorg/zbus/mq/Consumer;->consumerHandlerExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 289
    :cond_1
    :try_start_0
    iget-object v0, p0, Lorg/zbus/mq/Consumer;->client:Lorg/zbus/net/http/Message$MessageInvoker;

    if-eqz v0, :cond_2

    .line 290
    iget-object v0, p0, Lorg/zbus/mq/Consumer;->broker:Lorg/zbus/broker/Broker;

    iget-object v1, p0, Lorg/zbus/mq/Consumer;->client:Lorg/zbus/net/http/Message$MessageInvoker;

    invoke-interface {v0, v1}, Lorg/zbus/broker/Broker;->closeInvoker(Lorg/zbus/net/http/Message$MessageInvoker;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 293
    sget-object v1, Lorg/zbus/mq/Consumer;->log:Lorg/zbus/kit/log/Logger;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public subscribe(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 174
    iget v0, p0, Lorg/zbus/mq/Consumer;->mode:I

    sget-object v1, Lorg/zbus/mq/Protocol$MqMode;->PubSub:Lorg/zbus/mq/Protocol$MqMode;

    invoke-static {v0, v1}, Lorg/zbus/mq/Protocol$MqMode;->isEnabled(ILorg/zbus/mq/Protocol$MqMode;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 178
    monitor-enter p0

    .line 179
    :try_start_0
    iget-object v0, p0, Lorg/zbus/mq/Consumer;->client:Lorg/zbus/net/http/Message$MessageInvoker;

    if-nez v0, :cond_0

    .line 180
    iget-object v0, p0, Lorg/zbus/mq/Consumer;->broker:Lorg/zbus/broker/Broker;

    invoke-direct {p0}, Lorg/zbus/mq/Consumer;->brokerHint()Lorg/zbus/broker/Broker$BrokerHint;

    move-result-object v1

    invoke-interface {v0, v1}, Lorg/zbus/broker/Broker;->getInvoker(Lorg/zbus/broker/Broker$BrokerHint;)Lorg/zbus/net/http/Message$MessageInvoker;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/mq/Consumer;->client:Lorg/zbus/net/http/Message$MessageInvoker;

    .line 182
    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 184
    new-instance v0, Lorg/zbus/net/http/Message;

    invoke-direct {v0}, Lorg/zbus/net/http/Message;-><init>()V

    const-string v1, "consume"

    .line 185
    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setCmd(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 186
    iget-object v1, p0, Lorg/zbus/mq/Consumer;->mq:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setMq(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 187
    iget-object v1, p0, Lorg/zbus/mq/Consumer;->accessToken:Ljava/lang/String;

    const-string v2, "token"

    invoke-virtual {v0, v2, v1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    .line 188
    invoke-virtual {v0, p1}, Lorg/zbus/net/http/Message;->setTopic(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 189
    iget-object p1, p0, Lorg/zbus/mq/Consumer;->client:Lorg/zbus/net/http/Message$MessageInvoker;

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Lorg/zbus/net/http/Message$MessageInvoker;->invokeAsync(Ljava/lang/Object;Lorg/zbus/net/Sync$ResultCallback;)V

    return-void

    :catchall_0
    move-exception p1

    .line 182
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    .line 175
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "subscribe require PubSub mode"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public take()Lorg/zbus/net/http/Message;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 122
    :goto_0
    iget v0, p0, Lorg/zbus/mq/Consumer;->consumeTimeout:I

    invoke-virtual {p0, v0}, Lorg/zbus/mq/Consumer;->take(I)Lorg/zbus/net/http/Message;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public take(I)Lorg/zbus/net/http/Message;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 63
    new-instance v0, Lorg/zbus/net/http/Message;

    invoke-direct {v0}, Lorg/zbus/net/http/Message;-><init>()V

    const-string v1, "consume"

    .line 64
    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setCmd(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 65
    iget-object v1, p0, Lorg/zbus/mq/Consumer;->mq:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setMq(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 66
    iget-object v1, p0, Lorg/zbus/mq/Consumer;->accessToken:Ljava/lang/String;

    const-string v2, "token"

    invoke-virtual {v0, v2, v1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    iget v1, p0, Lorg/zbus/mq/Consumer;->mode:I

    sget-object v2, Lorg/zbus/mq/Protocol$MqMode;->PubSub:Lorg/zbus/mq/Protocol$MqMode;

    invoke-static {v1, v2}, Lorg/zbus/mq/Protocol$MqMode;->isEnabled(ILorg/zbus/mq/Protocol$MqMode;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 68
    iget-object v1, p0, Lorg/zbus/mq/Consumer;->topic:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 69
    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setTopic(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    :cond_0
    const/4 v1, 0x0

    .line 75
    :try_start_0
    monitor-enter p0
    :try_end_0
    .catch Ljava/nio/channels/ClosedByInterruptException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 76
    :try_start_1
    iget-object v2, p0, Lorg/zbus/mq/Consumer;->client:Lorg/zbus/net/http/Message$MessageInvoker;

    if-nez v2, :cond_1

    .line 77
    iget-object v2, p0, Lorg/zbus/mq/Consumer;->broker:Lorg/zbus/broker/Broker;

    invoke-direct {p0}, Lorg/zbus/mq/Consumer;->brokerHint()Lorg/zbus/broker/Broker$BrokerHint;

    move-result-object v3

    invoke-interface {v2, v3}, Lorg/zbus/broker/Broker;->getInvoker(Lorg/zbus/broker/Broker$BrokerHint;)Lorg/zbus/net/http/Message$MessageInvoker;

    move-result-object v2

    iput-object v2, p0, Lorg/zbus/mq/Consumer;->client:Lorg/zbus/net/http/Message$MessageInvoker;

    .line 79
    :cond_1
    iget-object v2, p0, Lorg/zbus/mq/Consumer;->client:Lorg/zbus/net/http/Message$MessageInvoker;

    invoke-interface {v2, v0, p1}, Lorg/zbus/net/http/Message$MessageInvoker;->invokeSync(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zbus/net/http/Message;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 80
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-nez v0, :cond_2

    return-object v0

    .line 83
    :cond_2
    :try_start_3
    invoke-virtual {v0}, Lorg/zbus/net/http/Message;->getOriginId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/zbus/net/http/Message;->setId(Ljava/lang/String;)V

    const-string v2, "rawid"

    .line 84
    invoke-virtual {v0, v2}, Lorg/zbus/net/http/Message;->removeHead(Ljava/lang/String;)Ljava/lang/String;

    .line 85
    invoke-virtual {v0}, Lorg/zbus/net/http/Message;->isStatus200()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 86
    invoke-virtual {v0}, Lorg/zbus/net/http/Message;->getOriginUrl()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_3

    const-string p1, "/"

    goto :goto_0

    :cond_3
    const-string v2, "origin_url"

    .line 90
    invoke-virtual {v0, v2}, Lorg/zbus/net/http/Message;->removeHead(Ljava/lang/String;)Ljava/lang/String;

    .line 92
    :goto_0
    invoke-virtual {v0, p1}, Lorg/zbus/net/http/Message;->setUrl(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    return-object v0

    .line 96
    :cond_4
    invoke-virtual {v0}, Lorg/zbus/net/http/Message;->isStatus404()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 97
    invoke-virtual {p0}, Lorg/zbus/mq/Consumer;->createMQ()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 100
    invoke-virtual {p0, p1}, Lorg/zbus/mq/Consumer;->take(I)Lorg/zbus/net/http/Message;

    move-result-object p1

    return-object p1

    .line 98
    :cond_5
    new-instance p1, Lorg/zbus/mq/MqException;

    invoke-virtual {v0}, Lorg/zbus/net/http/Message;->getBodyString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p1, v2}, Lorg/zbus/mq/MqException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 102
    :cond_6
    new-instance p1, Lorg/zbus/mq/MqException;

    invoke-virtual {v0}, Lorg/zbus/net/http/Message;->getBodyString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p1, v2}, Lorg/zbus/mq/MqException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_3
    .catch Ljava/nio/channels/ClosedByInterruptException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    :catchall_0
    move-exception p1

    move-object v0, v1

    .line 80
    :goto_1
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    throw p1
    :try_end_5
    .catch Ljava/nio/channels/ClosedByInterruptException; {:try_start_5 .. :try_end_5} :catch_3
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    :catch_0
    move-exception p1

    goto :goto_2

    :catchall_1
    move-exception p1

    goto :goto_1

    :catch_1
    move-exception p1

    move-object v0, v1

    .line 106
    :goto_2
    sget-object v2, Lorg/zbus/mq/Consumer;->log:Lorg/zbus/kit/log/Logger;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, p1}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 108
    :try_start_6
    iget-object p1, p0, Lorg/zbus/mq/Consumer;->broker:Lorg/zbus/broker/Broker;

    iget-object v2, p0, Lorg/zbus/mq/Consumer;->client:Lorg/zbus/net/http/Message$MessageInvoker;

    invoke-interface {p1, v2}, Lorg/zbus/broker/Broker;->closeInvoker(Lorg/zbus/net/http/Message$MessageInvoker;)V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 112
    monitor-enter p0

    .line 113
    :try_start_7
    iput-object v1, p0, Lorg/zbus/mq/Consumer;->client:Lorg/zbus/net/http/Message$MessageInvoker;

    .line 114
    monitor-exit p0

    goto :goto_3

    :catchall_2
    move-exception p1

    monitor-exit p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    throw p1

    :catchall_3
    move-exception p1

    goto :goto_4

    :catch_2
    move-exception p1

    .line 110
    :try_start_8
    sget-object v2, Lorg/zbus/mq/Consumer;->log:Lorg/zbus/kit/log/Logger;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, p1}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 112
    monitor-enter p0

    .line 113
    :try_start_9
    iput-object v1, p0, Lorg/zbus/mq/Consumer;->client:Lorg/zbus/net/http/Message$MessageInvoker;

    .line 114
    monitor-exit p0

    :goto_3
    return-object v0

    :catchall_4
    move-exception p1

    monitor-exit p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    throw p1

    .line 112
    :goto_4
    monitor-enter p0

    .line 113
    :try_start_a
    iput-object v1, p0, Lorg/zbus/mq/Consumer;->client:Lorg/zbus/net/http/Message$MessageInvoker;

    .line 114
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    throw p1

    :catchall_5
    move-exception p1

    :try_start_b
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    throw p1

    :catch_3
    move-exception p1

    .line 104
    new-instance v0, Ljava/lang/InterruptedException;

    invoke-virtual {p1}, Ljava/nio/channels/ClosedByInterruptException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/InterruptedException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
