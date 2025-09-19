.class public Lorg/zbus/net/tcp/TcpServer;
.super Ljava/lang/Object;
.source "TcpServer.java"

# interfaces
.implements Lorg/zbus/net/Server;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zbus/net/tcp/TcpServer$MyChannelInitializer;,
        Lorg/zbus/net/tcp/TcpServer$ServerInfo;
    }
.end annotation


# static fields
.field private static final log:Lorg/zbus/kit/log/Logger;


# instance fields
.field protected codecInitializer:Lorg/zbus/net/CodecInitializer;

.field protected ioDriver:Lorg/zbus/net/IoDriver;

.field protected ownIoDriver:Z

.field protected serverMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lorg/zbus/net/tcp/TcpServer$ServerInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 35
    const-class v0, Lorg/zbus/net/tcp/TcpServer;

    invoke-static {v0}, Lorg/zbus/kit/log/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;

    move-result-object v0

    sput-object v0, Lorg/zbus/net/tcp/TcpServer;->log:Lorg/zbus/kit/log/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 44
    invoke-direct {p0, v0}, Lorg/zbus/net/tcp/TcpServer;-><init>(Lorg/zbus/net/IoDriver;)V

    return-void
.end method

.method public constructor <init>(Lorg/zbus/net/IoDriver;)V
    .locals 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/net/tcp/TcpServer;->serverMap:Ljava/util/Map;

    .line 48
    iput-object p1, p0, Lorg/zbus/net/tcp/TcpServer;->ioDriver:Lorg/zbus/net/IoDriver;

    .line 49
    iget-object p1, p0, Lorg/zbus/net/tcp/TcpServer;->ioDriver:Lorg/zbus/net/IoDriver;

    if-nez p1, :cond_0

    .line 50
    new-instance p1, Lorg/zbus/net/IoDriver;

    invoke-direct {p1}, Lorg/zbus/net/IoDriver;-><init>()V

    iput-object p1, p0, Lorg/zbus/net/tcp/TcpServer;->ioDriver:Lorg/zbus/net/IoDriver;

    const/4 p1, 0x1

    .line 51
    iput-boolean p1, p0, Lorg/zbus/net/tcp/TcpServer;->ownIoDriver:Z

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 53
    iput-boolean p1, p0, Lorg/zbus/net/tcp/TcpServer;->ownIoDriver:Z

    :goto_0
    return-void
.end method

.method static synthetic access$000()Lorg/zbus/kit/log/Logger;
    .locals 1

    .line 34
    sget-object v0, Lorg/zbus/net/tcp/TcpServer;->log:Lorg/zbus/kit/log/Logger;

    return-object v0
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 59
    iget-boolean v0, p0, Lorg/zbus/net/tcp/TcpServer;->ownIoDriver:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/zbus/net/tcp/TcpServer;->ioDriver:Lorg/zbus/net/IoDriver;

    if-eqz v0, :cond_0

    .line 60
    invoke-virtual {v0}, Lorg/zbus/net/IoDriver;->close()V

    const/4 v0, 0x0

    .line 61
    iput-object v0, p0, Lorg/zbus/net/tcp/TcpServer;->ioDriver:Lorg/zbus/net/IoDriver;

    :cond_0
    return-void
.end method

.method public codec(Lorg/zbus/net/CodecInitializer;)V
    .locals 0

    .line 122
    iput-object p1, p0, Lorg/zbus/net/tcp/TcpServer;->codecInitializer:Lorg/zbus/net/CodecInitializer;

    return-void
.end method

.method public getIoDriver()Lorg/zbus/net/IoDriver;
    .locals 1

    .line 118
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpServer;->ioDriver:Lorg/zbus/net/IoDriver;

    return-object v0
.end method

.method public getRealPort(I)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 109
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpServer;->serverMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, -0x1

    return p1

    .line 112
    :cond_0
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpServer;->serverMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zbus/net/tcp/TcpServer$ServerInfo;

    .line 113
    iget-object p1, p1, Lorg/zbus/net/tcp/TcpServer$ServerInfo;->serverChanneFuture:Lio/netty/channel/ChannelFuture;

    invoke-interface {p1}, Lio/netty/channel/ChannelFuture;->await()Lio/netty/channel/ChannelFuture;

    move-result-object p1

    invoke-interface {p1}, Lio/netty/channel/ChannelFuture;->channel()Lio/netty/channel/Channel;

    move-result-object p1

    invoke-interface {p1}, Lio/netty/channel/Channel;->localAddress()Ljava/net/SocketAddress;

    move-result-object p1

    .line 114
    check-cast p1, Ljava/net/InetSocketAddress;

    invoke-virtual {p1}, Ljava/net/InetSocketAddress;->getPort()I

    move-result p1

    return p1
.end method

.method public join()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 66
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpServer;->serverMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 67
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/net/tcp/TcpServer$ServerInfo;

    iget-object v1, v1, Lorg/zbus/net/tcp/TcpServer$ServerInfo;->serverChanneFuture:Lio/netty/channel/ChannelFuture;

    .line 68
    invoke-interface {v1}, Lio/netty/channel/ChannelFuture;->sync()Lio/netty/channel/ChannelFuture;

    move-result-object v1

    invoke-interface {v1}, Lio/netty/channel/ChannelFuture;->channel()Lio/netty/channel/Channel;

    move-result-object v1

    invoke-interface {v1}, Lio/netty/channel/Channel;->closeFuture()Lio/netty/channel/ChannelFuture;

    move-result-object v1

    invoke-interface {v1}, Lio/netty/channel/ChannelFuture;->sync()Lio/netty/channel/ChannelFuture;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public start(ILorg/zbus/net/IoAdaptor;)V
    .locals 1

    const-string v0, "0.0.0.0"

    .line 74
    invoke-virtual {p0, v0, p1, p2}, Lorg/zbus/net/tcp/TcpServer;->start(Ljava/lang/String;ILorg/zbus/net/IoAdaptor;)V

    return-void
