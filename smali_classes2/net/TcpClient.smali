.class public Lnet/TcpClient;
.super Ljava/lang/Object;
.source "TcpClient.java"

# interfaces
.implements Lnet/Client;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<REQ::",
        "Lnet/Sync$Id;",
        "RES::",
        "Lnet/Sync$Id;",
        ">",
        "Ljava/lang/Object;",
        "Lnet/Client<",
        "TREQ;TRES;>;"
    }
.end annotation


# instance fields
.field protected HEARTTIME:I

.field protected activeLatch:Ljava/util/concurrent/CountDownLatch;

.field private asyncConnectThread:Ljava/lang/Thread;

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

.field protected bootstrap:Lio/netty/bootstrap/Bootstrap;

.field protected channelFuture:Lio/netty/channel/ChannelFuture;

.field protected codecInitializer:Lnet/CodecInitializer;

.field protected connectTimeout:I

.field protected volatile connectedHandler:Lnet/Client$ConnectedHandler;

.field protected volatile disconnectedHandler:Lnet/Client$DisconnectedHandler;

.field protected volatile errorHandler:Lnet/Client$ErrorHandler;

.field protected group:Lio/netty/channel/EventLoopGroup;

.field protected volatile heartbeator:Ljava/util/concurrent/ScheduledExecutorService;

.field protected host:Ljava/lang/String;

.field private mLinks:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lnet/INetStatus;",
            ">;"
        }
    .end annotation
.end field

.field protected volatile msgHandler:Lnet/Client$MsgHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lnet/Client$MsgHandler<",
            "TRES;>;"
        }
    .end annotation
.end field

.field protected port:I

.field protected readTimeout:I

.field protected session:Lnet/Session;

.field protected sslCtx:Lio/netty/handler/ssl/SslContext;

.field protected final sync:Lnet/Sync;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lnet/Sync<",
            "TREQ;TRES;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;ILnet/IoDriver;)V
    .locals 2

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xbb8

    .line 38
    iput v0, p0, Lnet/TcpClient;->readTimeout:I

    const/16 v0, 0x1388

    .line 39
    iput v0, p0, Lnet/TcpClient;->connectTimeout:I

    const/4 v0, 0x5

    .line 40
    iput v0, p0, Lnet/TcpClient;->HEARTTIME:I

    .line 41
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lnet/TcpClient;->activeLatch:Ljava/util/concurrent/CountDownLatch;

    const/4 v0, 0x0

    .line 42
    iput-object v0, p0, Lnet/TcpClient;->attributes:Ljava/util/concurrent/ConcurrentMap;

    .line 43
    new-instance v1, Lnet/Sync;

    invoke-direct {v1}, Lnet/Sync;-><init>()V

    iput-object v1, p0, Lnet/TcpClient;->sync:Lnet/Sync;

    .line 44
    iput-object v0, p0, Lnet/TcpClient;->heartbeator:Ljava/util/concurrent/ScheduledExecutorService;

    .line 50
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v0, p0, Lnet/TcpClient;->mLinks:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 54
    iput-object p1, p0, Lnet/TcpClient;->host:Ljava/lang/String;

    .line 55
    iput p2, p0, Lnet/TcpClient;->port:I

    .line 56
    invoke-virtual {p3}, Lnet/IoDriver;->getGroup()Lio/netty/channel/EventLoopGroup;

    move-result-object v0

    iput-object v0, p0, Lnet/TcpClient;->group:Lio/netty/channel/EventLoopGroup;

    .line 57
    invoke-virtual {p3}, Lnet/IoDriver;->getSslContext()Lio/netty/handler/ssl/SslContext;

    move-result-object p3

    iput-object p3, p0, Lnet/TcpClient;->sslCtx:Lio/netty/handler/ssl/SslContext;

    .line 58
    new-instance p3, Lnet/TcpClient$1;

    invoke-direct {p3, p0}, Lnet/TcpClient$1;-><init>(Lnet/TcpClient;)V

    invoke-direct {p0, p3}, Lnet/TcpClient;->onConnected(Lnet/Client$ConnectedHandler;)V

    .line 71
    new-instance p3, Lnet/TcpClient$2;

    invoke-direct {p3, p0, p1, p2}, Lnet/TcpClient$2;-><init>(Lnet/TcpClient;Ljava/lang/String;I)V

    invoke-direct {p0, p3}, Lnet/TcpClient;->onDisconnected(Lnet/Client$DisconnectedHandler;)V

    return-void
