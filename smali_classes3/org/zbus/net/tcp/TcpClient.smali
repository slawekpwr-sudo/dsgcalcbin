.class public Lorg/zbus/net/tcp/TcpClient;
.super Ljava/lang/Object;
.source "TcpClient.java"

# interfaces
.implements Lorg/zbus/net/Client;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<REQ::",
        "Lorg/zbus/net/Sync$Id;",
        "RES::",
        "Lorg/zbus/net/Sync$Id;",
        ">",
        "Ljava/lang/Object;",
        "Lorg/zbus/net/Client<",
        "TREQ;TRES;>;"
    }
.end annotation


# static fields
.field private static final log:Lorg/zbus/kit/log/Logger;


# instance fields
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

.field protected codecInitializer:Lorg/zbus/net/CodecInitializer;

.field protected connectTimeout:I

.field protected volatile connectedHandler:Lorg/zbus/net/Client$ConnectedHandler;

.field protected volatile disconnectedHandler:Lorg/zbus/net/Client$DisconnectedHandler;

.field protected volatile errorHandler:Lorg/zbus/net/Client$ErrorHandler;

.field protected final group:Lio/netty/channel/EventLoopGroup;

.field protected volatile heartbeator:Ljava/util/concurrent/ScheduledExecutorService;

.field protected final host:Ljava/lang/String;

.field protected volatile msgHandler:Lorg/zbus/net/Client$MsgHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/zbus/net/Client$MsgHandler<",
            "TRES;>;"
        }
    .end annotation
.end field

.field protected final port:I

.field protected readTimeout:I

.field protected session:Lorg/zbus/net/Session;

.field protected sslCtx:Lio/netty/handler/ssl/SslContext;