.end method

.method public start(Ljava/lang/String;ILorg/zbus/net/IoAdaptor;)V
    .locals 4

    .line 79
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpServer;->ioDriver:Lorg/zbus/net/IoDriver;

    invoke-virtual {v0}, Lorg/zbus/net/IoDriver;->getGroup()Lio/netty/channel/EventLoopGroup;

    move-result-object v0

    .line 80
    iget-object v1, p0, Lorg/zbus/net/tcp/TcpServer;->ioDriver:Lorg/zbus/net/IoDriver;

    invoke-virtual {v1}, Lorg/zbus/net/IoDriver;->getWorkerGroup()Lio/netty/channel/EventLoopGroup;

    move-result-object v1

    if-nez v1, :cond_0

    move-object v1, v0

    .line 85
    :cond_0
    new-instance v2, Lio/netty/bootstrap/ServerBootstrap;

    invoke-direct {v2}, Lio/netty/bootstrap/ServerBootstrap;-><init>()V

    .line 86
    invoke-virtual {v2, v0, v1}, Lio/netty/bootstrap/ServerBootstrap;->group(Lio/netty/channel/EventLoopGroup;Lio/netty/channel/EventLoopGroup;)Lio/netty/bootstrap/ServerBootstrap;

    move-result-object v0

    sget-object v1, Lio/netty/channel/ChannelOption;->SO_BACKLOG:Lio/netty/channel/ChannelOption;

    const/16 v3, 0x2800

    .line 87
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lio/netty/bootstrap/ServerBootstrap;->option(Lio/netty/channel/ChannelOption;Ljava/lang/Object;)Lio/netty/bootstrap/AbstractBootstrap;

    move-result-object v0

    check-cast v0, Lio/netty/bootstrap/ServerBootstrap;

    const-class v1, Lio/netty/channel/socket/nio/NioServerSocketChannel;

    .line 88
    invoke-virtual {v0, v1}, Lio/netty/bootstrap/ServerBootstrap;->channel(Ljava/lang/Class;)Lio/netty/bootstrap/AbstractBootstrap;

    move-result-object v0

    check-cast v0, Lio/netty/bootstrap/ServerBootstrap;

    new-instance v1, Lio/netty/handler/logging/LoggingHandler;

    sget-object v3, Lio/netty/handler/logging/LogLevel;->INFO:Lio/netty/handler/logging/LogLevel;

    invoke-direct {v1, v3}, Lio/netty/handler/logging/LoggingHandler;-><init>(Lio/netty/handler/logging/LogLevel;)V

    .line 89
    invoke-virtual {v0, v1}, Lio/netty/bootstrap/ServerBootstrap;->handler(Lio/netty/channel/ChannelHandler;)Lio/netty/bootstrap/AbstractBootstrap;

    move-result-object v0

    check-cast v0, Lio/netty/bootstrap/ServerBootstrap;

    new-instance v1, Lorg/zbus/net/tcp/TcpServer$MyChannelInitializer;

    invoke-direct {v1, p0, p3}, Lorg/zbus/net/tcp/TcpServer$MyChannelInitializer;-><init>(Lorg/zbus/net/tcp/TcpServer;Lorg/zbus/net/IoAdaptor;)V

    .line 90
    invoke-virtual {v0, v1}, Lio/netty/bootstrap/ServerBootstrap;->childHandler(Lio/netty/channel/ChannelHandler;)Lio/netty/bootstrap/ServerBootstrap;

    .line 92
    new-instance p3, Lorg/zbus/net/tcp/TcpServer$ServerInfo;

    invoke-direct {p3}, Lorg/zbus/net/tcp/TcpServer$ServerInfo;-><init>()V

    .line 93
    iput-object v2, p3, Lorg/zbus/net/tcp/TcpServer$ServerInfo;->bootstrap:Lio/netty/bootstrap/ServerBootstrap;

    .line 94
    invoke-virtual {v2, p1, p2}, Lio/netty/bootstrap/ServerBootstrap;->bind(Ljava/lang/String;I)Lio/netty/channel/ChannelFuture;

    move-result-object v0

    new-instance v1, Lorg/zbus/net/tcp/TcpServer$1;

    invoke-direct {v1, p0, p1, p2}, Lorg/zbus/net/tcp/TcpServer$1;-><init>(Lorg/zbus/net/tcp/TcpServer;Ljava/lang/String;I)V

    invoke-interface {v0, v1}, Lio/netty/channel/ChannelFuture;->addListener(Lio/netty/util/concurrent/GenericFutureListener;)Lio/netty/channel/ChannelFuture;

    move-result-object p1

    iput-object p1, p3, Lorg/zbus/net/tcp/TcpServer$ServerInfo;->serverChanneFuture:Lio/netty/channel/ChannelFuture;

    .line 105
    iget-object p1, p0, Lorg/zbus/net/tcp/TcpServer;->serverMap:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