.end method

.method static synthetic access$4(Lnet/TcpClient;)Ljava/util/concurrent/ConcurrentLinkedQueue;
    .locals 0

    .line 50
    iget-object p0, p0, Lnet/TcpClient;->mLinks:Ljava/util/concurrent/ConcurrentLinkedQueue;

    return-object p0
.end method

.method static synthetic access$5(Lnet/TcpClient;Ljava/lang/Thread;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lnet/TcpClient;->asyncConnectThread:Ljava/lang/Thread;

    return-void
.end method

.method private declared-synchronized cleanSession()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 144
    :try_start_0
    iget-object v0, p0, Lnet/TcpClient;->session:Lnet/Session;

    if-eqz v0, :cond_0

    .line 145
    iget-object v0, p0, Lnet/TcpClient;->session:Lnet/Session;

    invoke-interface {v0}, Lnet/Session;->close()V

    const/4 v0, 0x0

    .line 146
    iput-object v0, p0, Lnet/TcpClient;->session:Lnet/Session;

    .line 147
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lnet/TcpClient;->activeLatch:Ljava/util/concurrent/CountDownLatch;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 150
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private init()V
    .locals 2

    .line 107
    iget-object v0, p0, Lnet/TcpClient;->bootstrap:Lio/netty/bootstrap/Bootstrap;

    if-nez v0, :cond_0

    .line 108
    new-instance v0, Lio/netty/bootstrap/Bootstrap;

    invoke-direct {v0}, Lio/netty/bootstrap/Bootstrap;-><init>()V

    iput-object v0, p0, Lnet/TcpClient;->bootstrap:Lio/netty/bootstrap/Bootstrap;

    .line 109
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "netty:init"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 110
    iget-object v0, p0, Lnet/TcpClient;->bootstrap:Lio/netty/bootstrap/Bootstrap;

    iget-object v1, p0, Lnet/TcpClient;->group:Lio/netty/channel/EventLoopGroup;

    invoke-virtual {v0, v1}, Lio/netty/bootstrap/Bootstrap;->group(Lio/netty/channel/EventLoopGroup;)Lio/netty/bootstrap/AbstractBootstrap;

    move-result-object v0

    check-cast v0, Lio/netty/bootstrap/Bootstrap;

    const-class v1, Lio/netty/channel/socket/nio/NioSocketChannel;

    invoke-virtual {v0, v1}, Lio/netty/bootstrap/Bootstrap;->channel(Ljava/lang/Class;)Lio/netty/bootstrap/AbstractBootstrap;

    move-result-object v0

    check-cast v0, Lio/netty/bootstrap/Bootstrap;

    .line 111
    new-instance v1, Lnet/TcpClient$3;

    invoke-direct {v1, p0}, Lnet/TcpClient$3;-><init>(Lnet/TcpClient;)V

    invoke-virtual {v0, v1}, Lio/netty/bootstrap/Bootstrap;->handler(Lio/netty/channel/ChannelHandler;)Lio/netty/bootstrap/AbstractBootstrap;

    :cond_0
    return-void
.end method

.method private onConnected(Lnet/Client$ConnectedHandler;)V
    .locals 0

    .line 376
    iput-object p1, p0, Lnet/TcpClient;->connectedHandler:Lnet/Client$ConnectedHandler;

    return-void
.end method

.method private onDisconnected(Lnet/Client$DisconnectedHandler;)V
    .locals 0

    .line 385
    iput-object p1, p0, Lnet/TcpClient;->disconnectedHandler:Lnet/Client$DisconnectedHandler;

    return-void
.end method


# virtual methods
.method public addINetStatus(Lnet/INetStatus;)V
    .locals 1

    .line 95
    iget-object v0, p0, Lnet/TcpClient;->mLinks:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    return-void
.end method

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

    .line 328
    iget-object v0, p0, Lnet/TcpClient;->attributes:Ljava/util/concurrent/ConcurrentMap;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_0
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

    if-nez p2, :cond_0

    .line 333
    iget-object p2, p0, Lnet/TcpClient;->attributes:Ljava/util/concurrent/ConcurrentMap;

    if-eqz p2, :cond_3

    .line 334
    invoke-interface {p2, p1}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 338
    :cond_0
    iget-object v0, p0, Lnet/TcpClient;->attributes:Ljava/util/concurrent/ConcurrentMap;

    if-nez v0, :cond_2

    .line 339
    monitor-enter p0

    .line 340
    :try_start_0
    iget-object v0, p0, Lnet/TcpClient;->attributes:Ljava/util/concurrent/ConcurrentMap;

    if-nez v0, :cond_1

    .line 341
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lnet/TcpClient;->attributes:Ljava/util/concurrent/ConcurrentMap;

    .line 339
    :cond_1
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    .line 346
    :cond_2
    :goto_0
    iget-object v0, p0, Lnet/TcpClient;->attributes:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1, p2}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    :goto_1
    return-void