.field protected final sync:Lorg/zbus/net/Sync;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/zbus/net/Sync<",
            "TREQ;TRES;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 36
    const-class v0, Lorg/zbus/net/tcp/TcpClient;

    invoke-static {v0}, Lorg/zbus/kit/log/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;

    move-result-object v0

    sput-object v0, Lorg/zbus/net/tcp/TcpClient;->log:Lorg/zbus/kit/log/Logger;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/zbus/net/IoDriver;)V
    .locals 3

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xbb8

    .line 47
    iput v0, p0, Lorg/zbus/net/tcp/TcpClient;->readTimeout:I

    .line 48
    iput v0, p0, Lorg/zbus/net/tcp/TcpClient;->connectTimeout:I

    .line 49
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->activeLatch:Ljava/util/concurrent/CountDownLatch;

    const/4 v0, 0x0

    .line 51
    iput-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->attributes:Ljava/util/concurrent/ConcurrentMap;

    .line 53
    new-instance v2, Lorg/zbus/net/Sync;

    invoke-direct {v2}, Lorg/zbus/net/Sync;-><init>()V

    iput-object v2, p0, Lorg/zbus/net/tcp/TcpClient;->sync:Lorg/zbus/net/Sync;

    .line 55
    iput-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->heartbeator:Ljava/util/concurrent/ScheduledExecutorService;

    .line 63
    invoke-virtual {p2}, Lorg/zbus/net/IoDriver;->getGroup()Lio/netty/channel/EventLoopGroup;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->group:Lio/netty/channel/EventLoopGroup;

    .line 64
    invoke-virtual {p2}, Lorg/zbus/net/IoDriver;->getSslContext()Lio/netty/handler/ssl/SslContext;

    move-result-object p2

    iput-object p2, p0, Lorg/zbus/net/tcp/TcpClient;->sslCtx:Lio/netty/handler/ssl/SslContext;

    const-string p2, ":"

    .line 66
    invoke-virtual {p1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    .line 67
    array-length v0, p2

    const/4 v2, 0x2

    if-gt v0, v2, :cond_1

    const/4 p1, 0x0

    .line 70
    aget-object p1, p2, p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/net/tcp/TcpClient;->host:Ljava/lang/String;

    .line 71
    array-length p1, p2

    if-le p1, v1, :cond_0

    .line 72
    aget-object p1, p2, v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lorg/zbus/net/tcp/TcpClient;->port:I

    goto :goto_0

    :cond_0
    const/16 p1, 0x50

    .line 74
    iput p1, p0, Lorg/zbus/net/tcp/TcpClient;->port:I

    .line 77
    :goto_0
    new-instance p1, Lorg/zbus/net/tcp/TcpClient$1;

    invoke-direct {p1, p0}, Lorg/zbus/net/tcp/TcpClient$1;-><init>(Lorg/zbus/net/tcp/TcpClient;)V

    invoke-virtual {p0, p1}, Lorg/zbus/net/tcp/TcpClient;->onConnected(Lorg/zbus/net/Client$ConnectedHandler;)V

    .line 85
    new-instance p1, Lorg/zbus/net/tcp/TcpClient$2;

    invoke-direct {p1, p0}, Lorg/zbus/net/tcp/TcpClient$2;-><init>(Lorg/zbus/net/tcp/TcpClient;)V

    invoke-virtual {p0, p1}, Lorg/zbus/net/tcp/TcpClient;->onDisconnected(Lorg/zbus/net/Client$DisconnectedHandler;)V

    return-void

    .line 68
    :cond_1
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Address invalid: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method static synthetic access$000()Lorg/zbus/kit/log/Logger;
    .locals 1

    .line 35
    sget-object v0, Lorg/zbus/net/tcp/TcpClient;->log:Lorg/zbus/kit/log/Logger;

    return-object v0
.end method

.method static synthetic access$102(Lorg/zbus/net/tcp/TcpClient;Ljava/lang/Thread;)Ljava/lang/Thread;
    .locals 0

    .line 35
    iput-object p1, p0, Lorg/zbus/net/tcp/TcpClient;->asyncConnectThread:Ljava/lang/Thread;

    return-object p1
.end method

.method private declared-synchronized cleanSession()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 128
    :try_start_0
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->session:Lorg/zbus/net/Session;

    if-eqz v0, :cond_0

    .line 129
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->session:Lorg/zbus/net/Session;

    invoke-interface {v0}, Lorg/zbus/net/Session;->close()V

    const/4 v0, 0x0

    .line 130
    iput-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->session:Lorg/zbus/net/Session;

    .line 131
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->activeLatch:Ljava/util/concurrent/CountDownLatch;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 133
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

    .line 99
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->bootstrap:Lio/netty/bootstrap/Bootstrap;

    if-eqz v0, :cond_0

    return-void

    .line 101
    :cond_0
    new-instance v0, Lio/netty/bootstrap/Bootstrap;

    invoke-direct {v0}, Lio/netty/bootstrap/Bootstrap;-><init>()V

    iput-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->bootstrap:Lio/netty/bootstrap/Bootstrap;

    .line 102
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->bootstrap:Lio/netty/bootstrap/Bootstrap;

    iget-object v1, p0, Lorg/zbus/net/tcp/TcpClient;->group:Lio/netty/channel/EventLoopGroup;

    invoke-virtual {v0, v1}, Lio/netty/bootstrap/Bootstrap;->group(Lio/netty/channel/EventLoopGroup;)Lio/netty/bootstrap/AbstractBootstrap;

    move-result-object v0

    check-cast v0, Lio/netty/bootstrap/Bootstrap;

    const-class v1, Lio/netty/channel/socket/nio/NioSocketChannel;

    .line 103
    invoke-virtual {v0, v1}, Lio/netty/bootstrap/Bootstrap;->channel(Ljava/lang/Class;)Lio/netty/bootstrap/AbstractBootstrap;

    move-result-object v0

    check-cast v0, Lio/netty/bootstrap/Bootstrap;

    new-instance v1, Lorg/zbus/net/tcp/TcpClient$3;

    invoke-direct {v1, p0}, Lorg/zbus/net/tcp/TcpClient$3;-><init>(Lorg/zbus/net/tcp/TcpClient;)V

    .line 104
    invoke-virtual {v0, v1}, Lio/netty/bootstrap/Bootstrap;->handler(Lio/netty/channel/ChannelHandler;)Lio/netty/bootstrap/AbstractBootstrap;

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

    .line 266
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->attributes:Ljava/util/concurrent/ConcurrentMap;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 270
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

    if-nez p2, :cond_1

    .line 275
    iget-object p2, p0, Lorg/zbus/net/tcp/TcpClient;->attributes:Ljava/util/concurrent/ConcurrentMap;

    if-eqz p2, :cond_0

    .line 276
    invoke-interface {p2, p1}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void

    .line 280
    :cond_1
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->attributes:Ljava/util/concurrent/ConcurrentMap;

    if-nez v0, :cond_3

    .line 281
    monitor-enter p0

    .line 282
    :try_start_0
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->attributes:Ljava/util/concurrent/ConcurrentMap;

    if-nez v0, :cond_2

    .line 283
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->attributes:Ljava/util/concurrent/ConcurrentMap;

    .line 285
    :cond_2
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    .line 287
    :cond_3
    :goto_0
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->attributes:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1, p2}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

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

    .line 245
    invoke-virtual {p0, v0}, Lorg/zbus/net/tcp/TcpClient;->onConnected(Lorg/zbus/net/Client$ConnectedHandler;)V

    .line 246
    invoke-virtual {p0, v0}, Lorg/zbus/net/tcp/TcpClient;->onDisconnected(Lorg/zbus/net/Client$DisconnectedHandler;)V

    .line 248
    iget-object v1, p0, Lorg/zbus/net/tcp/TcpClient;->asyncConnectThread:Ljava/lang/Thread;

    if-eqz v1, :cond_0

    .line 249
    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 250
    iput-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->asyncConnectThread:Ljava/lang/Thread;

    .line 253
    :cond_0
    iget-object v1, p0, Lorg/zbus/net/tcp/TcpClient;->session:Lorg/zbus/net/Session;

    if-eqz v1, :cond_1

    .line 254
    invoke-interface {v1}, Lorg/zbus/net/Session;->close()V

    .line 255
    iput-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->session:Lorg/zbus/net/Session;

    .line 257
    :cond_1
    iget-object v1, p0, Lorg/zbus/net/tcp/TcpClient;->heartbeator:Ljava/util/concurrent/ScheduledExecutorService;

    if-eqz v1, :cond_2

    .line 258
    iget-object v1, p0, Lorg/zbus/net/tcp/TcpClient;->heartbeator:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    .line 259
    iput-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->heartbeator:Ljava/util/concurrent/ScheduledExecutorService;

    :cond_2
    return-void