.end method

.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 351
    invoke-direct {p0, v0}, Lnet/TcpClient;->onConnected(Lnet/Client$ConnectedHandler;)V

    .line 352
    invoke-direct {p0, v0}, Lnet/TcpClient;->onDisconnected(Lnet/Client$DisconnectedHandler;)V

    .line 353
    iget-object v1, p0, Lnet/TcpClient;->asyncConnectThread:Ljava/lang/Thread;

    if-eqz v1, :cond_0

    .line 354
    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 355
    iput-object v0, p0, Lnet/TcpClient;->asyncConnectThread:Ljava/lang/Thread;

    .line 358
    :cond_0
    iget-object v1, p0, Lnet/TcpClient;->session:Lnet/Session;

    if-eqz v1, :cond_1

    .line 359
    invoke-interface {v1}, Lnet/Session;->close()V

    .line 360
    iput-object v0, p0, Lnet/TcpClient;->session:Lnet/Session;

    .line 363
    :cond_1
    iget-object v1, p0, Lnet/TcpClient;->heartbeator:Ljava/util/concurrent/ScheduledExecutorService;

    if-eqz v1, :cond_2

    .line 364
    iget-object v1, p0, Lnet/TcpClient;->heartbeator:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    .line 365
    iput-object v0, p0, Lnet/TcpClient;->heartbeator:Ljava/util/concurrent/ScheduledExecutorService;

    :cond_2
    return-void
.end method

.method public codec(Lnet/CodecInitializer;)V
    .locals 0

    .line 172
    iput-object p1, p0, Lnet/TcpClient;->codecInitializer:Lnet/CodecInitializer;

    return-void
.end method

.method public declared-synchronized connectAsync()V
    .locals 3

    monitor-enter p0

    .line 221
    :try_start_0
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "netty: start contect"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 222
    invoke-direct {p0}, Lnet/TcpClient;->init()V

    .line 223
    iget-object v0, p0, Lnet/TcpClient;->bootstrap:Lio/netty/bootstrap/Bootstrap;

    iget-object v1, p0, Lnet/TcpClient;->host:Ljava/lang/String;

    iget v2, p0, Lnet/TcpClient;->port:I

    invoke-virtual {v0, v1, v2}, Lio/netty/bootstrap/Bootstrap;->connect(Ljava/lang/String;I)Lio/netty/channel/ChannelFuture;

    move-result-object v0

    iput-object v0, p0, Lnet/TcpClient;->channelFuture:Lio/netty/channel/ChannelFuture;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 224
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public connectSync(J)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 234
    invoke-virtual {p0}, Lnet/TcpClient;->hasConnected()Z

    move-result p1

    const/4 p2, 0x1

    if-nez p1, :cond_2

    .line 235
    monitor-enter p0

    .line 236
    :try_start_0
    invoke-virtual {p0}, Lnet/TcpClient;->hasConnected()Z

    move-result p1

    if-nez p1, :cond_1

    .line 237
    invoke-virtual {p0}, Lnet/TcpClient;->connectAsync()V

    .line 238
    iget-object p1, p0, Lnet/TcpClient;->activeLatch:Ljava/util/concurrent/CountDownLatch;

    iget v0, p0, Lnet/TcpClient;->readTimeout:I

    int-to-long v0, v0

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p1, v0, v1, v2}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    .line 239
    invoke-virtual {p0}, Lnet/TcpClient;->hasConnected()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 240
    monitor-exit p0

    return p2

    :cond_0
    const-string p1, "Connection(%s:%d) timeout"

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 243
    iget-object v1, p0, Lnet/TcpClient;->host:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget v1, p0, Lnet/TcpClient;->port:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, p2

    .line 242
    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 244
    sget-object p2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p2, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 245
    invoke-direct {p0}, Lnet/TcpClient;->cleanSession()V

    .line 246
    monitor-exit p0

    return v2

    .line 235
    :cond_1
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_2
    :goto_0
    return p2
.end method