.end method

.method public codec(Lorg/zbus/net/CodecInitializer;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lorg/zbus/net/tcp/TcpClient;->codecInitializer:Lorg/zbus/net/CodecInitializer;

    return-void
.end method

.method public declared-synchronized connectAsync()V
    .locals 3

    monitor-enter p0

    .line 195
    :try_start_0
    invoke-direct {p0}, Lorg/zbus/net/tcp/TcpClient;->init()V

    .line 197
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->bootstrap:Lio/netty/bootstrap/Bootstrap;

    iget-object v1, p0, Lorg/zbus/net/tcp/TcpClient;->host:Ljava/lang/String;

    iget v2, p0, Lorg/zbus/net/tcp/TcpClient;->port:I

    invoke-virtual {v0, v1, v2}, Lio/netty/bootstrap/Bootstrap;->connect(Ljava/lang/String;I)Lio/netty/channel/ChannelFuture;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->channelFuture:Lio/netty/channel/ChannelFuture;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 198
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public connectSync(J)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 202
    invoke-virtual {p0}, Lorg/zbus/net/tcp/TcpClient;->hasConnected()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 204
    :cond_0
    monitor-enter p0

    .line 205
    :try_start_0
    invoke-virtual {p0}, Lorg/zbus/net/tcp/TcpClient;->hasConnected()Z

    move-result p1

    if-nez p1, :cond_2

    .line 206
    invoke-virtual {p0}, Lorg/zbus/net/tcp/TcpClient;->connectAsync()V

    .line 207
    iget-object p1, p0, Lorg/zbus/net/tcp/TcpClient;->activeLatch:Ljava/util/concurrent/CountDownLatch;

    iget p2, p0, Lorg/zbus/net/tcp/TcpClient;->readTimeout:I

    int-to-long v0, p2

    sget-object p2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p1, v0, v1, p2}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    .line 209
    invoke-virtual {p0}, Lorg/zbus/net/tcp/TcpClient;->hasConnected()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 210
    monitor-exit p0

    return-void

    :cond_1
    const-string p1, "Connection(%s:%d) timeout"

    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v0, 0x0

    .line 212
    iget-object v1, p0, Lorg/zbus/net/tcp/TcpClient;->host:Ljava/lang/String;

    aput-object v1, p2, v0

    const/4 v0, 0x1

    iget v1, p0, Lorg/zbus/net/tcp/TcpClient;->port:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, p2, v0

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 213
    sget-object p2, Lorg/zbus/net/tcp/TcpClient;->log:Lorg/zbus/kit/log/Logger;

    invoke-virtual {p2, p1}, Lorg/zbus/kit/log/Logger;->warn(Ljava/lang/String;)V

    .line 214
    invoke-direct {p0}, Lorg/zbus/net/tcp/TcpClient;->cleanSession()V

    .line 216
    :cond_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public ensureConnected()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 220
    :goto_0
    invoke-virtual {p0}, Lorg/zbus/net/tcp/TcpClient;->hasConnected()Z

    move-result v0

    if-nez v0, :cond_1

    .line 221
    iget v0, p0, Lorg/zbus/net/tcp/TcpClient;->connectTimeout:I

    int-to-long v0, v0

    invoke-virtual {p0, v0, v1}, Lorg/zbus/net/tcp/TcpClient;->connectSync(J)V

    .line 222
    invoke-virtual {p0}, Lorg/zbus/net/tcp/TcpClient;->hasConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 224
    iget v2, p0, Lorg/zbus/net/tcp/TcpClient;->connectTimeout:I

    int-to-double v2, v2

    const-wide v4, 0x408f400000000000L    # 1000.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    aput-object v2, v0, v1

    const-string v1, "Trying again in %.1f seconds"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 225
    sget-object v1, Lorg/zbus/net/tcp/TcpClient;->log:Lorg/zbus/kit/log/Logger;

    invoke-virtual {v1, v0}, Lorg/zbus/kit/log/Logger;->warn(Ljava/lang/String;)V

    .line 226
    iget v0, p0, Lorg/zbus/net/tcp/TcpClient;->connectTimeout:I

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method public ensureConnectedAsync()V
    .locals 2

    .line 173
    invoke-virtual {p0}, Lorg/zbus/net/tcp/TcpClient;->hasConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 174
    :cond_0
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->asyncConnectThread:Ljava/lang/Thread;

    if-eqz v0, :cond_1

    return-void

    .line 176
    :cond_1
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lorg/zbus/net/tcp/TcpClient$5;

    invoke-direct {v1, p0}, Lorg/zbus/net/tcp/TcpClient$5;-><init>(Lorg/zbus/net/tcp/TcpClient;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->asyncConnectThread:Ljava/lang/Thread;

    .line 189
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->asyncConnectThread:Ljava/lang/Thread;

    const-string v1, "ClientConnectionAync"

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 190
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->asyncConnectThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public getConnectedServerAddress()Ljava/lang/String;
    .locals 2

    .line 95
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lorg/zbus/net/tcp/TcpClient;->host:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lorg/zbus/net/tcp/TcpClient;->port:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public hasConnected()Z
    .locals 1

    .line 168
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->session:Lorg/zbus/net/Session;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lorg/zbus/net/Session;->isActive()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public heartbeat()V
    .locals 0

    return-void
.end method

.method public bridge synthetic invokeAsync(Ljava/lang/Object;Lorg/zbus/net/Sync$ResultCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 35
    check-cast p1, Lorg/zbus/net/Sync$Id;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/net/tcp/TcpClient;->invokeAsync(Lorg/zbus/net/Sync$Id;Lorg/zbus/net/Sync$ResultCallback;)V

    return-void
.end method

.method public invokeAsync(Lorg/zbus/net/Sync$Id;Lorg/zbus/net/Sync$ResultCallback;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TREQ;",
            "Lorg/zbus/net/Sync$ResultCallback<",
            "TRES;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 345
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->sync:Lorg/zbus/net/Sync;

    iget v1, p0, Lorg/zbus/net/tcp/TcpClient;->readTimeout:I

    int-to-long v1, v1

    invoke-virtual {v0, p1, v1, v2, p2}, Lorg/zbus/net/Sync;->createTicket(Lorg/zbus/net/Sync$Id;JLorg/zbus/net/Sync$ResultCallback;)Lorg/zbus/net/Sync$Ticket;

    move-result-object p2

    goto :goto_0

    .line 347
    :cond_0
    invoke-interface {p1}, Lorg/zbus/net/Sync$Id;->getId()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_1

    .line 348
    invoke-static {}, Lorg/zbus/net/Sync$Ticket;->nextId()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lorg/zbus/net/Sync$Id;->setId(Ljava/lang/String;)V

    :cond_1
    const/4 p2, 0x0

    .line 352
    :goto_0
    :try_start_0
    invoke-virtual {p0, p1}, Lorg/zbus/net/tcp/TcpClient;->sendMessage(Lorg/zbus/net/Sync$Id;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 359
    sget-object p2, Lorg/zbus/net/tcp/TcpClient;->log:Lorg/zbus/kit/log/Logger;

    invoke-virtual {p1}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0, p1}, Lorg/zbus/kit/log/Logger;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_1
    return-void

    :catch_1
    move-exception p1

    if-eqz p2, :cond_2

    .line 355
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->sync:Lorg/zbus/net/Sync;

    invoke-virtual {p2}, Lorg/zbus/net/Sync$Ticket;->getId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lorg/zbus/net/Sync;->removeTicket(Ljava/lang/String;)Lorg/zbus/net/Sync$Ticket;

    .line 357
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

    .line 35
    check-cast p1, Lorg/zbus/net/Sync$Id;

    invoke-virtual {p0, p1}, Lorg/zbus/net/tcp/TcpClient;->invokeSync(Lorg/zbus/net/Sync$Id;)Lorg/zbus/net/Sync$Id;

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

    .line 35
    check-cast p1, Lorg/zbus/net/Sync$Id;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/net/tcp/TcpClient;->invokeSync(Lorg/zbus/net/Sync$Id;I)Lorg/zbus/net/Sync$Id;

    move-result-object p1

    return-object p1
.end method

.method public invokeSync(Lorg/zbus/net/Sync$Id;)Lorg/zbus/net/Sync$Id;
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

    .line 364
    iget v0, p0, Lorg/zbus/net/tcp/TcpClient;->readTimeout:I

    invoke-virtual {p0, p1, v0}, Lorg/zbus/net/tcp/TcpClient;->invokeSync(Lorg/zbus/net/Sync$Id;I)Lorg/zbus/net/Sync$Id;

    move-result-object p1

    return-object p1
.end method

.method public invokeSync(Lorg/zbus/net/Sync$Id;I)Lorg/zbus/net/Sync$Id;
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

    .line 370
    :try_start_0
    iget-object v1, p0, Lorg/zbus/net/tcp/TcpClient;->sync:Lorg/zbus/net/Sync;

    int-to-long v2, p2

    invoke-virtual {v1, p1, v2, v3}, Lorg/zbus/net/Sync;->createTicket(Lorg/zbus/net/Sync$Id;J)Lorg/zbus/net/Sync$Ticket;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 371
    :try_start_1
    invoke-virtual {p0, p1}, Lorg/zbus/net/tcp/TcpClient;->sendMessage(Lorg/zbus/net/Sync$Id;)V

    .line 372
    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p2, v2, v3, p1}, Lorg/zbus/net/Sync$Ticket;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez p1, :cond_1

    if-eqz p2, :cond_0

    .line 378
    iget-object p1, p0, Lorg/zbus/net/tcp/TcpClient;->sync:Lorg/zbus/net/Sync;

    invoke-virtual {p2}, Lorg/zbus/net/Sync$Ticket;->getId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/zbus/net/Sync;->removeTicket(Ljava/lang/String;)Lorg/zbus/net/Sync$Ticket;

    :cond_0
    return-object v0

    .line 375
    :cond_1
    :try_start_2
    invoke-virtual {p2}, Lorg/zbus/net/Sync$Ticket;->response()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zbus/net/Sync$Id;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p2, :cond_2

    .line 378
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->sync:Lorg/zbus/net/Sync;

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

    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->sync:Lorg/zbus/net/Sync;

    invoke-virtual {p2}, Lorg/zbus/net/Sync$Ticket;->getId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lorg/zbus/net/Sync;->removeTicket(Ljava/lang/String;)Lorg/zbus/net/Sync$Ticket;

    :cond_3
    throw p1
.end method

.method public onConnected(Lorg/zbus/net/Client$ConnectedHandler;)V
    .locals 0

    .line 299
    iput-object p1, p0, Lorg/zbus/net/tcp/TcpClient;->connectedHandler:Lorg/zbus/net/Client$ConnectedHandler;

    return-void
.end method

.method public onDisconnected(Lorg/zbus/net/Client$DisconnectedHandler;)V
    .locals 0

    .line 303
    iput-object p1, p0, Lorg/zbus/net/tcp/TcpClient;->disconnectedHandler:Lorg/zbus/net/Client$DisconnectedHandler;

    return-void
.end method

.method public onError(Lorg/zbus/net/Client$ErrorHandler;)V
    .locals 0

    .line 295
    iput-object p1, p0, Lorg/zbus/net/tcp/TcpClient;->errorHandler:Lorg/zbus/net/Client$ErrorHandler;

    return-void
.end method

.method public onMessage(Lorg/zbus/net/Client$MsgHandler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zbus/net/Client$MsgHandler<",
            "TRES;>;)V"
        }
    .end annotation

    .line 291
    iput-object p1, p0, Lorg/zbus/net/tcp/TcpClient;->msgHandler:Lorg/zbus/net/Client$MsgHandler;

    return-void
.end method

.method public onSessionCreated(Lorg/zbus/net/Session;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 309
    iput-object p1, p0, Lorg/zbus/net/tcp/TcpClient;->session:Lorg/zbus/net/Session;

    .line 310
    iget-object p1, p0, Lorg/zbus/net/tcp/TcpClient;->activeLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 311
    iget-object p1, p0, Lorg/zbus/net/tcp/TcpClient;->connectedHandler:Lorg/zbus/net/Client$ConnectedHandler;

    if-eqz p1, :cond_0

    .line 312
    iget-object p1, p0, Lorg/zbus/net/tcp/TcpClient;->connectedHandler:Lorg/zbus/net/Client$ConnectedHandler;

    invoke-interface {p1}, Lorg/zbus/net/Client$ConnectedHandler;->onConnected()V

    :cond_0
    return-void
.end method

.method public onSessionError(Ljava/lang/Throwable;Lorg/zbus/net/Session;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 330
    iget-object p2, p0, Lorg/zbus/net/tcp/TcpClient;->errorHandler:Lorg/zbus/net/Client$ErrorHandler;

    if-eqz p2, :cond_0

    .line 331
    iget-object p2, p0, Lorg/zbus/net/tcp/TcpClient;->errorHandler:Lorg/zbus/net/Client$ErrorHandler;

    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->session:Lorg/zbus/net/Session;

    invoke-interface {p2, p1, v0}, Lorg/zbus/net/Client$ErrorHandler;->onError(Ljava/lang/Throwable;Lorg/zbus/net/Session;)V

    goto :goto_0

    .line 333
    :cond_0
    sget-object p2, Lorg/zbus/net/tcp/TcpClient;->log:Lorg/zbus/kit/log/Logger;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0, p1}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public onSessionIdle(Lorg/zbus/net/Session;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public onSessionMessage(Ljava/lang/Object;Lorg/zbus/net/Session;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 386
    check-cast p1, Lorg/zbus/net/Sync$Id;

    .line 387
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->sync:Lorg/zbus/net/Sync;

    invoke-interface {p1}, Lorg/zbus/net/Sync$Id;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/zbus/net/Sync;->removeTicket(Ljava/lang/String;)Lorg/zbus/net/Sync$Ticket;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 389
    invoke-virtual {v0, p1}, Lorg/zbus/net/Sync$Ticket;->notifyResponse(Ljava/lang/Object;)V

    return-void

    .line 393
    :cond_0
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->msgHandler:Lorg/zbus/net/Client$MsgHandler;

    if-eqz v0, :cond_1

    .line 394
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->msgHandler:Lorg/zbus/net/Client$MsgHandler;

    invoke-interface {v0, p1, p2}, Lorg/zbus/net/Client$MsgHandler;->handle(Ljava/lang/Object;Lorg/zbus/net/Session;)V

    return-void

    .line 398
    :cond_1
    sget-object p2, Lorg/zbus/net/tcp/TcpClient;->log:Lorg/zbus/kit/log/Logger;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "!!!!!!!!!!!!!!!!!!!!!!!!!!Drop,%s"

    invoke-virtual {p2, p1, v0}, Lorg/zbus/kit/log/Logger;->warn(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public onSessionToDestroy(Lorg/zbus/net/Session;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 317
    iget-object p1, p0, Lorg/zbus/net/tcp/TcpClient;->session:Lorg/zbus/net/Session;

    if-eqz p1, :cond_0

    .line 318
    invoke-interface {p1}, Lorg/zbus/net/Session;->close()V

    const/4 p1, 0x0

    .line 319
    iput-object p1, p0, Lorg/zbus/net/tcp/TcpClient;->session:Lorg/zbus/net/Session;

    .line 321
    :cond_0
    iget-object p1, p0, Lorg/zbus/net/tcp/TcpClient;->sync:Lorg/zbus/net/Sync;

    invoke-virtual {p1}, Lorg/zbus/net/Sync;->clearTicket()V

    .line 323
    iget-object p1, p0, Lorg/zbus/net/tcp/TcpClient;->disconnectedHandler:Lorg/zbus/net/Client$DisconnectedHandler;

    if-eqz p1, :cond_1

    .line 324
    iget-object p1, p0, Lorg/zbus/net/tcp/TcpClient;->disconnectedHandler:Lorg/zbus/net/Client$DisconnectedHandler;

    invoke-interface {p1}, Lorg/zbus/net/Client$DisconnectedHandler;->onDisconnected()V

    :cond_1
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

    .line 35
    check-cast p1, Lorg/zbus/net/Sync$Id;

    invoke-virtual {p0, p1}, Lorg/zbus/net/tcp/TcpClient;->sendMessage(Lorg/zbus/net/Sync$Id;)V

    return-void
.end method

.method public sendMessage(Lorg/zbus/net/Sync$Id;)V
    .locals 2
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

    .line 231
    invoke-virtual {p0}, Lorg/zbus/net/tcp/TcpClient;->hasConnected()Z

    move-result v0

    if-nez v0, :cond_1

    const-wide/16 v0, 0x2710

    .line 232
    invoke-virtual {p0, v0, v1}, Lorg/zbus/net/tcp/TcpClient;->connectSync(J)V

    .line 233
    invoke-virtual {p0}, Lorg/zbus/net/tcp/TcpClient;->hasConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    .line 234
    iget-object v1, p0, Lorg/zbus/net/tcp/TcpClient;->host:Ljava/lang/String;

    aput-object v1, p1, v0

    const/4 v0, 0x1

    iget v1, p0, Lorg/zbus/net/tcp/TcpClient;->port:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, p1, v0

    const-string v0, "Connection(%s:%d) timeout"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 235
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 238
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->session:Lorg/zbus/net/Session;

    invoke-interface {v0, p1}, Lorg/zbus/net/Session;->writeAndFlush(Ljava/lang/Object;)V

    return-void
.end method

.method public declared-synchronized startHeartbeat(I)V
    .locals 8

    monitor-enter p0

    .line 140
    :try_start_0
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->heartbeator:Ljava/util/concurrent/ScheduledExecutorService;

    if-nez v0, :cond_0

    .line 141
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->heartbeator:Ljava/util/concurrent/ScheduledExecutorService;

    .line 142
    iget-object v1, p0, Lorg/zbus/net/tcp/TcpClient;->heartbeator:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lorg/zbus/net/tcp/TcpClient$4;

    invoke-direct {v2, p0}, Lorg/zbus/net/tcp/TcpClient$4;-><init>(Lorg/zbus/net/tcp/TcpClient;)V

    int-to-long v5, p1

    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    move-wide v3, v5

    invoke-interface/range {v1 .. v7}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 152
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public stopHeartbeat()V
    .locals 1

    .line 156
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->heartbeator:Ljava/util/concurrent/ScheduledExecutorService;

    if-eqz v0, :cond_0

    .line 157
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient;->heartbeator:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdown()V

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    .line 403
    invoke-virtual {p0}, Lorg/zbus/net/tcp/TcpClient;->hasConnected()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Lorg/zbus/net/tcp/TcpClient;->host:Ljava/lang/String;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget v1, p0, Lorg/zbus/net/tcp/TcpClient;->port:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const-string v1, "(connected=%s, remote=%s:%d)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