.method public ensureConnected()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 283
    :goto_0
    invoke-virtual {p0}, Lnet/TcpClient;->hasConnected()Z

    move-result v0

    if-nez v0, :cond_0

    .line 284
    iget v0, p0, Lnet/TcpClient;->connectTimeout:I

    int-to-long v0, v0

    invoke-virtual {p0, v0, v1}, Lnet/TcpClient;->connectSync(J)Z

    .line 285
    invoke-virtual {p0}, Lnet/TcpClient;->hasConnected()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 287
    iget v2, p0, Lnet/TcpClient;->connectTimeout:I

    int-to-double v2, v2

    const-wide v4, 0x408f400000000000L    # 1000.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    aput-object v2, v0, v1

    const-string v1, "Trying again in %.1f seconds"

    .line 286
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 288
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 289
    iget v0, p0, Lnet/TcpClient;->connectTimeout:I

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public ensureConnectedAsync()V
    .locals 2

    .line 257
    invoke-virtual {p0}, Lnet/TcpClient;->hasConnected()Z

    move-result v0

    if-nez v0, :cond_0

    .line 258
    iget-object v0, p0, Lnet/TcpClient;->asyncConnectThread:Ljava/lang/Thread;

    if-nez v0, :cond_0

    .line 259
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lnet/TcpClient$5;

    invoke-direct {v1, p0}, Lnet/TcpClient$5;-><init>(Lnet/TcpClient;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lnet/TcpClient;->asyncConnectThread:Ljava/lang/Thread;

    .line 269
    iget-object v0, p0, Lnet/TcpClient;->asyncConnectThread:Ljava/lang/Thread;

    const-string v1, "ClientConnectionAync"

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 270
    iget-object v0, p0, Lnet/TcpClient;->asyncConnectThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_0
    return-void
.end method

.method public getConnectedServerAddress()Ljava/lang/String;
    .locals 2

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lnet/TcpClient;->host:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lnet/TcpClient;->port:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public hasConnected()Z
    .locals 1

    .line 214
    iget-object v0, p0, Lnet/TcpClient;->session:Lnet/Session;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lnet/Session;->isActive()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public heartbeat()V
    .locals 0

    return-void
.end method

.method public bridge synthetic invokeAsync(Ljava/lang/Object;Lnet/Sync$ResultCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    check-cast p1, Lnet/Sync$Id;

    check-cast p2, Lnet/Sync$ResultCallback;

    invoke-virtual {p0, p1, p2}, Lnet/TcpClient;->invokeAsync(Lnet/Sync$Id;Lnet/Sync$ResultCallback;)V

    return-void
.end method

.method public invokeAsync(Lnet/Sync$Id;Lnet/Sync$ResultCallback;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TREQ;",
            "Lnet/Sync$ResultCallback<",
            "TRES;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 451
    iget-object v0, p0, Lnet/TcpClient;->sync:Lnet/Sync;

    iget v1, p0, Lnet/TcpClient;->readTimeout:I

    int-to-long v1, v1

    invoke-virtual {v0, p1, v1, v2, p2}, Lnet/Sync;->createTicket(Lnet/Sync$Id;JLnet/Sync$ResultCallback;)Lnet/Sync$Ticket;

    move-result-object p2

    goto :goto_0

    .line 452
    :cond_0
    invoke-interface {p1}, Lnet/Sync$Id;->getId()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_1

    .line 453
    invoke-static {}, Lnet/Sync$Ticket;->nextId()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lnet/Sync$Id;->setId(Ljava/lang/String;)V

    :cond_1
    const/4 p2, 0x0

    .line 456
    :goto_0
    :try_start_0
    invoke-virtual {p0, p1}, Lnet/TcpClient;->sendMessage(Lnet/Sync$Id;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 463
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_1
    return-void

    :catch_1
    move-exception p1

    if-eqz p2, :cond_2

    .line 459
    iget-object v0, p0, Lnet/TcpClient;->sync:Lnet/Sync;

    invoke-virtual {p2}, Lnet/Sync$Ticket;->getId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lnet/Sync;->removeTicket(Ljava/lang/String;)Lnet/Sync$Ticket;

    .line 461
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

    .line 1
    check-cast p1, Lnet/Sync$Id;

    invoke-virtual {p0, p1}, Lnet/TcpClient;->invokeSync(Lnet/Sync$Id;)Lnet/Sync$Id;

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

    .line 1
    check-cast p1, Lnet/Sync$Id;

    invoke-virtual {p0, p1, p2}, Lnet/TcpClient;->invokeSync(Lnet/Sync$Id;I)Lnet/Sync$Id;

    move-result-object p1

    return-object p1
.end method

.method public invokeSync(Lnet/Sync$Id;)Lnet/Sync$Id;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TREQ;)TRES;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 477
    iget v0, p0, Lnet/TcpClient;->readTimeout:I

    invoke-virtual {p0, p1, v0}, Lnet/TcpClient;->invokeSync(Lnet/Sync$Id;I)Lnet/Sync$Id;

    move-result-object p1

    return-object p1
.end method

.method public invokeSync(Lnet/Sync$Id;I)Lnet/Sync$Id;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TREQ;I)TRES;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 493
    :try_start_0
    iget-object v1, p0, Lnet/TcpClient;->sync:Lnet/Sync;

    int-to-long v2, p2

    invoke-virtual {v1, p1, v2, v3}, Lnet/Sync;->createTicket(Lnet/Sync$Id;J)Lnet/Sync$Ticket;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 494
    :try_start_1
    invoke-virtual {p0, p1}, Lnet/TcpClient;->sendMessage(Lnet/Sync$Id;)V

    .line 495
    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p2, v2, v3, p1}, Lnet/Sync$Ticket;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 496
    invoke-virtual {p2}, Lnet/Sync$Ticket;->response()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnet/Sync$Id;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p2, :cond_0

    .line 502
    iget-object v0, p0, Lnet/TcpClient;->sync:Lnet/Sync;

    invoke-virtual {p2}, Lnet/Sync$Ticket;->getId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lnet/Sync;->removeTicket(Ljava/lang/String;)Lnet/Sync$Ticket;

    :cond_0
    return-object p1

    :cond_1
    if-eqz p2, :cond_2

    iget-object p1, p0, Lnet/TcpClient;->sync:Lnet/Sync;

    invoke-virtual {p2}, Lnet/Sync$Ticket;->getId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lnet/Sync;->removeTicket(Ljava/lang/String;)Lnet/Sync$Ticket;

    :cond_2
    return-object v0

    :catchall_0
    move-exception p1

    goto :goto_0

    :catchall_1
    move-exception p1

    move-object p2, v0

    :goto_0
    if-eqz p2, :cond_3

    iget-object v0, p0, Lnet/TcpClient;->sync:Lnet/Sync;

    invoke-virtual {p2}, Lnet/Sync$Ticket;->getId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lnet/Sync;->removeTicket(Ljava/lang/String;)Lnet/Sync$Ticket;

    .line 504
    :cond_3
    throw p1
.end method

.method public onError(Lnet/Client$ErrorHandler;)V
    .locals 0

    .line 324
    iput-object p1, p0, Lnet/TcpClient;->errorHandler:Lnet/Client$ErrorHandler;

    return-void
.end method

.method public onMessage(Lnet/Client$MsgHandler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lnet/Client$MsgHandler<",
            "TRES;>;)V"
        }
    .end annotation

    .line 320
    iput-object p1, p0, Lnet/TcpClient;->msgHandler:Lnet/Client$MsgHandler;

    return-void
.end method

.method public onSessionCreated(Lnet/Session;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 389
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "netty:onSessionCreated:Session:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 390
    iput-object p1, p0, Lnet/TcpClient;->session:Lnet/Session;

    .line 391
    iget-object p1, p0, Lnet/TcpClient;->activeLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 392
    iget-object p1, p0, Lnet/TcpClient;->connectedHandler:Lnet/Client$ConnectedHandler;

    if-eqz p1, :cond_0

    .line 393
    iget-object p1, p0, Lnet/TcpClient;->connectedHandler:Lnet/Client$ConnectedHandler;

    invoke-interface {p1}, Lnet/Client$ConnectedHandler;->onConnected()V

    :cond_0
    return-void
.end method

.method public onSessionError(Ljava/lang/Throwable;Lnet/Session;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 426
    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "netty:onSessionError"

    invoke-virtual {p2, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 427
    iget-object p2, p0, Lnet/TcpClient;->errorHandler:Lnet/Client$ErrorHandler;

    if-eqz p2, :cond_0

    .line 428
    iget-object p2, p0, Lnet/TcpClient;->errorHandler:Lnet/Client$ErrorHandler;

    iget-object v0, p0, Lnet/TcpClient;->session:Lnet/Session;

    invoke-interface {p2, p1, v0}, Lnet/Client$ErrorHandler;->onError(Ljava/lang/Throwable;Lnet/Session;)V

    goto :goto_0

    .line 430
    :cond_0
    sget-object p2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onSessionIdle(Lnet/Session;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 435
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "netty:onSessionIdle"

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public declared-synchronized onSessionMessage(Ljava/lang/Object;Lnet/Session;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 412
    :try_start_0
    move-object p2, p1

    check-cast p2, Lnet/Sync$Id;

    .line 413
    iget-object v0, p0, Lnet/TcpClient;->sync:Lnet/Sync;

    invoke-interface {p2}, Lnet/Sync$Id;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lnet/Sync;->removeTicket(Ljava/lang/String;)Lnet/Sync$Ticket;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 415
    invoke-virtual {v0, p2}, Lnet/Sync$Ticket;->notifyResponse(Ljava/lang/Object;)V

    goto :goto_1

    .line 417
    :cond_0
    iget-object p2, p0, Lnet/TcpClient;->mLinks:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p2}, Ljava/util/concurrent/ConcurrentLinkedQueue;->iterator()Ljava/util/Iterator;

    move-result-object p2

    .line 418
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_1

    .line 423
    :goto_1
    monitor-exit p0

    return-void

    .line 419
    :cond_1
    :try_start_1
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/INetStatus;

    .line 420
    invoke-interface {v0, p1}, Lnet/INetStatus;->process(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public onSessionToDestroy(Lnet/Session;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 399
    iget-object p1, p0, Lnet/TcpClient;->session:Lnet/Session;

    if-eqz p1, :cond_0

    .line 400
    invoke-interface {p1}, Lnet/Session;->close()V

    const/4 p1, 0x0

    .line 401
    iput-object p1, p0, Lnet/TcpClient;->session:Lnet/Session;

    .line 404
    :cond_0
    iget-object p1, p0, Lnet/TcpClient;->sync:Lnet/Sync;

    invoke-virtual {p1}, Lnet/Sync;->clearTicket()V

    .line 405
    iget-object p1, p0, Lnet/TcpClient;->disconnectedHandler:Lnet/Client$DisconnectedHandler;

    if-eqz p1, :cond_1

    .line 406
    iget-object p1, p0, Lnet/TcpClient;->disconnectedHandler:Lnet/Client$DisconnectedHandler;

    invoke-interface {p1}, Lnet/Client$DisconnectedHandler;->onDisconnected()V

    :cond_1
    return-void
.end method

.method public remoteINetStatus(Lnet/INetStatus;)V
    .locals 1

    .line 100
    iget-object v0, p0, Lnet/TcpClient;->mLinks:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public bridge synthetic sendMessage(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 1
    check-cast p1, Lnet/Sync$Id;

    invoke-virtual {p0, p1}, Lnet/TcpClient;->sendMessage(Lnet/Sync$Id;)V

    return-void
.end method

.method public sendMessage(Lnet/Sync$Id;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TREQ;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 305
    monitor-enter p1

    .line 306
    :try_start_0
    invoke-virtual {p0}, Lnet/TcpClient;->hasConnected()Z

    move-result v0

    if-nez v0, :cond_1

    .line 307
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "netty:reconnect"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const-wide/16 v0, 0x2710

    .line 308
    invoke-virtual {p0, v0, v1}, Lnet/TcpClient;->connectSync(J)Z

    .line 309
    invoke-virtual {p0}, Lnet/TcpClient;->hasConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "Connection(%s:%d) timeout"

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 311
    iget-object v3, p0, Lnet/TcpClient;->host:Ljava/lang/String;

    aput-object v3, v1, v2

    const/4 v2, 0x1

    iget v3, p0, Lnet/TcpClient;->port:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    .line 310
    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 312
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 315
    :cond_1
    :goto_0
    iget-object v0, p0, Lnet/TcpClient;->session:Lnet/Session;

    invoke-interface {v0, p1}, Lnet/Session;->writeAndFlush(Ljava/lang/Object;)V

    .line 305
    monitor-exit p1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public shutdown()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 160
    invoke-direct {p0, v0}, Lnet/TcpClient;->onDisconnected(Lnet/Client$DisconnectedHandler;)V

    .line 161
    invoke-virtual {p0}, Lnet/TcpClient;->stopHeartbeat()V

    .line 162
    invoke-direct {p0}, Lnet/TcpClient;->cleanSession()V

    return-void
.end method

.method public declared-synchronized startHeartbeat(I)V
    .locals 8

    monitor-enter p0

    .line 181
    :try_start_0
    iget-object v0, p0, Lnet/TcpClient;->heartbeator:Ljava/util/concurrent/ScheduledExecutorService;

    if-nez v0, :cond_0

    .line 182
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "netty:startHeartbeat,time:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 183
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lnet/TcpClient;->heartbeator:Ljava/util/concurrent/ScheduledExecutorService;

    .line 184
    iget-object v1, p0, Lnet/TcpClient;->heartbeator:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lnet/TcpClient$4;

    invoke-direct {v2, p0}, Lnet/TcpClient$4;-><init>(Lnet/TcpClient;)V

    int-to-long v5, p1

    .line 192
    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    move-wide v3, v5

    .line 184
    invoke-interface/range {v1 .. v7}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 195
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public stopHeartbeat()V
    .locals 2

    .line 201
    iget-object v0, p0, Lnet/TcpClient;->heartbeator:Ljava/util/concurrent/ScheduledExecutorService;

    if-eqz v0, :cond_0

    .line 202
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "netty:stopHeartbeat"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 203
    iget-object v0, p0, Lnet/TcpClient;->heartbeator:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdown()V

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    .line 510
    invoke-virtual {p0}, Lnet/TcpClient;->hasConnected()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Lnet/TcpClient;->host:Ljava/lang/String;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget v1, p0, Lnet/TcpClient;->port:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const-string v1, "(connected=%s, remote=%s:%d)"

    .line 509
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
